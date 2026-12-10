module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000000000002080 : Winning 30 0x200003 0x8000000000002080 :=
  nodePacked 51 2 false
    [(0x800000004, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))),
    (0x7ff4fff0ffd0df70, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000002100 : Winning 30 0x200003 0x8000000000002100 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4fff0ffd0def0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000002200 : Winning 30 0x200003 0x8000000000002200 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4fff0ffd0ddf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000002800 : Winning 30 0x200003 0x8000000000002800 :=
  nodePacked 51 2 false
    [(0x800000004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))),
    (0x7ff4fff0ffd0d7f0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000003000 : Winning 30 0x200003 0x8000000000003000 :=
  nodePacked 15 2 false
    [(0x4, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23))))))))),
    (0xefe9dde5bde4770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x101000180010880, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x7000220004000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x2000000000, .force 3 2 (.force 10 5 (.force 11 7 (.force 8 9 (.force 41 61 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000020003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000400000003000,
     True.intro⟩

public theorem win_200003_8000000000008040 : Winning 30 0x200003 0x8000000000008040 :=
  nodePacked 25 2 false
    [(0x4fdd5ddf1ddd5d9c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020222040002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 12 4 (.fork 51 38 54)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10044400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10444000000000,
     True.intro⟩

public theorem win_200003_8000000000008100 : Winning 30 0x200003 0x8000000000008100 :=
  nodePacked 5 2 false
    [(0x5bdc5ddf5ddd50dc, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2000600, .force 37 53 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31))))))))),
    (0x423002000020800, .force 9 13 (.force 41 61 (.force 3 2 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))),
    (0x2000, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.force 44 46 (.force 12 28 (.force 6 9 (.force 4 7 (.fork 38 35 55))))))))))))),
    (0x20000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x220000000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_70020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_e0020000000,
     True.intro⟩

public theorem win_200003_800000000000a000 : Winning 30 0x200003 0x800000000000a000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0xd955dbb5d9d09b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xa004402024000, .force 4 8 (.force 3 2 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x7260220020400000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080008080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000008080,
     True.intro⟩

public theorem win_200003_8000000000040100 : Winning 30 0x200003 0x8000000000040100 :=
  nodePacked 37 2 false
    [(0x5dddfdddddd9dedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 48 16 (.fork 15 26 30))))))))),
    (0x2202020222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000042000 : Winning 30 0x200003 0x8000000000042000 :=
  nodePacked 12 2 false
    [(0x4000400000004, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x880100800080110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x773cdb3ddd3cee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0x7000220022000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x8004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000082000 : Winning 30 0x200003 0x8000000000082000 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0x7ff0ffd0fdd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 37 15 (.fork 33 18 45))))))),
    (0xe002e02060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000100100 : Winning 30 0x200003 0x8000000000100100 :=
  nodePacked 37 2 false
    [(0x5dddfdddddcddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202020222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000102000 : Winning 30 0x200003 0x8000000000102000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 37 (.force 10 5 (.force 8 9 (.force 42 58 (.force 43 40 (.fork 59 25 27)))))))))),
    (0x7ff4fff0eec0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009110b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000400100 : Winning 30 0x200003 0x8000000000400100 :=
  nodePacked 5 2 false
    [(0x4000000dcdc, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))),
    (0x3ffffbffff9f0000, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x4000000000000000, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000402000 : Winning 30 0x200003 0x8000000000402000 :=
  nodePacked 51 2 false
    [(0x800000004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 40 43 (.fork 60 20 54))))))))))),
    (0x8, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))),
    (0x3ff4fbf0ff90dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x4000040000080000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000800100 : Winning 30 0x200003 0x8000000000800100 :=
  nodePacked 17 2 false
    [(0xd000d00050004, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x7ff0fff0ff58fef0, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 51 34 (.force 41 61 (.force 3 2 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_42100800000,
     True.intro⟩

public theorem win_200003_8000000000802000 : Winning 30 0x200003 0x8000000000802000 :=
  nodePacked 51 2 false
    [(0x800080004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))))),
    (0x7ff4fff0ff50dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000800008,
     True.intro⟩

public theorem win_200003_8000000001000100 : Winning 30 0x200003 0x8000000001000100 :=
  nodePacked 37 2 false
    [(0x5cddfcdddcdddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202020222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40070000000,
     True.intro⟩

public theorem win_200003_8000000001002000 : Winning 30 0x200003 0x8000000001002000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4fff0eec0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009101b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000001008000 : Winning 30 0x200003 0x8000000001008000 :=
  nodePacked 25 2 false
    [(0x4fdd5ddf1cdd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020222040002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_44400080000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444000080000,
     True.intro⟩

public theorem win_200003_8000000002000040 : Winning 30 0x200003 0x8000000002000040 :=
  nodePacked 48 2 false
    [(0x600004404, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0fdd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002000080 : Winning 30 0x200003 0x8000000002000080 :=
  nodePacked 48 2 false
    [(0x2000600040004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 15 37 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 24 36 (.fork 56 11 40)))))))))),
    (0x7ff4fff0fdd0ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002002000 : Winning 30 0x200003 0x8000000002002000 :=
  nodePacked 37 2 false
    [(0x4, .force 41 61 (.force 5 53 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 41 61 (.force 5 53 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23))))))))),
    (0xfdfd9dda9935bd0, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.fork 5 10 53)))))),
    (0x20000000000420, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x8000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.force 44 46 (.force 35 38 (.force 12 28 (.force 19 51 (.force 4 8 (.fork 6 7 9)))))))))))))),
    (0x402504c0000, .force 3 2 (.force 5 53 (.force 15 10 (.force 11 7 (.force 41 61 (.fork 26 48 56)))))),
    (0x6000200004000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000020000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002040000 : Winning 30 0x200003 0x8000000002040000 :=
  nodePacked 15 2 false
    [(0xc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x4000400003bd0, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffbfffbfddb4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002100000 : Winning 30 0x200003 0x8000000002100000 :=
  nodePacked 48 2 false
    [(0x4, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 3 22 (.force 33 18 (.fork 37 15 45)))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 15 37 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 56 11 (.fork 24 36 40)))))))))),
    (0x7ff4fff0ecc0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000901030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x6100c0000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000003000000 : Winning 30 0x200003 0x8000000003000000 :=
  nodePacked 26 2 false
    [(0xc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0x4ffe7df0089a7ff0, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.fork 41 60 61)))))),
    (0x8000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))),
    (0x800ff0450000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x3000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 60 22 (.force 15 7 (.force 5 10 (.force 45 30 (.fork 37 33 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000004000100 : Winning 30 0x200003 0x8000000004000100 :=
  nodePacked 5 2 false
    [(0x40000000dcdc, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x20002200, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30)))))),
    (0x7fffbfffdbdf0000, .force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000004002000 : Winning 30 0x200003 0x8000000004002000 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))))),
    (0x7ff4fff0fbd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000040 : Winning 30 0x200003 0x8000000008000040 :=
  nodePacked 51 2 false
    [(0x50008000d440c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1f7d0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000080 : Winning 30 0x200003 0x8000000008000080 :=
  nodePacked 25 2 false
    [(0x5fdddddfd5dddd5c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000100 : Winning 30 0x200003 0x8000000008000100 :=
  nodePacked 51 2 false
    [(0x10009000d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff4fff0f7d0fef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 60 22 (.force 57 54 (.fork 25 9 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000200 : Winning 30 0x200003 0x8000000008000200 :=
  nodePacked 48 2 false
    [(0x6000600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff0fff0f7d8fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x8000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008000800 : Winning 30 0x200003 0x8000000008000800 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x77f0f7f1f7d0f7f0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000088800000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000808800000000,
     True.intro⟩

public theorem win_200003_8000000008001000 : Winning 30 0x200003 0x8000000008001000 :=
  nodePacked 17 2 false
    [(0x5ddd9dddd5ddcddc, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x2220222002002220, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.fork 25 9 29)))))),
    (0x400000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40800400004,
     True.intro⟩

public theorem win_200003_8000000008002000 : Winning 30 0x200003 0x8000000008002000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4fff0f7d0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000008040000 : Winning 30 0x200003 0x8000000008040000 :=
  nodePacked 12 2 false
    [(0x4000400004604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffbfffbf7db0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000000a000000 : Winning 30 0x200003 0x800000000a000000 :=
  nodePacked 26 2 false
    [(0xc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0xedefddff1df3310, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x4120002000004ce0, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.fork 41 60 61)))))),
    (0x8000, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))),
    (0x3000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 60 22 (.force 40 20 (.force 42 43 (.force 15 7 (.fork 10 5 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020000008 : Winning 30 0x200003 0x8000000020000008 :=
  nodePacked 12 2 false
    [(0x77780b30d05cee4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 40 20 43))))))))),
    (0x70003200d0582000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 36 24 (.force 37 39 (.force 5 53 (.fork 15 10 26)))))))))),
    (0x400400020000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 51 25 (.force 60 28 (.force 54 57 (.force 22 6 (.fork 20 23 40))))))))),
    (0x40002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 15 10 14))))))))))),
    (0x10000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 48 16 (.force 24 36 (.force 50 49 (.force 26 14 (.fork 37 15 47)))))))))))))]
    [4, 8, 23, 35, 38, 43, 51, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000000801002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000000801004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000020801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000100000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000400000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_9000000000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_a000000000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_c000000000801000,
     True.intro⟩

public theorem win_200003_8000000020000040 : Winning 30 0x200003 0x8000000020000040 :=
  nodePacked 12 2 false
    [(0x440c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46))))))))),
    (0x888000802080010, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52))))))))),
    (0x777cdb7ddd78aa0, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x100, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 28 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))))),
    (0x7000320000002000, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000800200,
     True.intro⟩

public theorem win_200003_8000000020000080 : Winning 30 0x200003 0x8000000020000080 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xd10, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x200020000000e020, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x5fffdfffdfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020000100 : Winning 30 0x200003 0x8000000020000100 :=
  nodePacked 17 2 false
    [(0x4, .force 33 49 (.force 41 61 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 37 15 45))))))))))),
    (0x8, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x7774bff0dfd8eef0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x3000200010000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.force 35 19 (.force 38 44 (.fork 25 9 12)))))))),
    (0x40000, .force 33 49 (.force 41 61 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 2 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 37 15 45))))))))))),
    (0x500000000, .force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.fork 22 30 60))))))),
    (0x888000800000000, .force 33 49 (.force 41 61 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 37 15 45)))))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000c00004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4000040000800004,
     True.intro⟩

