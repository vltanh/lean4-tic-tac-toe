module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_41020000000 : Winning 30 0x200003 0x41020000000 :=
  nodePacked 5 2 false
    [(0xddddd9cddddddddc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 3 2 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x2222222202020000, .force 15 10 (.force 3 2 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41080000000 : Winning 30 0x200003 0x41080000000 :=
  nodePacked 37 2 false
    [(0xdfddd9cd5ddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002220222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42000002000 : Winning 30 0x200003 0x42000002000 :=
  nodePacked 25 2 false
    [(0x8, .force 17 29 (.force 61 41 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))))),
    (0xdff05bd0ddd0dff0, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x5000e000f0000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0xa200000000000, .force 29 17 (.force 41 61 (.force 57 9 (.force 3 2 (.force 22 60 (.force 20 23 (.force 28 19 (.force 16 24 (.fork 31 26 30)))))))))]
    [2, 29, 32, 47, 61] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_20002b_8020000000001044),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000000001044,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000020001040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400000001040,
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_20002b_8000000000001444),
     True.intro⟩

public theorem win_200003_42008000000 : Winning 30 0x200003 0x42008000000 :=
  nodePacked 5 2 false
    [(0x4000000000400044, .force 41 61 (.force 10 15 (.force 9 13 (.force 25 57 (.force 8 11 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))))),
    (0x8, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))))),
    (0x2000002003210, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 26 56 (.force 31 16 (.fork 63 43 47))))))))),
    (0x400000004008880, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0xbbfd7bdef19f4100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_42108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_842008000000,
     True.intro⟩

public theorem win_200003_42020000000 : Winning 30 0x200003 0x42020000000 :=
  nodePacked 12 2 false
    [(0x244, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xa8a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))),
    (0x4000000000400400, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0xbfff7bdedf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_42100800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_842000800000,
     True.intro⟩

public theorem win_200003_42080000000 : Winning 30 0x200003 0x42080000000 :=
  nodePacked 12 2 false
    [(0x244, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x4000000000400400, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0xbfff7bde7f9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_42180000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_842080000000,
     True.intro⟩

public theorem win_200003_44000002000 : Winning 30 0x200003 0x44000002000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4a9b0ff90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000a00060000, .force 16 32 (.force 26 31 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x120000080000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10040004000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_410040004000000,
     True.intro⟩

public theorem win_200003_44000008000 : Winning 30 0x200003 0x44000008000 :=
  nodePacked 17 2 false
    [(0xddfd9999dddd5ddc, .force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x2200222022002220, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2400200000000, .force 34 51 (.force 3 2 (.force 25 29 (.force 41 61 (.force 22 60 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_8040004000400,
     True.intro⟩

public theorem win_200003_44020000000 : Winning 30 0x200003 0x44020000000 :=
  nodePacked 37 2 false
    [(0xdddd9999dddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x202200202022200, .force 3 2 (.force 5 53 (.force 15 10 (.force 11 7 (.force 26 48 (.fork 41 56 61)))))),
    (0x2000020000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 6 4 (.fork 9 12 13)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8088000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8808000000000100,
     True.intro⟩

public theorem win_200003_44080000000 : Winning 30 0x200003 0x44080000000 :=
  nodePacked 17 2 false
    [(0x400d0008004d000c, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0xbff0bbb17f90fff0, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))),
    (0x2000200000000, .force 3 2 (.force 34 51 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 25 (.force 12 46 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))))),
    (0x400000000000, .force 34 51 (.force 3 2 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_80040004000400,
     True.intro⟩

public theorem win_200003_48000001000 : Winning 30 0x200003 0x48000001000 :=
  nodePacked 25 2 false
    [(0xdfddd05fddddcddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))),
    (0x2000020020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 28 19 (.force 20 23 (.force 16 24 (.force 48 32 (.force 18 33 (.fork 26 30 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48000002000 : Winning 30 0x200003 0x48000002000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff47370ff90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a080e000e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48000008000 : Winning 30 0x200003 0x48000008000 :=
  nodePacked 51 2 false
    [(0x40010008044d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xbff4bb11fb907ff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x2406600020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 28 25 (.force 31 27 (.force 26 16 (.fork 30 18 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48008000000 : Winning 30 0x200003 0x48008000000 :=
  nodePacked 15 2 false
    [(0x40000000004018dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x400000000002620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xbbfffb7ff39f4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x4000000, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 37 52 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48020000000 : Winning 30 0x200003 0x48020000000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0xbff0fb70df98fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 18 33 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48080000000 : Winning 30 0x200003 0x48080000000 :=
  nodePacked 37 2 false
    [(0xddddd95d7ddddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220202020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_50000000100 : Winning 30 0x200003 0x50000000100 :=
  nodePacked 25 2 false
    [(0xdcddf8dddcdddcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220002000002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [24, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000080880000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000080808000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000088800000,
     True.intro⟩

public theorem win_200003_50000002000 : Winning 30 0x200003 0x50000002000 :=
  nodePacked 17 2 false
    [(0x4000000000440004, .force 41 61 (.force 29 25 (.force 34 51 (.force 33 49 (.force 37 45 (.force 32 35 (.force 48 16 (.force 15 26 (.fork 5 10 53))))))))),
    (0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0xbff0b0b0ff90dff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x3000200010000, .force 51 34 (.force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.fork 25 12 29)))))),
    (0x8484800080000, .force 41 61 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 37 15 45))))))),
    (0x4000100000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2070000000000,
     True.intro⟩

public theorem win_200003_50000008000 : Winning 30 0x200003 0x50000008000 :=
  nodePacked 25 2 false
    [(0xddddf8dddddd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220002000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000004080008000,
     True.intro⟩

public theorem win_200003_50008000000 : Winning 30 0x200003 0x50008000000 :=
  nodePacked 25 2 false
    [(0xddfdd8ddd5dddddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200202000002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000880008000,
     True.intro⟩

public theorem win_200003_50020000000 : Winning 30 0x200003 0x50020000000 :=
  nodePacked 37 2 false
    [(0xddddd8dddddddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x222000002020220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000200200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000080008100,
     True.intro⟩

public theorem win_200003_50080000000 : Winning 30 0x200003 0x50080000000 :=
  nodePacked 5 2 false
    [(0xddddd8dd7ddddddc, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 37 48 53)))))),
    (0x2222202202020000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70080000000,
     True.intro⟩

public theorem win_200003_60000100000 : Winning 30 0x200003 0x60000100000 :=
  nodePacked 25 2 false
    [(0x400000000045000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0xbff4f0f0dd88fff0, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x8000d00000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.force 16 31 (.force 3 2 (.force 7 11 (.force 22 52 (.fork 18 19 30))))))))))),
    (0x1000000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 38 12 (.force 4 55 (.force 6 54 (.force 5 7 (.force 13 9 (.force 15 10 (.force 39 27 (.fork 37 36 49))))))))))))),
    (0x2000000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 38 12 (.force 4 55 (.force 6 54 (.force 5 7 (.force 13 9 (.force 15 10 (.force 39 27 (.fork 37 36 53)))))))))))))]
    [17, 29, 33, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000000018002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000000018004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800000000001a000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000080018000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000800000018000,
     True.intro⟩

public theorem win_200003_60000800000 : Winning 30 0x200003 0x60000800000 :=
  nodePacked 12 2 false
    [(0x400000000040000c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 7 6 (.force 36 39 (.force 48 24 (.fork 15 10 26))))))))))),
    (0xee60, .force 4 8 (.force 3 2 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 26 27 31)))))))))),
    (0xbffff0ffff1f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [4, 8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_44020000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_44020000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_44420000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_444020000000,
     True.intro⟩

public theorem win_200003_60008000000 : Winning 30 0x200003 0x60008000000 :=
  nodePacked 25 2 false
    [(0xdbd09090d1dd5bdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x242320200400a420, .force 17 29 (.force 3 2 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 19 35 (.force 22 28 (.fork 23 20 43))))))))),
    (0xc404d00000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 26 48 (.force 16 31 (.force 3 2 (.force 7 11 (.force 22 52 (.fork 19 18 28)))))))))))]
    [17, 29, 33, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000800008002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000800008004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800000080000a000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000880008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000800800008000,
     True.intro⟩

public theorem win_200003_60020000000 : Winning 30 0x200003 0x60020000000 :=
  nodePacked 5 2 false
    [(0x400020000040005c, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))),
    (0x9fffd0ffdf9f4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x200, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 49 13 (.force 17 33 (.fork 51 34 39))))))))))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x8800, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x2000000000003000, .force 3 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0020000000,
     True.intro⟩

