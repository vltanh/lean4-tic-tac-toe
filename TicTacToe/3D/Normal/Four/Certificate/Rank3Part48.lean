module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_42010000000 : Winning 30 0x200003 0x42010000000 :=
  nodePacked 12 2 false
    [(0x4000000000400004, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 5 13 (.fork 6 3 7))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 35 44 (.force 32 34 (.force 48 16 (.force 24 36 (.force 26 27 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.force 15 45 (.force 13 14 (.fork 5 9 10))))))))))))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0xaee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0xbfff7bdeef9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_42100080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_842000080000,
     True.intro⟩

public theorem win_200003_42040000000 : Winning 30 0x200003 0x42040000000 :=
  nodePacked 12 2 false
    [(0x244, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x4000000000400400, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0xbfff7bdebf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_42108000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_842008000000,
     True.intro⟩

public theorem win_200003_44010000000 : Winning 30 0x200003 0x44010000000 :=
  nodePacked 17 2 false
    [(0x400900090045100c, .force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0xbff4fbb0ed98eff0, .force 34 51 (.force 3 2 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0x2000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 3 2 (.force 34 51 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 25 (.force 12 46 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10040004000400,
     True.intro⟩

public theorem win_200003_48000004000 : Winning 30 0x200003 0x48000004000 :=
  nodePacked 37 2 false
    [(0xddddd95fdddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48010000000 : Winning 30 0x200003 0x48010000000 :=
  nodePacked 12 2 false
    [(0x400000000040464c, .force 61 41 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xbffffb7fef9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48040000000 : Winning 30 0x200003 0x48040000000 :=
  nodePacked 37 2 false
    [(0xddddd95f9ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_50000000010 : Winning 30 0x200003 0x50000000010 :=
  nodePacked 17 2 false
    [(0xddfdd8ddddddddcc, .force 41 61 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37))))),
    (0x2200202022002220, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.fork 38 12 44))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_70000010000,
     True.intro⟩

public theorem win_200003_50000000020 : Winning 30 0x200003 0x50000000020 :=
  nodePacked 17 2 false
    [(0x4, .force 33 49 (.force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.force 3 19 (.force 57 9 (.fork 60 22 54))))))))),
    (0x80008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xfff0f0f0ffd0ffd0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x3000300010000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.fork 41 44 61)))))),
    (0x40000, .force 33 49 (.force 51 34 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))),
    (0xc080c00000000, .force 41 61 (.force 33 49 (.force 25 29 (.force 3 2 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_70000020000,
     True.intro⟩

public theorem win_200003_50000000400 : Winning 30 0x200003 0x50000000400 :=
  nodePacked 26 2 false
    [(0x300020004000000c, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x4ffe48cc1bda5bf0, .force 41 61 (.force 16 31 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x80009011a0052000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x1002200008000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8088000080000000,
     True.intro⟩

public theorem win_200003_50000004000 : Winning 30 0x200003 0x50000004000 :=
  nodePacked 5 2 false
    [(0xddddd8ddfddd9ddc, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 15 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x2222202202020000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70000004000,
     True.intro⟩

public theorem win_200003_50010000000 : Winning 30 0x200003 0x50010000000 :=
  nodePacked 17 2 false
    [(0xddfdd8dd0ddddddc, .force 41 61 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37))))),
    (0x22002020e2002220, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 25 12 29))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10070000000000,
     True.intro⟩

public theorem win_200003_60000000010 : Winning 30 0x200003 0x60000000010 :=
  nodePacked 17 2 false
    [(0x400000000045000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.fork 48 26 50))))))),
    (0xbff4f0f0ff98ffe0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8000d00000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 19 28 (.force 18 16 (.fork 26 30 48))))))))))),
    (0x3000000000000, .force 3 2 (.force 51 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))]
    [33, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_60000010200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_70000010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e0000010000,
     True.intro⟩

public theorem win_200003_60000000020 : Winning 30 0x200003 0x60000000020 :=
  nodePacked 17 2 false
    [(0x40000000004d000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 38 12 (.force 39 36 (.force 15 27 (.fork 48 26 50)))))))),
    (0xbff4b0b1ff90ffd0, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x200000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 43 23 (.force 39 47 (.force 27 15 (.force 26 24 (.force 16 31 (.force 48 32 (.force 37 36 (.fork 49 13 50))))))))))))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 29 (.force 22 28 (.force 20 23 (.force 38 12 (.force 54 6 (.fork 60 40 57))))))))))),
    (0x8404800000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 25 29 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60))))))))))),
    (0x3000000000000, .force 3 2 (.force 51 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.force 38 12 (.force 54 6 (.fork 60 40 57)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_70000020000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_e0000020000,
     True.intro⟩

public theorem win_200003_60000000400 : Winning 30 0x200003 0x60000000400 :=
  nodePacked 26 2 false
    [(0x20004000c, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 24 27 (.force 28 20 (.force 12 36 (.fork 51 34 38))))))))))),
    (0x3fd870d879981990, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 3 2 (.force 33 18 (.force 49 17 (.fork 13 9 25)))))))),
    (0x802600000000a220, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x4000000400404040, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 18 19 (.fork 3 2 33))))))))),
    (0x2020000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 43 58)))))))))]
    [16, 31, 32, 37, 40, 43, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8008000080000020,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8008000080000400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8028000080000000,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228021_8009000080000400),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8088000080000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8808000080000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8408000080000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8008002080000000,
     True.intro⟩

