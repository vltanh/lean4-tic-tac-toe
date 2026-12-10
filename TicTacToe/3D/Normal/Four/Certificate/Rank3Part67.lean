module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_4000000000000028 : Winning 30 0x200003 0x4000000000000028 :=
  nodePacked 17 2 false
    [(0x37f7bbbbddddee04, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8000000220011d0, .force 33 49 (.force 41 61 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63)))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 37 13 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))))),
    (0x8000444000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000000104 : Winning 30 0x200003 0x4000000000000104 :=
  nodePacked 25 3 false
    [(0x9fddd9dfdd9ddcd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x400000, .force 42 63 (.force 61 41 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))))]
    [17, 42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_420000000800002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000800000,
     True.intro⟩

public theorem win_200003_4000000000002004 : Winning 30 0x200003 0x4000000000002004 :=
  nodePacked 37 3 false
    [(0xbde7bde7bde5bd8, .force 42 63 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x401800084018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x3000000100000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000000000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))))]
    [5, 42, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_420000000000202,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000000000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_420000000000204,
     True.intro⟩

public theorem win_200003_4000000000004008 : Winning 30 0x200003 0x4000000000004008 :=
  nodePacked 25 2 false
    [(0x37f3bbbb99ddaee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x880c044404001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20000, .force 41 61 (.force 63 42 (.force 9 57 (.force 5 13 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444002000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4440002000000000,
     True.intro⟩

public theorem win_200003_4000000000004040 : Winning 30 0x200003 0x4000000000004040 :=
  nodePacked 5 2 false
    [(0x9401840184010004, .force 10 15 (.force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0xbde3bde3bde3b98, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 2 3 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x20002000000000, .force 63 42 (.force 41 61 (.force 10 15 (.force 3 2 (.force 22 60 (.fork 23 20 43)))))),
    (0x2000000000000000, .force 2 3 (.force 37 53 (.force 9 13 (.force 63 42 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_702000000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_e02000000000000,
     True.intro⟩

public theorem win_200003_4000000000100010 : Winning 30 0x200003 0x4000000000100010 :=
  nodePacked 37 2 false
    [(0x9fcdddcfddcdddcc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_4000000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400000000070000,
     True.intro⟩

public theorem win_200003_4000000000100020 : Winning 30 0x200003 0x4000000000100020 :=
  nodePacked 51 2 false
    [(0x7f7fbbbddcdeecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xb800004022001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000104000 : Winning 30 0x200003 0x4000000000104000 :=
  nodePacked 37 2 false
    [(0x9fdd9ddf9dcd9ddc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700000000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e00000000010000,
     True.intro⟩

public theorem win_200003_4000000000400010 : Winning 30 0x200003 0x4000000000400010 :=
  nodePacked 37 2 false
    [(0x80000004, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x3bde7bdf7b9e7bc8, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840004018400, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000400020 : Winning 30 0x200003 0x4000000000400020 :=
  nodePacked 38 2 false
    [(0x2000114, .force 42 63 (.force 34 46 (.force 17 51 (.force 33 49 (.force 35 32 (.fork 41 44 61)))))),
    (0x3777bbbfdd9deec8, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x1000, .force 55 4 (.force 2 3 (.force 63 42 (.force 51 59 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.fork 26 14 31))))))))),
    (0x8400020020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 2 3 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 48 24 (.force 16 32 (.fork 26 15 31))))))))))),
    (0x880000000000000, .force 3 2 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.fork 41 44 61)))))),
    (0x8000000000000000, .force 4 55 (.force 2 3 (.force 12 8 (.force 51 25 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.fork 26 14 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000404000 : Winning 30 0x200003 0x4000000000404000 :=
  nodePacked 26 2 false
    [(0x10800000000084, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x3bee3bde3b9e3b58, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x400000000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x180010000, .force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.fork 41 56 61)))))),
    (0x2000000000, .force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))),
    (0x40000000000, .force 2 3 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))))),
    (0x1000000000000, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 27 24 (.fork 51 34 39))))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 3 2 (.force 42 58 (.force 18 33 (.force 17 19 (.force 25 29 (.force 27 24 (.fork 51 34 39)))))))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_400040005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000400040001000,
     True.intro⟩