public theorem win_200003_60080000000 : Winning 30 0x200003 0x60080000000 :=
  nodePacked 5 2 false
    [(0x400000000040005c, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0xbffff0ff7f9f0080, .force 3 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xcd00, .force 3 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 38 12 (.force 4 55 (.force 6 7 (.fork 22 28 54))))))))))),
    (0x3000, .force 3 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [9, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_60080000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0080000000,
     True.intro⟩

public theorem win_200003_80000000108 : Winning 30 0x200003 0x80000000108 :=
  nodePacked 17 2 false
    [(0x5dddd5dddd5ddcd4, .force 41 61 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37))))),
    (0x2222202200802220, .force 63 42 (.force 51 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x22000000, .force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [41, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_20040080a0_1000080440008),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_842000800000,
     True.intro⟩

public theorem win_200003_80000000140 : Winning 30 0x200003 0x80000000140 :=
  nodePacked 37 2 false
    [(0xdfddd5dddddddc9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000180 : Winning 30 0x200003 0x80000000180 :=
  nodePacked 37 2 false
    [(0xdfddd5dddddddc5c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000300 : Winning 30 0x200003 0x80000000300 :=
  nodePacked 10 2 false
    [(0x7bfef3de7b5e78d4, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8, .force 15 5 (.force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 39 27 (.force 38 36 (.fork 25 12 29))))))))))))),
    (0x8020, .force 3 2 (.force 41 61 (.force 42 63 (.force 26 58 (.force 56 11 (.force 60 22 (.force 48 52 (.fork 16 31 32)))))))),
    (0x1002180810000, .force 3 2 (.force 15 5 (.force 11 7 (.force 41 61 (.force 42 63 (.fork 26 56 58)))))),
    (0x4000000, .force 2 3 (.force 5 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 42 62 63))))))),
    (0x8400040000000000, .force 3 2 (.force 15 5 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000001100 : Winning 30 0x200003 0x80000001100 :=
  nodePacked 37 2 false
    [(0xdfddd5ddddddccdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002008 : Winning 30 0x200003 0x80000002008 :=
  nodePacked 17 2 false
    [(0x57f793bbdd5dcee4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x800000022001110, .force 63 42 (.force 49 33 (.force 51 34 (.force 48 50 (.force 53 58 (.fork 61 41 57)))))),
    (0x2000200000800000, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8404400000000, .force 29 25 (.force 41 61 (.force 33 49 (.force 37 45 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))),
    (0x40000000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_842000000040,
     True.intro⟩

public theorem win_200003_80000002040 : Winning 30 0x200003 0x80000002040 :=
  nodePacked 51 2 false
    [(0x3808b000d440c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xfff47770ffd09bb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002080 : Winning 30 0x200003 0x80000002080 :=
  nodePacked 48 2 false
    [(0xa008e000e000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xfff47770ffd0df70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002100 : Winning 30 0x200003 0x80000002100 :=
  nodePacked 48 2 false
    [(0xa008e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff47770ffd0def0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002200 : Winning 30 0x200003 0x80000002200 :=
  nodePacked 48 2 false
    [(0x7bfc73de79de59dc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400042086008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2800100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002800 : Winning 30 0x200003 0x80000002800 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xf7f47770f7d0d7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10700000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10d00000000000,
     True.intro⟩

public theorem win_200003_80000003000 : Winning 30 0x200003 0x80000003000 :=
  nodePacked 15 2 false
    [(0x7bde73defbde4bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8401840104010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000008040 : Winning 30 0x200003 0x80000008040 :=
  nodePacked 51 2 false
    [(0x3002a040d440c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f7d1fbd03bb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000008100 : Winning 30 0x200003 0x80000008100 :=
  nodePacked 51 2 false
    [(0x3002a040d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff4f7d1fbd07ef0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000a000 : Winning 30 0x200003 0x8000000a000 :=
  nodePacked 12 2 false
    [(0x7775b39bfddd4eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888006400000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8002440002020000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000040100 : Winning 30 0x200003 0x80000040100 :=
  nodePacked 25 2 false
    [(0xddddf5ddddd9dcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 51 38 (.force 22 60 (.fork 19 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000042000 : Winning 30 0x200003 0x80000042000 :=
  nodePacked 12 2 false
    [(0x7f77b0bfddd9ceec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8080450000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x8024022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000082000 : Winning 30 0x200003 0x80000082000 :=
  nodePacked 48 2 false
    [(0x7bdef0de7bd65bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420072084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 34 35 51)))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000100100 : Winning 30 0x200003 0x80000100100 :=
  nodePacked 37 2 false
    [(0xdfddd5ddddcddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000102000 : Winning 30 0x200003 0x80000102000 :=
  nodePacked 48 2 false
    [(0x7bdef0de7bce5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420072084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000400100 : Winning 30 0x200003 0x80000400100 :=
  nodePacked 37 2 false
    [(0xdfddd5dddd9ddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000402000 : Winning 30 0x200003 0x80000402000 :=
  nodePacked 48 2 false
    [(0x7bde73de7b9e0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842080008000d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 53 5 (.force 56 11 (.force 52 60 (.force 55 54 (.force 38 4 (.force 36 39 (.force 50 14 (.force 12 24 (.fork 51 25 49)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800040 : Winning 30 0x200003 0x80000800040 :=
  nodePacked 51 2 false
    [(0x7000a000d440c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xfff0f7f1ff50bbb0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800080 : Winning 30 0x200003 0x80000800080 :=
  nodePacked 55 2 false
    [(0x7777b0bbd55de66c, .force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 38 4 12))))),
    (0x4000000010, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))))),
    (0x41042a021900, .force 41 61 (.force 38 4 (.force 3 2 (.force 35 44 (.force 63 42 (.fork 51 19 59)))))),
    (0x8020000000000, .force 4 38 (.force 3 2 (.force 12 8 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))),
    (0x8800040000000000, .force 3 2 (.force 38 4 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800100 : Winning 30 0x200003 0x80000800100 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0f7f0ff58fef0, .force 3 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800200 : Winning 30 0x200003 0x80000800200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0f7f0ff58fdf0, .force 3 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000800800 : Winning 30 0x200003 0x80000800800 :=
  nodePacked 31 2 false
    [(0x77de7057735e73dc, .force 63 42 (.force 26 16 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x802080a800008420, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 16 26 (.force 24 28 (.force 48 32 (.force 52 56 (.fork 36 4 12))))))))),
    (0x1000004010000, .force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 46 29 (.force 62 30 (.fork 61 41 60))))))))),
    (0x50000000000, .force 3 2 (.force 41 61 (.force 16 26 (.force 48 32 (.force 33 18 (.force 49 17 (.force 37 45 (.force 5 53 (.fork 13 9 25))))))))),
    (0x20000000000, .force 26 16 (.force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46)))))))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220401_800000008000900,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220401_800080008000100,
     True.intro⟩

public theorem win_200003_80000802000 : Winning 30 0x200003 0x80000802000 :=
  nodePacked 51 2 false
    [(0x7002a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xfff0f7d1fd50dff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000808000 : Winning 30 0x200003 0x80000808000 :=
  nodePacked 51 2 false
    [(0x3808b000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xfff47770ff507ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001000100 : Winning 30 0x200003 0x80001000100 :=
  nodePacked 37 2 false
    [(0xdeddd4dddcdddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800070000000,
     True.intro⟩

public theorem win_200003_80001002000 : Winning 30 0x200003 0x80001002000 :=
  nodePacked 48 2 false
    [(0x7bde73de7ade0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842004208400d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80001008000 : Winning 30 0x200003 0x80001008000 :=
  nodePacked 25 2 false
    [(0x77f7b3bbdcdd6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002000040 : Winning 30 0x200003 0x80002000040 :=
  nodePacked 48 2 false
    [(0x7bde73de79de7f0c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x84200420840080b0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002000080 : Winning 30 0x200003 0x80002000080 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xfff47770fdd0ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002002000 : Winning 30 0x200003 0x80002002000 :=
  nodePacked 37 2 false
    [(0x7bde73df79de5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 41 61 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8000, .force 53 5 (.force 41 61 (.force 3 2 (.force 63 42 (.force 48 58 (.fork 33 18 45)))))),
    (0x8401840084010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002040000 : Winning 30 0x200003 0x80002040000 :=
  nodePacked 15 2 false
    [(0x804000400003bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xf7fbf7fbf5db4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80002100000 : Winning 30 0x200003 0x80002100000 :=
  nodePacked 48 2 false
    [(0x7bde73de79ce7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
