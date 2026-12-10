module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1000008040000000 : Winning 30 0x200003 0x1000008040000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffff7fbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010000000010 : Winning 30 0x200003 0x1000010000000010 :=
  nodePacked 37 2 false
    [(0xcddddcddfdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010000000020 : Winning 30 0x200003 0x1000010000000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xeff4fef0ffd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 41 61 (.fork 38 4 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010000000400 : Winning 30 0x200003 0x1000010000000400 :=
  nodePacked 51 2 false
    [(0x67f7babbddddeaec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010000004000 : Winning 30 0x200003 0x1000010000004000 :=
  nodePacked 51 2 false
    [(0x7000a000d044c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xeff0fef1ffd0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010010000000 : Winning 30 0x200003 0x1000010010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffffeffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010040000000 : Winning 30 0x200003 0x1000010040000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffeffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000020000000010 : Winning 30 0x200003 0x1000020000000010 :=
  nodePacked 37 2 false
    [(0x6ace79df7b9e7bc4, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000400420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 3 2 (.force 63 42 (.force 43 23 (.force 53 5 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8511840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2004028000,
     True.intro⟩

public theorem win_200003_1000020000000020 : Winning 30 0x200003 0x1000020000000020 :=
  nodePacked 25 2 false
    [(0x6f77b0bbdd9deec4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x80804d4000401110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x400000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 3 2 (.force 42 63 (.force 32 47 (.force 16 48 (.force 19 18 (.force 28 22 (.force 24 20 (.fork 26 27 31)))))))))))]
    [3, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2004008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4008012,
     True.intro⟩

public theorem win_200003_1000020000000400 : Winning 30 0x200003 0x1000020000000400 :=
  nodePacked 17 2 false
    [(0x7000b00054044, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xeff0fdf0ffd8bbb0, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000000000000, .force 3 2 (.force 29 25 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_80002004008000,
     True.intro⟩

public theorem win_200003_1000020000004000 : Winning 30 0x200003 0x1000020000004000 :=
  nodePacked 37 2 false
    [(0x8444, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x20200040003b30, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xefdfdddfbfdf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200002004008000,
     True.intro⟩

public theorem win_200003_1000020010000000 : Winning 30 0x200003 0x1000020010000000 :=
  nodePacked 37 2 false
    [(0x8004, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x20000000006f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xefdfeddfefdf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [3, 12, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2005008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d008000,
     True.intro⟩

public theorem win_200003_1000020040000000 : Winning 30 0x200003 0x1000020040000000 :=
  nodePacked 25 2 false
    [(0x8000000000004, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))),
    (0xeee4ddf10dd07ff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))),
    (0x113000eb00f0000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [3, 15, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4002004008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000400c000,
     True.intro⟩

public theorem win_200003_1000040000000020 : Winning 30 0x200003 0x1000040000000020 :=
  nodePacked 25 2 false
    [(0x4, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 48 50 58))))))))),
    (0x4000000000400008, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0xaff0fbf0dd98ffd0, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x5000f20070000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2000000000000, .force 17 29 (.force 41 61 (.force 51 34 (.force 3 2 (.force 35 19 (.fork 38 12 44)))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 37 15 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080000000010 : Winning 30 0x200003 0x1000080000000010 :=
  nodePacked 37 2 false
    [(0x6bde73defbde7bcc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080000000020 : Winning 30 0x200003 0x1000080000000020 :=
  nodePacked 51 2 false
    [(0x67f7b3bbddddee0c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x88004440220011d0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080010000000 : Winning 30 0x200003 0x1000080010000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffff7ffefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100000000020 : Winning 30 0x200003 0x1000100000000020 :=
  nodePacked 12 2 false
    [(0x6777abbbfdddeecc, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88000000000110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x800440400020000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.fork 25 51 57)))))),
    (0x2000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0x4000000000, .force 41 61 (.force 3 2 (.force 63 42 (.force 9 6 (.force 25 57 (.fork 29 17 46)))))),
    (0x8000000000000000, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100000004000 : Winning 30 0x200003 0x1000100000004000 :=
  nodePacked 12 2 false
    [(0x6777abbbfdddaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100000010000 : Winning 30 0x200003 0x1000100000010000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 3 2 (.force 9 6 (.fork 25 17 57)))))),
    (0xefffefffffde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100000020000 : Winning 30 0x200003 0x1000100000020000 :=
  nodePacked 37 2 false
    [(0x6ece6bdf6bdc6bdc, .force 5 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x130040000000420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x800080018000, .force 53 5 (.force 41 61 (.force 3 2 (.force 63 42 (.force 48 58 (.fork 33 18 45)))))),
    (0x8000000004000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.force 15 10 (.force 12 14 (.fork 63 42 46)))))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d000010,
     True.intro⟩

public theorem win_200003_1000100010000000 : Winning 30 0x200003 0x1000100010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffefffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100040000000 : Winning 30 0x200003 0x1000100040000000 :=
  nodePacked 15 2 false
    [(0x6adc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffefffafdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100040001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100050000000,
     True.intro⟩

public theorem win_200003_1000200000000010 : Winning 30 0x200003 0x1000200000000010 :=
  nodePacked 15 2 false
    [(0x6bde5bdefbde7bcc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840000000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200000000020 : Winning 30 0x200003 0x1000200000000020 :=
  nodePacked 25 2 false
    [(0x6f770bbb9ddd6ecc, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080004000001110, .force 17 29 (.force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0xd40400020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x8000020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 48 32 (.fork 18 17 33)))))))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000004004010,
     True.intro⟩

public theorem win_200003_1000200000010000 : Winning 30 0x200003 0x1000200000010000 :=
  nodePacked 15 2 false
    [(0x8c, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x7770, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0x800, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 25 51 (.force 26 50 (.fork 42 58 63))))))))),
    (0xefffdfffffde0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200000020000 : Winning 30 0x200003 0x1000200000020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefffdfffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200040000000 : Winning 30 0x200003 0x1000200040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffdfffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200400000000 : Winning 30 0x200003 0x1000200400000000 :=
  nodePacked 15 2 false
    [(0x6bde5bdafbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000000010 : Winning 30 0x200003 0x1000400000000010 :=
  nodePacked 37 2 false
    [(0xcddd9dddfdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000000020 : Winning 30 0x200003 0x1000400000000020 :=
  nodePacked 51 2 false
    [(0x6777abbbcdddefcc, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8880100032001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x40400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x4000000000, .force 3 2 (.force 19 35 (.force 42 63 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000004000 : Winning 30 0x200003 0x1000400000004000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xafffbfffbfdf0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000400040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000400000004000,
     True.intro⟩

public theorem win_200003_1000400000010000 : Winning 30 0x200003 0x1000400000010000 :=
  nodePacked 25 2 false
    [(0x6777abbbcddcefec, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044410001010, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x100020020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000020000 : Winning 30 0x200003 0x1000400000020000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefffbfffffdd0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400010000000 : Winning 30 0x200003 0x1000400010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xefffbfffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400040000000 : Winning 30 0x200003 0x1000400040000000 :=
  nodePacked 15 2 false
    [(0x3adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xafffbfffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000400040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000400040000000,
     True.intro⟩

public theorem win_200003_1000400400000000 : Winning 30 0x200003 0x1000400400000000 :=
  nodePacked 38 2 false
    [(0x404000044000c, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x80000000000010, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 12 25 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))),
    (0xc773a9b3ed93eee0, .force 4 55 (.force 3 2 (.force 12 8 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0x8000000001100, .force 55 4 (.force 3 2 (.force 63 42 (.force 23 43 (.force 7 39 (.force 22 20 (.force 52 37 (.fork 54 6 53)))))))),
    (0x2800120812080000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000000010 : Winning 30 0x200003 0x1000800000000010 :=
  nodePacked 37 2 false
    [(0xcddd5ddfddddddcc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202220022022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000000020 : Winning 30 0x200003 0x1000800000000020 :=
  nodePacked 51 2 false
    [(0x7088a000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xeff07771ffd0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000004000 : Winning 30 0x200003 0x1000800000004000 :=
  nodePacked 48 2 false
    [(0xe000e0006044c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xeff07ff0ffd8bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000010000 : Winning 30 0x200003 0x1000800000010000 :=
  nodePacked 25 2 false
    [(0xcddd5ddddddcdfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000020000 : Winning 30 0x200003 0x1000800000020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefff7fffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800010000000 : Winning 30 0x200003 0x1000800010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xefff7fffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1001000000004000 : Winning 30 0x200003 0x1001000000004000 :=
  nodePacked 25 2 false
    [(0x6666bbbbddddafec, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40000007000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000000e000000,
     True.intro⟩

public theorem win_200003_1001000010000000 : Winning 30 0x200003 0x1001000010000000 :=
  nodePacked 12 2 false
    [(0x6666bbbfcdddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b000000080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d000000080000,
     True.intro⟩

public theorem win_200003_1001000040000000 : Winning 30 0x200003 0x1001000040000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 63 42 (.force 31 47 (.fork 26 16 56)))))),
    (0xeeeeffffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1011000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1101000040000000,
     True.intro⟩

public theorem win_200003_1002000000004000 : Winning 30 0x200003 0x1002000000004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0xeffdffffffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002000010000000 : Winning 30 0x200003 0x1002000010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffdffffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002000040000000 : Winning 30 0x200003 0x1002000040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xeffdffffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004000000004000 : Winning 30 0x200003 0x1004000000004000 :=
  nodePacked 26 2 false
    [(0x2b9a7bde7bde3fdc, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0xc400000000000020, .force 3 2 (.force 16 31 (.force 48 32 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 63 42 (.force 23 43 (.fork 22 20 30))))))),
    (0x60802180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))),
    (0x40000000000, .force 16 31 (.force 3 2 (.force 41 61 (.force 11 56 (.force 48 32 (.fork 15 7 37)))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 15 47 (.force 11 7 (.fork 41 56 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004000000008000 : Winning 30 0x200003 0x1004000000008000 :=
  nodePacked 25 2 false
    [(0x6f739bbb9ddd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_204004004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200004004004000,
     True.intro⟩

public theorem win_200003_1004000010000000 : Winning 30 0x200003 0x1004000010000000 :=
  nodePacked 12 2 false
    [(0x6773bbbfcdddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 3 2 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004000020000000 : Winning 30 0x200003 0x1004000020000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xeff0fff0dfd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004000040000000 : Winning 30 0x200003 0x1004000040000000 :=
  nodePacked 15 2 false
    [(0x6fda7bde3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8021842184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004000080000000 : Winning 30 0x200003 0x1004000080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xeff0fff07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004100000000000 : Winning 30 0x200003 0x1004100000000000 :=
  nodePacked 12 2 false
    [(0x67730bbfddddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 3 2 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8888e44022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004400000000000 : Winning 30 0x200003 0x1004400000000000 :=
  nodePacked 25 2 false
    [(0x8888044410041014, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x6773abbbcdd9efe8, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x100020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1004800000000000 : Winning 30 0x200003 0x1004800000000000 :=
  nodePacked 51 2 false
    [(0x113000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xeee07ff1ffd0fff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 35 44 (.fork 3 2 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008000010000000 : Winning 30 0x200003 0x1008000010000000 :=
  nodePacked 12 2 false
    [(0x44, .force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 15 14 (.fork 5 9 10)))))),
    (0x208, .force 8 4 (.force 41 61 (.force 63 42 (.force 29 46 (.force 17 25 (.force 33 49 (.force 37 45 (.force 53 5 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))))),
    (0xadb0, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xedb7ffffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_1208000000080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_1048000000080000,
     True.intro⟩

public theorem win_200003_1010000010000000 : Winning 30 0x200003 0x1010000010000000 :=
  nodePacked 12 2 false
    [(0x6e66bbbbcdddeeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b000000080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_e000000080000,
     True.intro⟩

public theorem win_200003_1010000020000000 : Winning 30 0x200003 0x1010000020000000 :=
  nodePacked 48 2 false
    [(0x6bcefbde5bde7bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010000040000000 : Winning 30 0x200003 0x1010000040000000 :=
  nodePacked 15 2 false
    [(0x6ece7bde3bde7bdc, .force 63 42 (.force 31 47 (.force 5 10 (.force 26 16 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 63 42 (.force 31 47 (.fork 26 16 56)))))),
    (0x8020842184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1011000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1110000040000000,
     True.intro⟩

public theorem win_200003_1010000080000000 : Winning 30 0x200003 0x1010000080000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xefe0fff07fd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1010100000000000 : Winning 30 0x200003 0x1010100000000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xefe0eff0efd8eff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d000000080000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e000000080000,
     True.intro⟩

end TicTacToe.Qubic