public theorem win_200003_4000000002000004 : Winning 30 0x200003 0x4000000002000004 :=
  nodePacked 37 3 false
    [(0x3bde7bdf799e3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000084018420, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x404040, .force 42 63 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x1800000000000, .force 41 61 (.force 45 33 (.force 5 53 (.force 15 10 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))]
    [42, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_420000000001004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_420040000001000,
     True.intro⟩

public theorem win_200003_4000000010000004 : Winning 30 0x200003 0x4000000010000004 :=
  nodePacked 25 3 false
    [(0x9fddd9dfcd9dddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22222000402220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13))))))))),
    (0x2000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000040000,
     True.intro⟩

public theorem win_200003_4000000010000008 : Winning 30 0x200003 0x4000000010000008 :=
  nodePacked 25 2 false
    [(0x8fdddddfcd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000402220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000010100000 : Winning 30 0x200003 0x4000000010100000 :=
  nodePacked 16 2 false
    [(0x3bde7bde0bce7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x420040000000020, .force 48 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x8020e4008000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x8000000000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 26 31 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000010400000 : Winning 30 0x200003 0x4000000010400000 :=
  nodePacked 25 2 false
    [(0x777fbbb0d9deeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8808044400001110, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0xe0020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x3080000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000020000004 : Winning 30 0x200003 0x4000000020000004 :=
  nodePacked 5 3 false
    [(0x9dddd9dddd9dddd8, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x2202220202022200, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002000400000, .force 42 63 (.force 10 15 (.force 9 13 (.force 8 11 (.force 25 59 (.fork 41 57 61))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040020000004,
     True.intro⟩

public theorem win_200003_4000000040000004 : Winning 30 0x200003 0x4000000040000004 :=
  nodePacked 25 3 false
    [(0x777bbbb9dddaee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x9888004400001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13))))))))),
    (0x2000000000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))]
    [14, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_464000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8424000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4424000000000000,
     True.intro⟩

public theorem win_200003_4000000040000008 : Winning 30 0x200003 0x4000000040000008 :=
  nodePacked 25 2 false
    [(0x37f7bbbb0dddaee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808044490001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 63 42 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444002000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4404002000000000,
     True.intro⟩

public theorem win_200003_4000000040004000 : Winning 30 0x200003 0x4000000040004000 :=
  nodePacked 46 2 false
    [(0x100000000040044c, .force 61 41 (.force 42 63 (.force 34 38 (.force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.fork 53 5 57)))))))),
    (0xfff91ffbf0f3bb0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x2a0000908000, .force 3 2 (.force 42 63 (.force 34 38 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))))]
    [42, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10c008000_1111000000000,
     transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10c008000_119000000000,
     transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10c008000_113000000000,
     True.intro⟩

public theorem win_200003_4000000040400000 : Winning 30 0x200003 0x4000000040400000 :=
  nodePacked 26 2 false
    [(0x10002130010084, .force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 11 8 (.fork 41 56 61)))))),
    (0x3bee3bde0b9e3b58, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x400000000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x800080000000, .force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.fork 41 56 61)))))),
    (0x40000000000, .force 2 3 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))))),
    (0x1000000000000, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55))))))))),
    (0x8000000000000000, .force 16 31 (.force 2 3 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_400040005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000400000005000,
     True.intro⟩

public theorem win_200003_4000020000000010 : Winning 30 0x200003 0x4000020000000010 :=
  nodePacked 37 2 false
    [(0x3bde79df7bde7bcc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 22 28 (.fork 23 20 43)))))))))),
    (0x8401840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000000020 : Winning 30 0x200003 0x4000020000000020 :=
  nodePacked 17 2 false
    [(0x7f7b9bbddddeecc, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xb800440022001110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x4400000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 63 42 (.force 22 30 (.fork 23 20 43))))))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000000400 : Winning 30 0x200003 0x4000020000000400 :=
  nodePacked 48 2 false
    [(0x3bde79de7bde7bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420802084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 42 63 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 18 19 (.fork 3 2 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020000004000 : Winning 30 0x200003 0x4000020000004000 :=
  nodePacked 37 2 false
    [(0xfde39de3bde3bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x40000008400, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))),
    (0xb001800184010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e00000000008000,
     True.intro⟩

public theorem win_200003_4000020010000000 : Winning 30 0x200003 0x4000020010000000 :=
  nodePacked 12 2 false
    [(0x3777b9bfcdddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 42 63 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888404022020000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 6 7 (.fork 3 2 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000020040000000 : Winning 30 0x200003 0x4000020040000000 :=
  nodePacked 37 2 false
    [(0x3ade39debb9a33dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000c20, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8501840104450000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d00000000008000,
     True.intro⟩

public theorem win_200003_4000040000000010 : Winning 30 0x200003 0x4000040000000010 :=
  nodePacked 17 2 false
    [(0xd000d000d0008, .force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57))))),
    (0xbff0fbf0ff90ffe0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000, .force 2 3 (.force 49 33 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 13 5 37)))))),
    (0x2000200000000, .force 25 29 (.force 41 61 (.force 51 34 (.force 57 9 (.force 60 54 (.fork 3 2 22))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040000010004,
     True.intro⟩

public theorem win_200003_4000040000000020 : Winning 30 0x200003 0x4000040000000020 :=
  nodePacked 17 2 false
    [(0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff0fbf0ff90ffd0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x3000b000d0000, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 38 12 (.force 60 54 (.fork 3 2 22))))))),
    (0x400000, .force 2 3 (.force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27))))))))),
    (0x4000000000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [2, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040000020004,
     moveForcesPacked 2 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4000040000020408),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040000028000,
     True.intro⟩

public theorem win_200003_4000040010000000 : Winning 30 0x200003 0x4000040010000000 :=
  nodePacked 25 2 false
    [(0x9fddd0dfcd9dddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x400000, .force 2 3 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 38 12 (.force 4 55 (.force 44 35 (.force 36 40 (.force 20 52 (.force 22 23 (.fork 3 2 60))))))))))))))),
    (0x2000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8420000000040000,
     True.intro⟩

public theorem win_200003_4000080000000010 : Winning 30 0x200003 0x4000080000000010 :=
  nodePacked 37 2 false
    [(0x9dddd5ddfdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000000020 : Winning 30 0x200003 0x4000080000000020 :=
  nodePacked 51 2 false
    [(0x3000a004d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xbff4f3f1ff90ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000080000004000 : Winning 30 0x200003 0x4000080000004000 :=
  nodePacked 25 2 false
    [(0x9dfd95dd9ddd9ddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 60 22 (.fork 9 6 57)))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444800000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4440800000000000,
     True.intro⟩

public theorem win_200003_4000080010000000 : Winning 30 0x200003 0x4000080010000000 :=
  nodePacked 25 2 false
    [(0x9dfdd5dd0ddddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xe0020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000400000004000 : Winning 30 0x200003 0x4000400000004000 :=
  nodePacked 30 2 false
    [(0xfffb1bbbf0fbbb0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x84400900000, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.force 15 45 (.force 11 7 (.force 26 56 (.fork 10 5 58))))))))]
    [2, 3, 6, 10, 22, 41, 42, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000400060000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000400042000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000400050000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_40004000c0000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000400040001000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4008400040000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_c000400040000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000404040000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000400440000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_224001_4000440040000000,
     True.intro⟩

public theorem win_200003_4000400040000000 : Winning 30 0x200003 0x4000400040000000 :=
  nodePacked 14 2 false
    [(0xfffb0ff9b8baff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10024041000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000e0000500000, .force 2 3 (.force 10 6 (.force 15 5 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_800080008000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_800080008001000,
     True.intro⟩

public theorem win_200003_5000000000000010 : Winning 30 0x200003 0x5000000000000010 :=
  nodePacked 37 2 false
    [(0x8fdddddfdd9dddc4, .force 61 41 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022022208, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000400020, .force 61 41 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000000020 : Winning 30 0x200003 0x5000000000000020 :=
  nodePacked 51 2 false
    [(0x80000000400004, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x2777bbbbdd9defc8, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8800400022001010, .force 61 41 (.force 3 2 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19)))))),
    (0x44000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000004000 : Winning 30 0x200003 0x5000000000004000 :=
  nodePacked 15 2 false
    [(0x4, .force 10 5 (.force 42 63 (.force 61 41 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x2fde3bde3b9e3b98, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x460, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x21802184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x400000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000040000000000, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000000040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000400000004000,
     True.intro⟩

public theorem win_200003_5000000010000000 : Winning 30 0x200003 0x5000000010000000 :=
  nodePacked 12 2 false
    [(0x40000400004, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x2537bbbfcd9deee8, .force 63 42 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.fork 3 2 6)))))),
    (0x8ac8404022020000, .force 61 41 (.force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000040000000 : Winning 30 0x200003 0x5000000040000000 :=
  nodePacked 15 2 false
    [(0x8401840084010004, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 37 53 (.fork 25 17 49)))))),
    (0x2bde3bdf3b9e3bd8, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20000000000420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x2000400000, .force 3 2 (.force 42 63 (.force 61 41 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000000040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000400040000000,
     True.intro⟩

public theorem win_200003_6000000000000010 : Winning 30 0x200003 0x6000000000000010 :=
  nodePacked 17 2 false
    [(0x22104000045000c, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0xdd4fbf0ff98ffe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x2000300000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 12 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))),
    (0xc00000000, .force 63 42 (.force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 22 60 (.fork 23 20 43))))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))))),
    (0x1000000000000000, .force 63 42 (.force 29 25 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000100400,
     True.intro⟩

public theorem win_200003_6000000000000020 : Winning 30 0x200003 0x6000000000000020 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x1777dbbbdd9dcfc8, .force 63 42 (.force 25 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x880244022403010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 63 42 (.force 22 28 (.fork 23 20 43)))))))),
    (0x8000000000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000000410,
     True.intro⟩

public theorem win_200003_6000000000000400 : Winning 30 0x200003 0x6000000000000400 :=
  nodePacked 17 2 false
    [(0x7779bbbddddcbec, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880644022003010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 49 33 (.force 3 2 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 60 22 (.fork 40 20 43))))))))),
    (0x1000000000000000, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_480040000000400,
     True.intro⟩

public theorem win_200003_6000000000004000 : Winning 30 0x200003 0x6000000000004000 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x1777bbbb9d9daee8, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880044022401110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))))))]
    [30, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_444000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4440000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_440040000000400,
     True.intro⟩

public theorem win_200003_6000000010000000 : Winning 30 0x200003 0x6000000010000000 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x1777bbbbcd9deee8, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880444022401110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000040400,
     True.intro⟩

public theorem win_200003_6000000040000000 : Winning 30 0x200003 0x6000000040000000 :=
  nodePacked 12 2 false
    [(0x40000400004, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x1777bbbf9d9daee8, .force 63 42 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 29 17 46))))),
    (0x888004022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [4, 8, 14, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000008000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000008000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080008000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8880000008000000,
     True.intro⟩

public theorem win_200003_8000000000000014 : Winning 30 0x200003 0x8000000000000014 :=
  nodePacked 37 3 false
    [(0xfddddddddddddc8, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 56 52 (.fork 26 11 15)))))))))),
    (0x22022200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x20200000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x7000200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x2000000000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 57 25 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 32 16 (.force 51 50 (.force 35 34 (.force 18 3 (.force 38 44 (.fork 39 27 36)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000018 : Winning 30 0x200003 0x8000000000000018 :=
  nodePacked 5 2 false
    [(0xbdcd5ddfd5dcd84, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2023240, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 47))))))))),
    (0x5000220200000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x1002000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 10 15 (.force 11 8 (.force 26 56 (.force 31 16 (.force 28 30 (.force 19 22 (.fork 27 23 24))))))))))),
    (0x422000000000000, .force 15 10 (.force 61 41 (.force 13 9 (.force 12 14 (.force 45 29 (.force 60 30 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.fork 48 32 37))))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_42100020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_842000020000,
     True.intro⟩

public theorem win_200003_8000000000000024 : Winning 30 0x200003 0x8000000000000024 :=
  nodePacked 17 3 false
    [(0x5240030000d00208, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0xdb39cfbdd09cdd0, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400022003000, .force 33 49 (.force 41 61 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 37 15 45))))))))))),
    (0x40000, .force 33 49 (.force 41 61 (.force 37 45 (.force 34 51 (.force 32 35 (.force 48 16 (.force 26 15 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))))),
    (0x200000000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))))]
    [34, 50, 51, 61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_2020040000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_220040000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20060000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20040000000410,
     True.intro⟩

public theorem win_200003_8000000000000028 : Winning 30 0x200003 0x8000000000000028 :=
  nodePacked 51 2 false
    [(0x5b790bbdd0dcc04, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))),
    (0x8004440000011d0, .force 17 34 (.force 49 33 (.force 48 50 (.force 29 25 (.force 61 41 (.force 57 53 (.force 45 13 (.force 60 54 (.force 15 30 (.force 26 37 (.fork 16 31 32))))))))))),
    (0x7240230000500200, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 12 38 (.force 8 4 (.force 42 59 (.fork 37 13 47))))))))),
    (0x20002000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 57 53 (.force 60 54 (.force 20 40 (.force 52 56 (.force 4 36 (.force 38 55 (.fork 12 8 25))))))))))),
    (0x2000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))))))]
    [17, 23, 34, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000000000020028,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000000000820008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000000000020408,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000080000020008,
     True.intro⟩

public theorem win_200003_8000000000000030 : Winning 30 0x200003 0x8000000000000030 :=
  nodePacked 17 2 false
    [(0x7000b00050004, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x7ff0fff0ffd8ff00, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.fork 37 15 45)))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10040000100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_41000100010,
     True.intro⟩