public theorem win_200003_60000004000 : Winning 30 0x200003 0x60000004000 :=
  nodePacked 5 2 false
    [(0x8d04, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))),
    (0x4000000000401018, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 27 39 (.fork 26 24 48)))))))),
    (0x40, .force 3 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 7 52 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))))))),
    (0xbffff0ffff9f0080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [9, 13, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_60000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_60000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0000004000,
     True.intro⟩

public theorem win_200003_60010000000 : Winning 30 0x200003 0x60010000000 :=
  nodePacked 17 2 false
    [(0x400000000045000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.fork 48 26 50))))))),
    (0xbff4f0f0ef98fff0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x9000d00000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))))),
    (0x2000200000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 43 23 (.force 39 47 (.force 37 36 (.force 5 53 (.fork 15 10 27))))))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10070000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_100e0000000000,
     True.intro⟩

public theorem win_200003_60040000000 : Winning 30 0x200003 0x60040000000 :=
  nodePacked 5 2 false
    [(0x40000000004040dc, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 39)))))))),
    (0xbffff0ffbf9f0100, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x200, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 13 49 (.force 17 29 (.fork 51 34 39))))))))))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))))))),
    (0x8800, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.fork 36 24 39))))))))))),
    (0x3000, .force 3 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 26 48 (.force 31 16 (.fork 63 43 47)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0040000000,
     True.intro⟩

public theorem win_200003_80000000014 : Winning 30 0x200003 0x80000000014 :=
  nodePacked 37 3 false
    [(0xdfddd5ddfdddddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000018 : Winning 30 0x200003 0x80000000018 :=
  nodePacked 5 2 false
    [(0x7bde73defb5e7bc4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x401840104018400, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000800000, .force 63 42 (.force 13 9 (.force 15 10 (.force 12 14 (.force 29 46 (.fork 61 41 45))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_842000020000,
     True.intro⟩

public theorem win_200003_80000000024 : Winning 30 0x200003 0x80000000024 :=
  nodePacked 51 3 false
    [(0x404002801118, .force 17 34 (.force 49 33 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x7f77b3bbfd5deec0, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 57 9 (.force 60 54 (.force 35 44 (.fork 3 19 22))))))))),
    (0x8080040000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000028 : Winning 30 0x200003 0x80000000028 :=
  nodePacked 51 2 false
    [(0x7777b0bbdddded84, .force 63 42 (.force 17 34 (.force 25 29 (.force 38 12 (.fork 55 4 59))))),
    (0x800404022001250, .force 61 41 (.force 17 34 (.force 49 33 (.force 57 53 (.force 60 54 (.fork 63 42 62)))))),
    (0x400000000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 49 33 (.force 48 50 (.force 53 58 (.fork 61 41 57))))))))),
    (0x80070000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [17, 63] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004408020_1000000212080),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000080000020008,
     True.intro⟩

public theorem win_200003_80000000030 : Winning 30 0x200003 0x80000000030 :=
  nodePacked 25 2 false
    [(0xc, .force 17 29 (.force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.fork 63 42 62))))))),
    (0xcdb7d5fbdd9ddd00, .force 41 61 (.force 57 9 (.force 17 29 (.force 51 34 (.force 60 54 (.fork 3 2 22)))))),
    (0x2200020000400200, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47))))))),
    (0x1048200400002000, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 63 42 (.fork 12 6 46)))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10800000100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_801000100010,
     True.intro⟩