public theorem win_200003_8000000020000200 : Winning 30 0x200003 0x8000000020000200 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))))),
    (0x777cdb7ddd7c0e0, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x888004802080c00, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x7000300000002000, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000004000800040,
     True.intro⟩

public theorem win_200003_8000000020000800 : Winning 30 0x200003 0x8000000020000800 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x880100000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x777cdb7ddd7c0e0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0x8004802080600, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x7000220000002000, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020008000 : Winning 30 0x200003 0x8000000020008000 :=
  nodePacked 12 2 false
    [(0x2080004, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x2000020010400008, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x880140000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x577769b74d976ee0, .force 4 8 (.force 38 55 (.force 51 25 (.force 3 2 (.force 35 19 (.fork 41 44 61)))))),
    (0x8004800000000, .force 4 8 (.force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080808000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000808000,
     True.intro⟩

public theorem win_200003_8000000020040000 : Winning 30 0x200003 0x8000000020040000 :=
  nodePacked 12 2 false
    [(0x4000400000604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7ffbfffbdfdb4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020080000 : Winning 30 0x200003 0x8000000020080000 :=
  nodePacked 12 2 false
    [(0x8ee4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x2008, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 36 24 (.force 37 39 (.fork 53 5 57)))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x7fffffffdfd74000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020100000 : Winning 30 0x200003 0x8000000020100000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39)))))))))),
    (0x100010000089b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fefffefdfcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000020400000 : Winning 30 0x200003 0x8000000020400000 :=
  nodePacked 12 2 false
    [(0x4000000000c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 13 9 (.fork 15 10 14))))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.fork 5 13 53))))))))))),
    (0x40000000008ee0, .force 41 61 (.force 4 8 (.force 3 2 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x4000000000002000, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))),
    (0x3fbffbbfdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020002800000,
     True.intro⟩

public theorem win_200003_8000000020800000 : Winning 30 0x200003 0x8000000020800000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 38 55 (.force 51 25 (.force 41 61 (.force 44 35 (.force 60 28 (.force 54 57 (.fork 22 3 6)))))))),
    (0x190, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0xae60, .force 3 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0x7fffffffdf5f4000, .force 3 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000020801000,
     True.intro⟩

public theorem win_200003_8000000021000000 : Winning 30 0x200003 0x8000000021000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 40 20 43))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffffffdedf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000022000000 : Winning 30 0x200003 0x8000000022000000 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 5 53 (.force 15 10 (.fork 45 30 33))))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))),
    (0x8ee0, .force 4 8 (.force 3 2 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x7fffffffdddf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000024000000 : Winning 30 0x200003 0x8000000024000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x1000000000089b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x20000002000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x7efffdffdbdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000028000000 : Winning 30 0x200003 0x8000000028000000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x8000000aee0, .force 4 8 (.force 38 55 (.force 51 25 (.force 3 2 (.force 35 19 (.fork 41 44 61)))))),
    (0x77fff7ffd7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080000040 : Winning 30 0x200003 0x8000000080000040 :=
  nodePacked 5 2 false
    [(0x9dc5ddd5ddd5d9c, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2022200, .force 41 61 (.force 15 10 (.force 37 53 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x200000020000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x5000a20200000000, .force 15 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 10 11 15))))))))),
    (0x423000000000000, .force 15 10 (.force 2 3 (.force 61 41 (.force 13 9 (.force 12 14 (.force 29 45 (.force 25 17 (.force 38 51 (.fork 4 8 55))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_2070000000000,
     True.intro⟩

public theorem win_200003_8000000080000080 : Winning 30 0x200003 0x8000000080000080 :=
  nodePacked 15 2 false
    [(0x5ddddddd5ddd505c, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x22000002022f20, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))),
    (0x2200220020000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x2200000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080000100 : Winning 30 0x200003 0x8000000080000100 :=
  nodePacked 15 2 false
    [(0xc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7ad0, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffffff7fdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080000200 : Winning 30 0x200003 0x8000000080000200 :=
  nodePacked 15 2 false
    [(0x4040000c, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x9dcdddd0f9f70d0, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x202000030000520, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7000222000000800, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 50 26 (.force 34 18 (.fork 51 17 25))))))))),
    (0x200000000, .force 3 2 (.force 5 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 48 53)))))))),
    (0x1000000000000, .force 3 2 (.force 5 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))),
    (0x420000000000000, .force 3 2 (.force 5 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080000800 : Winning 30 0x200003 0x8000000080000800 :=
  nodePacked 15 2 false
    [(0x9dcdddd5ddd50dc, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2420, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))),
    (0x4603202202020100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))),
    (0x3020020020000200, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 50 18 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080001000 : Winning 30 0x200003 0x8000000080001000 :=
  nodePacked 15 2 false
    [(0x4005444000c, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xfdf99dd0b9b6bd0, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x20000000000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x2200000000, .force 3 2 (.force 10 5 (.force 11 7 (.force 8 9 (.force 41 61 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22))))))))),
    (0x7000220000000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_80000000a0001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000400080001000,
     True.intro⟩

public theorem win_200003_8000000080002000 : Winning 30 0x200003 0x8000000080002000 :=
  nodePacked 15 2 false
    [(0x4, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23))))))))),
    (0xfdfd9dd0b9b5bd0, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x20000000040420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))),
    (0x2000400000, .force 3 2 (.force 10 5 (.force 11 7 (.force 8 9 (.force 41 61 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))))),
    (0x7000260274000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080040000 : Winning 30 0x200003 0x8000000080040000 :=
  nodePacked 5 2 false
    [(0x4000400005cdc, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x7ffbfffb7fdb0100, .force 15 10 (.force 3 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_10070000000000,
     True.intro⟩

public theorem win_200003_8000000080080000 : Winning 30 0x200003 0x8000000080080000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x7fffffff77574000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000000088080000,
     True.intro⟩

public theorem win_200003_8000000081000000 : Winning 30 0x200003 0x8000000081000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x7fffffff7edf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000082000000 : Winning 30 0x200003 0x8000000082000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffffff7ddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