public theorem win_200003_8000000000000050 : Winning 30 0x200003 0x8000000000000050 :=
  nodePacked 5 2 false
    [(0x9dcdddddddddd8c, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x22022200, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30)))))),
    (0x20200000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x1002000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 60 22 (.force 40 20 (.force 10 15 (.force 8 11 (.fork 42 43 59))))))))),
    (0x7000200000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x622000000000000, .force 13 9 (.force 41 61 (.force 3 2 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000060 : Winning 30 0x200003 0x8000000000000060 :=
  nodePacked 17 2 false
    [(0x7000b00054404, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x7ff0fff0ffd8bb00, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.fork 37 15 45)))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10040000100010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10041000000010,
     True.intro⟩

public theorem win_200003_8000000000000090 : Winning 30 0x200003 0x8000000000000090 :=
  nodePacked 5 2 false
    [(0x5bdcdddfdddddd4c, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x22022200, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30)))))),
    (0x401002000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 12 6 (.force 51 38 (.fork 17 29 34))))))),
    (0x2000220000000000, .force 3 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 9 25))))))),
    (0x22000000000000, .force 9 13 (.force 41 61 (.force 3 2 (.force 12 6 (.force 60 22 (.force 20 40 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000000000000a0 : Winning 30 0x200003 0x80000000000000a0 :=
  nodePacked 4 2 false
    [(0xc, .force 12 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 51 25 (.force 34 17 (.force 42 46 (.force 60 28 (.fork 40 20 43))))))))),
    (0x777ed37fd57ee40, .force 38 55 (.force 3 2 (.force 12 8 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x100, .force 3 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 12))))))))),
    (0x1000, .force 3 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))))),
    (0x88810c802880000, .force 3 2 (.force 8 12 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.force 26 11 (.force 16 31 (.fork 48 32 52))))))))),
    (0x7000020000000000, .force 12 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000104 : Winning 30 0x200003 0x8000000000000104 :=
  nodePacked 17 3 false
    [(0x5dddbdddddddced8, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x22002200000020, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400022003000, .force 33 49 (.force 41 61 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 37 15 45))))))))))),
    (0x200020000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x2000000000000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000110 : Winning 30 0x200003 0x8000000000000110 :=
  nodePacked 25 2 false
    [(0x5fdddddfdddddccc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000120 : Winning 30 0x200003 0x8000000000000120 :=
  nodePacked 48 2 false
    [(0x4000600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff0fff0ffd8fed0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000210 : Winning 30 0x200003 0x8000000000000210 :=
  nodePacked 17 2 false
    [(0xd000d0005000c, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x7ff0fff0ffd8fde0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.fork 38 12 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000220 : Winning 30 0x200003 0x8000000000000220 :=
  nodePacked 48 2 false
    [(0x600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0ffd0fdd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000410 : Winning 30 0x200003 0x8000000000000410 :=
  nodePacked 25 2 false
    [(0x5fdddddfddddd9cc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000420 : Winning 30 0x200003 0x8000000000000420 :=
  nodePacked 48 2 false
    [(0x4000600004044, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff0fff0ffd8bb90, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000480 : Winning 30 0x200003 0x8000000000000480 :=
  nodePacked 25 2 false
    [(0x5fdddddfddddd95c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