public theorem win_200003_80000000050 : Winning 30 0x200003 0x80000000050 :=
  nodePacked 5 2 false
    [(0xdfddd5ddfdddcd84, .force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x2002220202023208, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 2 3 (.force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000060 : Winning 30 0x200003 0x80000000060 :=
  nodePacked 4 2 false
    [(0x7777b3bbfdddee8c, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x44000001100, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))))),
    (0x8888400402020000, .force 41 61 (.force 12 8 (.force 3 2 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000090 : Winning 30 0x200003 0x80000000090 :=
  nodePacked 5 2 false
    [(0xdfddd5ddfddddd4c, .force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x2002220202022200, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 2 3 (.force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000000a0 : Winning 30 0x200003 0x800000000a0 :=
  nodePacked 4 2 false
    [(0x7777b33fdd5dee4c, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x100, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 55 (.force 6 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x808800c000801000, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 37 45 (.force 26 15 (.fork 16 31 32)))))))))),
    (0x800440022020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 55 (.force 6 54 (.force 35 44 (.force 51 19 (.fork 12 8 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000104 : Winning 30 0x200003 0x80000000104 :=
  nodePacked 37 3 false
    [(0xdfddd5dddddddcd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000110 : Winning 30 0x200003 0x80000000110 :=
  nodePacked 37 2 false
    [(0xdfddd5dddddddccc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000120 : Winning 30 0x200003 0x80000000120 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff0f7f1ffd0fed0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000210 : Winning 30 0x200003 0x80000000210 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff0f7f0ffd8fde0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000220 : Winning 30 0x200003 0x80000000220 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f7f1ffd0fdd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000410 : Winning 30 0x200003 0x80000000410 :=
  nodePacked 48 2 false
    [(0x7bdef0de7bde7bcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8420072084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000420 : Winning 30 0x200003 0x80000000420 :=
  nodePacked 51 2 false
    [(0x3000a000d404c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4f7f1ffd0bb90, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000480 : Winning 30 0x200003 0x80000000480 :=
  nodePacked 25 2 false
    [(0xddfdd5ddddddd95c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000500 : Winning 30 0x200003 0x80000000500 :=
  nodePacked 9 2 false
    [(0xddfdf5ddddddd8dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2200002020, .force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.fork 3 2 6)))))),
    (0x2202020022020000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000600 : Winning 30 0x200003 0x80000000600 :=
  nodePacked 8 2 false
    [(0x77f7f3bbd55de0e4, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8, .force 12 4 (.force 41 61 (.force 63 42 (.force 29 46 (.force 17 25 (.force 33 49 (.force 37 45 (.force 53 5 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))))),
    (0x8008004422821010, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 56 24 (.force 26 11 (.force 16 31 (.fork 48 32 52)))))))),
    (0x800040008000800, .force 4 12 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 55 (.force 6 54 (.force 7 5 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000810 : Winning 30 0x200003 0x80000000810 :=
  nodePacked 37 2 false
    [(0xd7ddd5ddd5ddd5cc, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e00000020000,
     True.intro⟩

public theorem win_200003_80000000820 : Winning 30 0x200003 0x80000000820 :=
  nodePacked 25 2 false
    [(0x7777f0bbd5dde7cc, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8080074000001010, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))),
    (0x8000420020000, .force 3 2 (.force 41 61 (.force 42 63 (.force 9 57 (.force 12 6 (.fork 8 4 59))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808800000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_888000000010,
     True.intro⟩

public theorem win_200003_80000000c00 : Winning 30 0x200003 0x80000000c00 :=
  nodePacked 9 2 false
    [(0xd5fdf5ddd5ddd1dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2200002020, .force 63 42 (.force 41 61 (.force 25 57 (.force 29 17 (.force 12 46 (.fork 3 2 6)))))),
    (0x2202000002020000, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 42 63 (.force 60 41 (.fork 20 23 40))))))))),
    (0x20020000000, .force 5 13 (.force 3 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_400040004400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4000400000004400,
     True.intro⟩

public theorem win_200003_80000001010 : Winning 30 0x200003 0x80000001010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xfff0f7f0ffd8efe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000001020 : Winning 30 0x200003 0x80000001020 :=
  nodePacked 17 2 false
    [(0xc, .force 29 25 (.force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.fork 63 42 62))))))),
    (0xfff0f7f0ffd8efd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x7000b00050000, .force 25 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.fork 51 34 54)))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61))))))),
    (0x8000000000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002004 : Winning 30 0x200003 0x80000002004 :=
  nodePacked 48 3 false
    [(0x7bfc73de79de5bd8, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8402842002008420, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x180010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))),
    (0x4000000, .force 32 16 (.force 42 63 (.force 37 47 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002010 : Winning 30 0x200003 0x80000002010 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff47770ffd0dfe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002020 : Winning 30 0x200003 0x80000002020 :=
  nodePacked 51 2 false
    [(0x3002a000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f7d1fdd0dfd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 63 42 (.fork 55 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000002400 : Winning 30 0x200003 0x80000002400 :=
  nodePacked 48 2 false
    [(0x7bde70de7bde5bdc, .force 16 32 (.force 26 31 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8420072084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000004010 : Winning 30 0x200003 0x80000004010 :=
  nodePacked 37 2 false
    [(0xdfddd5ddfddd9dcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000004020 : Winning 30 0x200003 0x80000004020 :=
  nodePacked 51 2 false
    [(0x3000a000d044c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4f7f1ffd0bb90, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000004080 : Winning 30 0x200003 0x80000004080 :=
  nodePacked 37 2 false
    [(0xdfddd5ddfddd9d5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000004100 : Winning 30 0x200003 0x80000004100 :=
  nodePacked 15 2 false
    [(0x3adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xfffff7ffffdf0000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000004200 : Winning 30 0x200003 0x80000004200 :=
  nodePacked 48 2 false
    [(0x7bde73de7bde0ddc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084208400b020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 33 45 (.fork 3 2 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000004800 : Winning 30 0x200003 0x80000004800 :=
  nodePacked 25 2 false
    [(0xd5fdf5ddd5dd95dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40888000000000,
     True.intro⟩

public theorem win_200003_80000006000 : Winning 30 0x200003 0x80000006000 :=
  nodePacked 12 2 false
    [(0x7775b39bfddd8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x882442400020110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x8008004002000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000008010 : Winning 30 0x200003 0x80000008010 :=
  nodePacked 25 2 false
    [(0xddfdd5dddddd5dcc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000008400 : Winning 30 0x200003 0x80000008400 :=
  nodePacked 25 2 false
    [(0xddddf5dddddd59dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000c000 : Winning 30 0x200003 0x8000000c000 :=
  nodePacked 12 2 false
    [(0x7777b3bbfddd2eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x880440400020110, .force 41 61 (.force 3 2 (.force 6 9 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x8008004002000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010010 : Winning 30 0x200003 0x80000010010 :=
  nodePacked 5 2 false
    [(0xdfddd5ddfddcddcc, .force 13 9 (.force 37 53 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2200202022200, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.fork 41 56 61)))))),
    (0x20002000000000, .force 2 3 (.force 9 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))),
    (0x2000020000000000, .force 3 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010020 : Winning 30 0x200003 0x80000010020 :=
  nodePacked 38 2 false
    [(0x7777b3bfddd0eecc, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 42 63 (.fork 34 17 46)))))),
    (0x88084400220e0000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010040 : Winning 30 0x200003 0x80000010040 :=
  nodePacked 25 2 false
    [(0xddfdf5dddddcdd9c, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010080 : Winning 30 0x200003 0x80000010080 :=
  nodePacked 25 2 false
    [(0xddfdd5dddddcdd5c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010100 : Winning 30 0x200003 0x80000010100 :=
  nodePacked 25 2 false
    [(0xddfdf5dddddcdcdc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010200 : Winning 30 0x200003 0x80000010200 :=
  nodePacked 25 2 false
    [(0xddddd5dddddcdddc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.force 8 59 (.force 12 4 (.force 44 28 (.fork 38 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010400 : Winning 30 0x200003 0x80000010400 :=
  nodePacked 25 2 false
    [(0xddfdf5dddddcd9dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000010800 : Winning 30 0x200003 0x80000010800 :=
  nodePacked 25 2 false
    [(0xd5fdf5ddd5dcd5dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808800020000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_888000020000,
     True.intro⟩

public theorem win_200003_80000011000 : Winning 30 0x200003 0x80000011000 :=
  nodePacked 37 2 false
    [(0xddddf0dddddccddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x22050022022220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x200000200000000, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2000020000000000, .force 5 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
