module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1000000010040000 : Winning 30 0x200003 0x1000000010040000 :=
  nodePacked 12 2 false
    [(0x6777bbbfcdd9eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 3 2 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000010080000 : Winning 30 0x200003 0x1000000010080000 :=
  nodePacked 12 2 false
    [(0x6777bbbfcd95eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8888444020020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [22, 25] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000012080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000010480000,
     True.intro⟩

public theorem win_200003_1000000010800000 : Winning 30 0x200003 0x1000000010800000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffef5f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000011000000 : Winning 30 0x200003 0x1000000011000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffeece4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000d0000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000e0000,
     True.intro⟩

public theorem win_200003_1000000012000000 : Winning 30 0x200003 0x1000000012000000 :=
  nodePacked 51 2 false
    [(0x80000000c, .force 41 61 (.force 63 42 (.force 17 34 (.force 33 49 (.force 37 45 (.force 53 5 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))),
    (0xeff0efd1ed90cff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7002600072000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [12, 19, 22, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1011002000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1010002000000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1010002000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1110002000000000,
     True.intro⟩

public theorem win_200003_1000000018000000 : Winning 30 0x200003 0x1000000018000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffffe7df0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000004 : Winning 30 0x200003 0x1000000020000004 :=
  nodePacked 5 3 false
    [(0xcdddddddddddddd8, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x2202220202022200, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 10 15 (.force 42 63 (.force 9 13 (.force 8 11 (.force 25 59 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000010 : Winning 30 0x200003 0x1000000020000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff0fff0dfd8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000020 : Winning 30 0x200003 0x1000000020000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xeff4fff0dfd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000400 : Winning 30 0x200003 0x1000000020000400 :=
  nodePacked 51 2 false
    [(0xf77bbbbddddeaec, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xe080444002001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020004000 : Winning 30 0x200003 0x1000000020004000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xefffffffdfdf0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020010000 : Winning 30 0x200003 0x1000000020010000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x110, .force 63 42 (.force 41 61 (.force 3 2 (.force 23 43 (.force 22 20 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xefffffffdfde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020020000 : Winning 30 0x200003 0x1000000020020000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf5bdc7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000030000000 : Winning 30 0x200003 0x1000000030000000 :=
  nodePacked 15 2 false
    [(0x6bde6bdf0bde6bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x8421842004010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [12, 30, 31, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000030001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000070000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100030000000,
     True.intro⟩

public theorem win_200003_1000000040000010 : Winning 30 0x200003 0x1000000040000010 :=
  nodePacked 15 2 false
    [(0x6bde7bdf3bde7bcc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8401840084010000, .force 2 3 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040000020 : Winning 30 0x200003 0x1000000040000020 :=
  nodePacked 25 2 false
    [(0x2f779bbb9ddd2ecc, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x88000000000110, .force 29 17 (.force 41 61 (.force 3 2 (.force 63 42 (.force 12 46 (.fork 9 6 57)))))),
    (0x4000004000005000, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 48 50 (.fork 63 42 58))))))),
    (0x440420020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))))]
    [15, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000004004010,
     True.intro⟩

public theorem win_200003_1000000040000040 : Winning 30 0x200003 0x1000000040000040 :=
  nodePacked 15 2 false
    [(0x6ece7bde3bde7b9c, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x20000000000420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x8111840104010000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x2080000000, .force 3 2 (.force 7 11 (.force 41 61 (.force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.force 35 44 (.fork 51 19 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040000080 : Winning 30 0x200003 0x1000000040000080 :=
  nodePacked 15 2 false
    [(0x6bde7bdf3bde7b5c, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.force 3 2 (.force 23 43 (.force 27 19 (.force 25 24 (.force 17 29 (.fork 51 34 39))))))))),
    (0x8401840084010000, .force 2 3 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20002000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040000100 : Winning 30 0x200003 0x1000000040000100 :=
  nodePacked 15 2 false
    [(0x7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffffffbfdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040000200 : Winning 30 0x200003 0x1000000040000200 :=
  nodePacked 15 2 false
    [(0xbde7bdebbde70dc, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x420002100000520, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xc000840000000800, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))))),
    (0x2001000004010000, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040000400 : Winning 30 0x200003 0x1000000040000400 :=
  nodePacked 25 2 false
    [(0xcddddddd0ddd5bdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222022290002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12)))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 3 2 (.force 51 34 (.fork 12 6 38))))))))]
    [15, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_84004004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_84000004004000,
     True.intro⟩

public theorem win_200003_1000000040001000 : Winning 30 0x200003 0x1000000040001000 :=
  nodePacked 15 2 false
    [(0x6bde6bdf2bde6bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420002000000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8001840084010000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000050001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100040001000,
     True.intro⟩

public theorem win_200003_1000000040002000 : Winning 30 0x200003 0x1000000040002000 :=
  nodePacked 15 2 false
    [(0x6fde7bde3bde5bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040004000 : Winning 30 0x200003 0x1000000040004000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xafffbfffbfdf0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000400040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000000040004000,
     True.intro⟩

public theorem win_200003_1000000040008000 : Winning 30 0x200003 0x1000000040008000 :=
  nodePacked 45 2 false
    [(0x7002f040d0004, .force 61 41 (.force 29 13 (.force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))))),
    (0x400008, .force 41 61 (.force 33 37 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))),
    (0xff0ddd0bb907ff0, .force 41 61 (.force 33 37 (.force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x20000, .force 41 61 (.force 37 33 (.force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57))))))))),
    (0x8000000000000, .force 61 41 (.force 13 29 (.force 5 9 (.force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.fork 49 17 57))))))))),
    (0xc000000000000000, .force 3 2 (.force 61 41 (.force 29 13 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200821_100020004008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200821_100020004000400,
     True.intro⟩

public theorem win_200003_1000000040010000 : Winning 30 0x200003 0x1000000040010000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 39 55 (.fork 27 19 51))))))),
    (0xefffffffbfde4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040020000 : Winning 30 0x200003 0x1000000040020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0xefffffffbfdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000040040000 : Winning 30 0x200003 0x1000000040040000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf3b9a7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x8421842080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [22, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000040440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000044040000,
     True.intro⟩

public theorem win_200003_1000000040080000 : Winning 30 0x200003 0x1000000040080000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf3bd67bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000041000000 : Winning 30 0x200003 0x1000000041000000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf3ade7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 41 61 (.fork 26 16 56)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000042000000 : Winning 30 0x200003 0x1000000042000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffffffbddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000048000000 : Winning 30 0x200003 0x1000000048000000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf33de7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000050000000 : Winning 30 0x200003 0x1000000050000000 :=
  nodePacked 15 2 false
    [(0x6adc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0xefffefff0fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [12, 29, 31, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000050001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000070000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000d0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100050000000,
     True.intro⟩

public theorem win_200003_1000000060000000 : Winning 30 0x200003 0x1000000060000000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf0bde7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x8421842004010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000070000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000e0000000,
     True.intro⟩

public theorem win_200003_1000000080000010 : Winning 30 0x200003 0x1000000080000010 :=
  nodePacked 37 2 false
    [(0xcddddddd7dddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080000020 : Winning 30 0x200003 0x1000000080000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xeff0fff17fd0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080004000 : Winning 30 0x200003 0x1000000080004000 :=
  nodePacked 51 2 false
    [(0x6777fbbb5dddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080010000 : Winning 30 0x200003 0x1000000080010000 :=
  nodePacked 25 2 false
    [(0x6777bbbb0ddcefec, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444410001010, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x60020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080020000 : Winning 30 0x200003 0x1000000080020000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 41 61 (.force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))))),
    (0xefffffff7fdd0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000090000000 : Winning 30 0x200003 0x1000000090000000 :=
  nodePacked 15 2 false
    [(0x6adc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 41 61 (.force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))))),
    (0xefffefff0fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [12, 29, 30, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000090001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000d0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100090000000,
     True.intro⟩

public theorem win_200003_10000000c0000000 : Winning 30 0x200003 0x10000000c0000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 7 11 (.force 41 61 (.force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.force 35 44 (.fork 51 19 59))))))))),
    (0xefffffff0fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000d0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000e0000000,
     True.intro⟩

public theorem win_200003_1000000100000400 : Winning 30 0x200003 0x1000000100000400 :=
  nodePacked 51 2 false
    [(0xf77bbbafdddeaec, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xe080444002001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000100004000 : Winning 30 0x200003 0x1000000100004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffffffeffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000110000000 : Winning 30 0x200003 0x1000000110000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffffffeefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000140000000 : Winning 30 0x200003 0x1000000140000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffffebfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000200000400 : Winning 30 0x200003 0x1000000200000400 :=
  nodePacked 25 2 false
    [(0x777fbb9ddddeaec, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0xc888044400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2000000020020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000200004000 : Winning 30 0x200003 0x1000000200004000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xeffffffdffdf0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000210000000 : Winning 30 0x200003 0x1000000210000000 :=
  nodePacked 12 2 false
    [(0x6777bbbdcdddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000240000000 : Winning 30 0x200003 0x1000000240000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffffdbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000400002000 : Winning 30 0x200003 0x1000000400002000 :=
  nodePacked 15 2 false
    [(0x6bde7bdafbde5bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000402000000 : Winning 30 0x200003 0x1000000402000000 :=
  nodePacked 15 2 false
    [(0x4000000043bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffbfffbfddb4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000410000000 : Winning 30 0x200003 0x1000000410000000 :=
  nodePacked 12 2 false
    [(0x6777bbbbcdddeeec, .force 4 8 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000420000000 : Winning 30 0x200003 0x1000000420000000 :=
  nodePacked 15 2 false
    [(0x6bde7bdadbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000800004000 : Winning 30 0x200003 0x1000000800004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0xeffffff7ffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000810000000 : Winning 30 0x200003 0x1000000810000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffffff7efdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001000004000 : Winning 30 0x200003 0x1000001000004000 :=
  nodePacked 37 2 false
    [(0xcdddddcdfddd9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001010000000 : Winning 30 0x200003 0x1000001010000000 :=
  nodePacked 12 2 false
    [(0x6777bbafcdddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))),
    (0x8888444022020000, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001040000000 : Winning 30 0x200003 0x1000001040000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffffefbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002000004000 : Winning 30 0x200003 0x1000002000004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0xefffffdfffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002010000000 : Winning 30 0x200003 0x1000002010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffffdfefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002040000000 : Winning 30 0x200003 0x1000002040000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 5 10 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))))))),
    (0x3770, .force 41 61 (.force 63 42 (.force 3 2 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))),
    (0xefffffdfbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000004010000000 : Winning 30 0x200003 0x1000004010000000 :=
  nodePacked 12 2 false
    [(0x4000000040464c, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.force 32 47 (.force 48 16 (.fork 51 34 50))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xefbfffbfef9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008000004000 : Winning 30 0x200003 0x1000008000004000 :=
  nodePacked 51 2 false
    [(0x6777bb3bddddafec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008010000000 : Winning 30 0x200003 0x1000008010000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffff7fefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
