module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_280400009_4258000 : Winning 28 0x280400009 0x4258000 :=
  nodePacked 19 1 false
    [(0x6, .force 51 35 (.force 25 28 (.force 38 12 (.force 54 6 (.fork 60 41 57))))),
    (0xfff0ffd17b907ff0, .force 1 2 (.force 17 49 (.fork 51 34 35))),
    (0xe000c00020000, .force 2 1 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 23 27 63)))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280480009_2004258000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280480009_1000004258000,
     True.intro⟩

public theorem win_280400009_4270000 : Winning 28 0x280400009 0x4270000 :=
  nodePacked 19 1 false
    [(0xe0000d0028800006, .force 25 28 (.force 51 35 (.force 38 12 (.force 54 6 (.fork 60 41 57))))),
    (0xffff0fd5110fff0, .force 2 1 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 23 27 63))))),
    (0x1000020000000000, .force 25 28 (.force 51 35 (.force 23 27 (.force 63 43 (.force 59 55 (.force 42 8 (.fork 2 1 62)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280480009_6270000,
     True.intro⟩

public theorem win_280400009_42d0000 : Winning 28 0x280400009 0x42d0000 :=
  nodePacked 17 1 false
    [(0x2000000000006, .force 34 51 (.force 32 35 (.force 41 60 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 47 42 63))))))),
    (0xfffdfffd7b90fff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_280400009_1000000004250000 : Winning 28 0x280400009 0x1000000004250000 :=
  nodePacked 19 1 false
    [(0x6000400020006, .force 23 27 (.force 25 28 (.force 51 35 (.force 63 43 (.force 59 55 (.force 8 42 (.fork 12 4 38))))))),
    (0xeff1fff17b90fff0, .force 1 2 (.force 17 49 (.fork 51 34 35))),
    (0x8000800000000, .force 1 2 (.force 23 27 (.force 25 28 (.force 49 17 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 63 43 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008001_1000000070008 : Winning 28 0x282008001 0x1000000070008 :=
  nodePacked 19 1 false
    [(0x7ffe7bfd64007ff6, .force 22 28 (.force 23 27 (.force 63 47 (.fork 21 20 42)))),
    (0x800010500000, .force 27 23 (.force 51 39 (.force 10 5 (.force 12 38 (.force 8 4 (.force 42 59 (.fork 26 24 58))))))),
    (0x8000040009a00000, .force 5 10 (.force 28 22 (.force 30 29 (.force 60 45 (.force 12 44 (.force 13 14 (.force 9 1 (.force 51 38 (.fork 57 41 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008001_10000000d0008 : Winning 28 0x282008001 0x10000000d0008 :=
  nodePacked 17 1 false
    [(0x7ff67bf55dd07ff6, .force 21 29 (.fork 63 42 47)),
    (0x8000840820200000, .force 51 34 (.force 49 1 (.force 13 37 (.fork 12 14 38))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_282028001_90000000d0008,
     True.intro⟩

public theorem win_282008001_1000000250008 : Winning 28 0x282008001 0x1000000250008 :=
  nodePacked 17 1 false
    [(0x2000000006e22, .force 51 34 (.force 63 47 (.force 59 55 (.force 8 42 (.fork 12 4 38))))),
    (0x4004000001104, .force 47 63 (.force 49 1 (.force 37 13 (.force 32 42 (.fork 34 35 51))))),
    (0xfff0ffb97dd800d0, .force 1 49 (.force 5 10 (.force 51 34 (.force 13 9 (.fork 12 14 38))))),
    (0x8000400000000, .force 49 1 (.force 13 37 (.force 12 14 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008001_1040000050008 : Winning 28 0x282008001 0x1040000050008 :=
  nodePacked 17 1 false
    [(0x2002000002002, .force 51 34 (.force 27 39 (.force 19 23 (.force 29 21 (.fork 28 22 30))))),
    (0xfbdcfbdd59d85bd4, .force 5 10 (.force 21 29 (.force 49 1 (.fork 37 13 53)))),
    (0x420000024200420, .force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008001_1800000050008 : Winning 28 0x282008001 0x1800000050008 :=
  nodePacked 17 1 false
    [(0x2002000002002, .force 51 34 (.force 12 38 (.force 8 4 (.force 21 29 (.fork 42 59 63))))),
    (0xffdc7fdd5dd85bd4, .force 5 10 (.force 21 29 (.force 49 1 (.fork 37 13 53)))),
    (0x20000020200420, .force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008001_8001000000050008 : Winning 28 0x282008001 0x8001000000050008 :=
  nodePacked 51 1 false
    [(0x2006000007002, .force 17 34 (.force 29 21 (.force 27 39 (.force 28 30 (.fork 19 22 23))))),
    (0x4, .force 12 38 (.force 13 14 (.force 49 37 (.fork 17 1 34)))),
    (0x7bd0f7997d780ff0, .force 17 34 (.force 49 1 (.force 13 37 (.fork 12 14 38)))),
    (0x4000400000000, .force 5 10 (.force 27 39 (.force 12 38 (.force 13 14 (.force 26 24 (.force 1 9 (.fork 49 17 37)))))))]
    [17, 23, 43, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a400018_8000c004200080,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a400018_8000c084200000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a400018_8000c004210000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a400018_8000c004204000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a400018_8400c004200000,
     True.intro⟩

public theorem win_284400001_1000100050008 : Winning 28 0x284400001 0x1000100050008 :=
  nodePacked 42 1 false
    [(0x7bfe7bfc7b907bd6, .force 10 58 (.force 63 21 (.fork 15 5 47))),
    (0x400000000000420, .force 63 21 (.force 15 47 (.force 62 2 (.force 60 61 (.force 45 30 (.force 40 20 (.fork 41 37 43))))))),
    (0x8000, .force 58 10 (.force 21 63 (.force 23 20 (.force 19 27 (.force 28 25 (.force 30 29 (.force 62 2 (.force 50 54 (.fork 14 38 46))))))))),
    (0x200000, .force 2 62 (.force 10 58 (.force 15 5 (.force 14 6 (.force 12 13 (.force 63 47 (.force 46 29 (.fork 38 34 50)))))))),
    (0x800000000000, .force 2 62 (.force 10 58 (.force 15 5 (.force 14 6 (.force 12 13 (.force 63 21 (.force 46 29 (.fork 38 34 50))))))))]
    [17, 19, 63] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14000681000_1000100011100001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14000681000_1000100010110001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14000681000_1008100010100001,
     True.intro⟩

public theorem win_284400001_1000100060008 : Winning 28 0x284400001 0x1000100060008 :=
  nodePacked 19 1 false
    [(0xfffefffc6031fff6, .force 25 28 (.fork 27 23 24)),
    (0x8800000, .force 21 16 (.force 28 25 (.force 29 30 (.force 63 42 (.force 46 12 (.force 47 15 (.force 45 44 (.force 41 37 (.fork 61 1 13))))))))),
    (0x13000000, .force 21 16 (.fork 23 20 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_284400001_1000100140008 : Winning 28 0x284400001 0x1000100140008 :=
  nodePacked 10 1 false
    [(0x7bdefbfc7b8afbf6, .force 42 58 (.fork 21 16 63)),
    (0x20000000010000, .force 15 5 (.force 42 58 (.fork 63 21 47))),
    (0x200000, .force 15 5 (.force 63 47 (.force 42 58 (.force 2 62 (.force 14 6 (.force 12 13 (.force 46 29 (.fork 38 34 50)))))))),
    (0x40000000000, .force 5 15 (.force 21 16 (.force 37 53 (.force 41 45 (.force 1 61 (.force 11 56 (.fork 9 8 13))))))),
    (0x400000000000000, .force 15 5 (.force 63 47 (.force 42 21 (.force 2 62 (.force 14 6 (.force 12 13 (.force 46 29 (.fork 38 34 50)))))))),
    (0x8000000000000000, .force 5 15 (.force 21 16 (.force 37 53 (.force 58 42 (.force 41 45 (.force 1 61 (.force 11 56 (.fork 9 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_284400001_1000100240008 : Winning 28 0x284400001 0x1000100240008 :=
  nodePacked 25 1 false
    [(0xfffefffc6013fff6, .force 19 28 (.fork 27 23 24))]
    [19, 23, 24, 27, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_286400001_10001002c0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_286400001_1000100a40008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_286400001_1000101240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_286400001_1000108240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_286400001_1000110240008,
     True.intro⟩

public theorem win_284400001_1000100840008 : Winning 28 0x284400001 0x1000100840008 :=
  nodePacked 63 1 false
    [(0x7ffefbfc7b1afff6, .fork 21 16 42),
    (0x10000, .force 42 21 (.force 15 47 (.fork 10 5 58))),
    (0x200000, .force 15 47 (.force 10 5 (.force 42 58 (.force 2 62 (.force 14 6 (.force 12 13 (.force 46 29 (.fork 38 34 50))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_100040220a000_c000004020021,
     True.intro⟩

public theorem win_200020100a_8004002020001 : Winning 28 0x200020100a 0x8004002020001 :=
  nodePacked 34 2 false
    [(0xffd7ff9bfdddcd94, .force 5 53 (.fork 9 6 13)),
    (0x20000000002220, .force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0x40, .force 41 61 (.force 5 53 (.force 13 9 (.force 15 14 (.force 33 45 (.fork 48 18 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200020100a_8004002400040 : Winning 28 0x200020100a 0x8004002400040 :=
  nodePacked 54 0 false
    [(0x5, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.force 48 18 (.fork 15 14 26)))))),
    (0xbd97f99fed970990, .force 5 53 (.force 0 2 (.force 13 9 (.fork 15 10 14)))),
    (0x4220040000004620, .force 41 61 (.force 33 45 (.force 48 18 (.force 26 15 (.force 16 31 (.fork 0 2 32)))))),
    (0x2000000a000, .force 53 5 (.force 52 55 (.force 0 2 (.force 4 8 (.force 36 20 (.force 48 24 (.fork 63 42 58)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000501801_1000004048088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000501801_1000204008088,
     True.intro⟩

public theorem win_200020100a_8004002480000 : Winning 28 0x200020100a 0x8004002480000 :=
  nodePacked 28 0 false
    [(0xff97ff9fed97cd95, .force 5 53 (.fork 9 6 13)),
    (0x20000000000220, .force 0 2 (.force 41 61 (.force 60 44 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000002000, .force 6 9 (.force 5 53 (.force 4 7 (.fork 0 2 8))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2000281018_1000020012400200,
     True.intro⟩

public theorem win_200020100a_8004012400000 : Winning 28 0x200020100a 0x8004012400000 :=
  nodePacked 19 0 false
    [(0xff97ff9fed97cd95, .force 5 53 (.fork 9 6 13)),
    (0x20000000000220, .force 41 61 (.force 33 45 (.force 18 48 (.fork 17 16 49)))),
    (0x40000000002000, .force 6 9 (.force 5 53 (.force 4 7 (.fork 0 2 8))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028100a_8004012400040,
     True.intro⟩

public theorem win_200020100a_8004402000001 : Winning 28 0x200020100a 0x8004402000001 :=
  nodePacked 17 2 false
    [(0xdff59999fdddeff4, .force 41 61 (.fork 33 45 49)),
    (0x2002220200000000, .force 5 53 (.fork 9 6 13))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200022100a_8044402000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200022100a_8404402000001,
     True.intro⟩

public theorem win_200020100a_8044002000100 : Winning 28 0x200020100a 0x8044002000100 :=
  nodePacked 59 0 false
    [(0xf7d7bb9bfddfcc95, .force 5 53 (.fork 9 6 13)),
    (0x20000000002260, .force 41 61 (.force 45 33 (.force 22 60 (.force 7 52 (.force 11 15 (.force 23 20 (.fork 43 27 63)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2008401041_d008004008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2008401041_b008004008000,
     True.intro⟩

public theorem win_200020100a_8044402000000 : Winning 28 0x200020100a 0x8044402000000 :=
  nodePacked 46 0 false
    [(0x4024000000442264, .force 41 61 (.force 45 33 (.force 47 44 (.force 63 29 (.force 15 31 (.force 11 7 (.fork 26 48 56))))))),
    (0xb7d3bb9bfd9bcc90, .force 0 2 (.force 5 53 (.fork 9 6 13)))]
    [0, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000243008_1000020044408000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000243008_1000020044400800,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000243008_1100020044400000,
     True.intro⟩

public theorem win_200020100a_8404402000000 : Winning 28 0x200020100a 0x8404402000000 :=
  nodePacked 42 0 false
    [(0x8000000000000004, .force 5 53 (.fork 9 6 13)),
    (0x7ff7bb9bfddfeff0, .fork 0 2 63)]
    [0] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004201088_800400b008000,
     True.intro⟩

public theorem win_200020100a_8444002000000 : Winning 28 0x200020100a 0x8444002000000 :=
  nodePacked 34 0 false
    [(0xf7d7bb9bfddfcc95, .force 5 53 (.fork 9 6 13)),
    (0x20000000002260, .force 2 0 (.force 41 61 (.force 18 50 (.fork 33 45 48))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2008201088_8004007004000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2008201088_c004007000000,
     True.intro⟩

public theorem win_200020100a_48004002000040 : Winning 28 0x200020100a 0x48004002000040 :=
  nodePacked 22 0 false
    [(0xcdb7fd9ffd9fefb5, .fork 41 60 61),
    (0x2000020000000000, .force 23 20 (.force 63 43 (.fork 0 2 42)))]
    [57, 60] (by decide +kernel)
    ⟨moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2206008009_d004000007000),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000501009_1020004008880,
     True.intro⟩

public theorem win_200020100a_248004002000000 : Winning 28 0x200020100a 0x248004002000000 :=
  nodePacked 60 0 false
    [(0xcdb7fd9ffd9fefb5, .fork 41 22 61),
    (0x400000, .force 6 9 (.force 41 61 (.force 0 2 (.force 4 8 (.fork 5 7 53))))),
    (0x2000000000000000, .force 6 9 (.force 41 22 (.force 0 2 (.force 4 8 (.fork 5 7 53)))))]
    [6, 41] (by decide +kernel)
    ⟨moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2206008009_d004000007000),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_20044010a1_1110020000008808),
     True.intro⟩

public theorem win_200020100a_808004002000100 : Winning 28 0x200020100a 0x808004002000100 :=
  nodePacked 42 0 false
    [(0x7757fb9ffddfcc95, .force 5 53 (.fork 9 6 13)),
    (0xa0000000002260, .force 63 0 (.force 43 23 (.fork 41 40 61)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004201088_d004002004000,
     True.intro⟩

public theorem win_200020100a_808044002000000 : Winning 28 0x200020100a 0x808044002000000 :=
  nodePacked 8 0 false
    [(0x15, .force 5 53 (.fork 9 6 13)),
    (0x7777bb9bfddfeee0, .fork 0 2 4)]
    [34, 46, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200020101c_5000070000400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200020101c_50000e0000400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200020101c_7000060000400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200020101c_d000060000400000,
     True.intro⟩

public theorem win_200020100a_888004002000000 : Winning 28 0x200020100a 0x888004002000000 :=
  nodePacked 63 0 false
    [(0x7707fb9ffddfcc95, .force 5 53 (.fork 9 6 13)),
    (0x70000000002360, .force 42 0 (.force 41 61 (.fork 43 23 40)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400209_1001000044048000,
     True.intro⟩

public theorem win_200020100a_1048004002000000 : Winning 28 0x200020100a 0x1048004002000000 :=
  nodePacked 57 0 false
    [(0xcd95fd9ffd9fef95, .force 53 5 (.fork 61 41 49)),
    (0x20000000400020, .force 6 9 (.force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61))))))),
    (0x2002020000000000, .force 5 53 (.fork 9 6 13))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000401821_1110020004000008,
     True.intro⟩

public theorem win_200020100a_1208004002000000 : Winning 28 0x200020100a 0x1208004002000000 :=
  nodePacked 54 0 false
    [(0xed97ff9ffddfcd95, .force 9 6 (.fork 5 13 53)),
    (0x20000000002060, .force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x200, .force 41 61 (.force 53 5 (.force 0 2 (.force 33 45 (.force 48 18 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200020100a_8088004002000000 : Winning 28 0x200020100a 0x8088004002000000 :=
  nodePacked 59 0 false
    [(0x7717ff9ffd9fcd95, .force 9 6 (.fork 5 13 53)),
    (0x20000000000260, .force 41 61 (.force 33 45 (.force 0 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x40000000402000, .force 0 2 (.force 4 8 (.force 6 9 (.fork 5 7 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200020100a_8808004002000000 : Winning 28 0x200020100a 0x8808004002000000 :=
  nodePacked 55 0 false
    [(0x7356fb9ffddfcc95, .force 5 53 (.fork 9 6 13)),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0x401000000002240, .force 53 5 (.force 41 61 (.force 52 54 (.fork 22 7 60))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000501401_421040004008000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000501401_8401040004008000,
     True.intro⟩

public theorem win_2000208003_111000000400080 : Winning 28 0x2000208003 0x111000000400080 :=
  nodePacked 60 2 false
    [(0xeeceffdfff9f7b5c, .fork 5 10 53),
    (0x20000000000420, .force 41 61 (.fork 45 30 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_1000000004442000 : Winning 28 0x2000208003 0x1000000004442000 :=
  nodePacked 30 2 false
    [(0xefdffddfbb9b5bd4, .fork 5 10 53),
    (0x20000000000028, .force 41 61 (.force 63 42 (.force 31 47 (.force 29 28 (.force 33 45 (.fork 17 25 49)))))),
    (0x400, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))),
    (0x20000000000, .force 3 2 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_1000000044402000 : Winning 28 0x2000208003 0x1000000044402000 :=
  nodePacked 18 2 false
    [(0xefdffddfbb9b5bd4, .fork 5 10 53),
    (0x8, .force 41 61 (.fork 5 10 53)),
    (0x20020000000420, .force 3 2 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_1011000000400080 : Winning 28 0x2000208003 0x1011000000400080 :=
  nodePacked 56 2 false
    [(0xeecefddfff9f7b54, .fork 5 10 53),
    (0x20000000000428, .force 41 61 (.force 26 11 (.force 31 16 (.fork 63 42 47)))),
    (0x20000000000, .force 3 2 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000228001_28000000090008 : Winning 28 0x2000228001 0x28000000090008 :=
  nodePacked 35 1 false
    [(0x7356f3d7fb547bd6, .force 42 63 (.force 10 5 (.fork 26 48 58))),
    (0x8000040000000020, .force 25 29 (.force 13 49 (.force 12 14 (.force 4 8 (.force 48 26 (.force 36 24 (.fork 38 39 55))))))),
    (0xc81080004800400, .force 25 29 (.force 49 13 (.force 33 1 (.force 32 34 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000228001_28000800010008 : Winning 28 0x2000228001 0x28000800010008 :=
  nodePacked 19 1 false
    [(0x7bd0fbd5fbd07bd6, .force 10 5 (.force 26 48 (.fork 42 58 63))),
    (0x407000204040420, .force 63 42 (.force 25 29 (.force 31 47 (.force 23 27 (.fork 22 20 28))))),
    (0x8000040000000000, .force 5 10 (.force 25 29 (.force 22 28 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000228001_8088000080000400 : Winning 28 0x2000228001 0x8088000080000400 :=
  nodePacked 59 1 false
    [(0x73767bde59dc7afe, .force 48 26 (.force 32 16 (.force 42 47 (.fork 25 8 29)))),
    (0x401840104010100, .force 53 5 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x22000000, .force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 41 61 (.force 7 11 (.fork 22 52 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000228001_8808000080000400 : Winning 28 0x2000228001 0x8808000080000400 :=
  nodePacked 55 1 false
    [(0x7775ff9f0ddd00ee, .force 4 38 (.force 12 8 (.force 25 29 (.fork 13 14 49)))),
    (0x4000000010, .force 53 5 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x2000072007b00, .force 53 5 (.force 52 54 (.force 7 22 (.force 38 4 (.fork 39 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_4210081 : Winning 28 0x2000401018 0x4210081 :=
  nodePacked 31 1 false
    [(0x7db6f90650146d26, .force 6 9 (.force 38 54 (.force 39 36 (.force 51 25 (.force 19 35 (.fork 27 15 23)))))),
    (0x248009001028240, .force 60 41 (.force 28 44 (.force 29 30 (.force 63 46 (.force 23 43 (.fork 19 25 27)))))),
    (0x82a080000, .force 6 9 (.force 38 54 (.force 36 39 (.force 20 52 (.force 41 60 (.force 33 45 (.fork 48 18 24))))))),
    (0x4000800000, .force 9 6 (.force 41 60 (.force 45 33 (.force 25 57 (.force 28 19 (.force 29 30 (.fork 13 49 61))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 36 39 (.force 52 20 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 48 24 56))))))))]
    [32, 42, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_80000b0000000028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_90000a0000000028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_80000e0000000028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_80000a0000400028,
     True.intro⟩

public theorem win_2000401018_4210480 : Winning 28 0x2000401018 0x4210480 :=
  nodePacked 31 0 false
    [(0xd0009001100341, .force 60 41 (.force 28 44 (.force 29 30 (.force 63 46 (.force 23 43 (.fork 19 25 27)))))),
    (0x21000b0000800802, .force 8 0 (.force 6 9 (.force 38 54 (.force 39 36 (.force 25 51 (.force 13 49 (.force 15 14 (.force 47 63 (.fork 42 32 59))))))))),
    (0xca2ff00f7a0ee024, .force 0 8 (.force 60 41 (.force 20 40 (.force 36 52 (.force 38 39 (.fork 6 9 54)))))),
    (0x1000004000000000, .force 0 8 (.force 2 1 (.force 42 62 (.force 47 32 (.force 63 15 (.force 23 43 (.force 29 46 (.force 19 27 (.fork 28 25 30)))))))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_b000080000000028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_e000080000000028,
     True.intro⟩

public theorem win_2000401018_4218080 : Winning 28 0x2000401018 0x4218080 :=
  nodePacked 31 0 false
    [(0x202000000002765, .force 60 41 (.force 28 44 (.force 29 30 (.force 63 46 (.force 23 43 (.fork 19 25 27)))))),
    (0x2004002, .force 6 9 (.force 38 54 (.force 36 39 (.force 20 52 (.force 0 8 (.fork 60 40 41)))))),
    (0xedfdfddf799e0800, .force 0 8 (.force 1 2 (.force 9 6 (.force 13 5 (.force 25 49 (.fork 41 57 60)))))),
    (0x1000020000000000, .force 0 8 (.force 1 2 (.force 9 6 (.force 13 5 (.force 25 49 (.force 51 38 (.fork 19 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_84200081 : Winning 28 0x2000401018 0x84200081 :=
  nodePacked 16 1 false
    [(0x7f2efb0f6a0eed26, .force 6 9 (.force 38 54 (.force 36 39 (.force 24 48 (.fork 20 28 52))))),
    (0x10000240, .force 41 60 (.force 33 45 (.force 48 18 (.force 36 24 (.force 38 39 (.force 35 44 (.fork 51 19 25))))))),
    (0x91009001900000, .force 60 41 (.force 6 9 (.force 28 44 (.force 38 54 (.fork 25 19 51))))),
    (0x40004000000000, .force 41 60 (.force 33 45 (.force 18 48 (.force 19 17 (.force 25 28 (.fork 9 6 57))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_40084200081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_8000000084200081,
     True.intro⟩

public theorem win_2000401018_84200480 : Winning 28 0x2000401018 0x84200480 :=
  nodePacked 16 0 false
    [(0x1000100008101, .force 9 6 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35))))),
    (0xebfed9dc3b9a6a66, .force 41 60 (.force 33 45 (.force 48 18 (.fork 0 8 32)))),
    (0x1000220240040000, .force 0 8 (.force 32 48 (.force 42 47 (.fork 2 1 62))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_40084200480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_400000084200480,
     True.intro⟩

public theorem win_2000401018_84208080 : Winning 28 0x2000401018 0x84208080 :=
  nodePacked 16 0 false
    [(0x6001060100000107, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 36 39 52)))))),
    (0x1ffe79de7b9e6e60, .force 0 8 (.force 2 1 (.force 32 48 (.fork 42 47 62))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_800084208080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_8000000084208080,
     True.intro⟩

public theorem win_2000401018_40004200081 : Winning 28 0x2000401018 0x40004200081 :=
  nodePacked 63 1 false
    [(0x7bb773077916e926, .force 6 9 (.force 38 54 (.force 39 36 (.force 43 23 (.force 35 47 (.fork 51 19 25)))))),
    (0x4800d800880240, .force 46 29 (.force 60 41 (.force 44 28 (.force 45 47 (.force 30 15 (.fork 62 14 61)))))),
    (0x880002000000, .force 6 9 (.force 38 54 (.force 36 39 (.force 20 52 (.force 41 60 (.force 33 45 (.fork 48 18 24)))))))]
    [10, 16, 31, 58] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2002408041_8088004000001020,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2002408041_8008404000001020,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2002408041_8008004020001020,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2002408041_8808004000001020,
     True.intro⟩

public theorem win_2000401018_40004200480 : Winning 28 0x2000401018 0x40004200480 :=
  nodePacked 58 0 false
    [(0x69b7e99f6996e026, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x200000000000b40, .force 41 60 (.force 33 45 (.force 48 18 (.force 36 24 (.force 38 39 (.force 35 44 (.fork 51 19 25))))))),
    (0x100012080000, .force 41 60 (.force 33 45 (.force 6 9 (.force 38 54 (.force 36 39 (.fork 48 18 24)))))),
    (0x8048004000000000, .force 0 8 (.force 1 2 (.force 41 60 (.force 33 45 (.force 49 17 (.force 25 13 (.fork 9 6 57))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 36 39 (.force 20 52 (.force 25 51 (.force 28 19 (.fork 24 16 48))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 36 39 (.force 48 24 (.force 33 18 (.force 41 45 (.force 35 44 (.fork 51 19 25))))))))]
    [0, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000804301000_1008000001480008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000804301000_1048000001080008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000804301000_1208000001080008,
     True.intro⟩

public theorem win_2000401018_40004210080 : Winning 28 0x2000401018 0x40004210080 :=
  nodePacked 31 0 false
    [(0x2000002006002, .force 6 9 (.force 38 54 (.force 36 39 (.force 52 20 (.force 41 60 (.force 33 45 (.fork 48 18 24))))))),
    (0xa00000000000364, .force 60 41 (.force 28 44 (.force 30 29 (.force 15 45 (.force 13 14 (.fork 25 19 49)))))),
    (0xe1fdf9df799e8800, .force 0 8 (.force 1 2 (.force 41 60 (.force 9 6 (.force 13 5 (.fork 25 49 57)))))),
    (0x1000020000000000, .force 0 8 (.force 1 2 (.force 9 6 (.force 13 5 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))))]
    [0, 10, 58] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_90000a0000000028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_b000080000000028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_d000080000000028,
     True.intro⟩

public theorem win_2000401018_40084200080 : Winning 28 0x2000401018 0x40084200080 :=
  nodePacked 16 0 false
    [(0x7b2efb0f6a0ee926, .force 6 9 (.force 38 54 (.force 36 39 (.force 24 48 (.fork 20 28 52))))),
    (0x80d100d011900240, .force 0 8 (.force 1 2 (.force 41 60 (.force 33 45 (.force 17 49 (.force 19 18 (.fork 51 34 35)))))))]
    [0, 10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_40084200081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_40084200480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411018_400040084200080,
     True.intro⟩

public theorem win_2000401018_1000004210080 : Winning 28 0x2000401018 0x1000004210080 :=
  nodePacked 31 0 false
    [(0xeca6ed967996ed26, .force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))),
    (0x358104802080240, .force 0 8 (.force 2 1 (.force 42 62 (.force 47 32 (.force 63 15 (.force 43 23 (.fork 41 40 60))))))),
    (0x1000020100000000, .force 0 8 (.force 1 2 (.force 9 6 (.force 13 5 (.force 25 49 (.force 51 38 (.fork 19 28 35)))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808201_80000e0000000028,
     True.intro⟩

public theorem win_2000401018_1000084200080 : Winning 28 0x2000401018 0x1000084200080 :=
  nodePacked 16 0 false
    [(0x20000d0011100903, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0xcefee0df6a8ee664, .force 0 8 (.force 60 41 (.force 20 40 (.fork 28 24 44)))),
    (0x1100120000000000, .force 0 8 (.force 1 2 (.force 9 6 (.force 13 5 (.force 25 49 (.force 51 38 (.fork 19 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_8004000020041 : Winning 28 0x2000401018 0x8004000020041 :=
  nodePacked 34 1 false
    [(0xeee6ed83feadef26, .force 60 41 (.force 52 7 (.force 36 20 (.fork 48 24 56)))),
    (0x10001001000080, .force 41 60 (.force 33 45 (.force 32 35 (.force 42 47 (.force 2 62 (.fork 18 48 50)))))),
    (0x1000000000100000, .force 7 52 (.force 15 11 (.force 48 26 (.force 36 24 (.force 33 18 (.force 32 35 (.force 42 47 (.force 40 44 (.fork 41 43 45))))))))),
    (0x100120800000000, .force 52 7 (.force 36 20 (.force 48 24 (.force 26 15 (.fork 18 30 33))))),
    (0x1000000000000, .force 52 7 (.force 41 60 (.force 33 45 (.force 32 35 (.force 36 20 (.force 40 44 (.fork 42 43 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_8004400000041 : Winning 28 0x2000401018 0x8004400000041 :=
  nodePacked 17 1 false
    [(0xeee6a983feadef26, .force 60 41 (.force 52 7 (.force 36 20 (.fork 48 24 56)))),
    (0x10000000000080, .force 41 60 (.force 33 45 (.force 49 1 (.force 48 18 (.force 13 25 (.fork 15 14 26)))))),
    (0x1100121801100000, .force 7 52 (.force 15 11 (.force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26)))))),
    (0x1000000000000, .force 52 7 (.force 20 36 (.force 21 23 (.force 60 41 (.force 25 29 (.fork 28 19 44))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000411028_8000000084208080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000411028_800084208080,
     True.intro⟩

public theorem win_2000401018_800d000008000 : Winning 28 0x2000401018 0x800d000008000 :=
  nodePacked 27 0 false
    [(0xffe7ff0ff7bf6d07, .force 6 9 (.fork 7 5 52)),
    (0x100000000002e0, .force 0 8 (.force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_800d008000000 : Winning 28 0x2000401018 0x800d008000000 :=
  nodePacked 15 0 false
    [(0xffe7ff0ff7bf6767, .fork 7 11 52),
    (0x10000000000880, .force 60 41 (.force 30 45 (.fork 26 18 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_400000004200480 : Winning 28 0x2000401018 0x400000004200480 :=
  nodePacked 42 0 false
    [(0x4000000000000b07, .force 41 60 (.force 40 43 (.force 33 45 (.force 32 47 (.force 35 34 (.fork 44 36 38)))))),
    (0xbbfffbdf7b9ee060, .force 0 8 (.fork 2 1 62))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002408003_40024800002040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002408003_40124000002040,
     True.intro⟩

public theorem win_2000401018_400040004200080 : Winning 28 0x2000401018 0x400040004200080 :=
  nodePacked 10 0 false
    [(0x7bfffbdf7b9ee026, .force 9 6 (.fork 8 0 11)),
    (0x340, .force 41 60 (.force 33 45 (.force 48 18 (.force 36 24 (.force 38 39 (.force 35 44 (.fork 51 19 25))))))),
    (0x8000000000000800, .force 0 8 (.force 6 9 (.fork 2 1 14)))]
    [0, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000401418_400040004200081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000401418_400040004210080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000401418_400040084200080,
     True.intro⟩

public theorem win_2000401018_8000000004200081 : Winning 28 0x2000401018 0x8000000004200081 :=
  nodePacked 42 1 false
    [(0xdb7f8976986ed26, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0x4248004802080240, .force 32 47 (.force 60 41 (.force 44 28 (.force 36 40 (.force 52 20 (.fork 48 24 56)))))),
    (0x3000030010100000, .force 6 9 (.force 32 47 (.force 38 54 (.force 34 46 (.force 35 33 (.fork 51 19 25))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002408003_1000024800002008,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002408003_1000124000002008,
     True.intro⟩

public theorem win_2000402408_4210220 : Winning 28 0x2000402408 0x4210220 :=
  nodePacked 31 0 false
    [(0xcffddddd0990d9d7, .force 25 49 (.force 28 19 (.force 29 30 (.force 41 60 (.fork 45 33 61))))),
    (0x30022002720e0000, .force 7 52 (.force 15 11 (.force 14 12 (.force 2 6 (.force 42 62 (.fork 47 32 63)))))),
    (0x20000000000, .force 7 52 (.force 25 49 (.force 19 28 (.force 27 23 (.force 51 35 (.fork 15 11 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000402408_84200220 : Winning 28 0x2000402408 0x84200220 :=
  nodePacked 16 0 false
    [(0xeff0dddd0990d9d7, .force 25 49 (.force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60))))),
    (0x1005200200060000, .force 25 49 (.force 7 52 (.force 15 11 (.force 19 28 (.force 51 35 (.fork 12 14 38)))))),
    (0xa000072080000, .force 7 52 (.force 15 11 (.force 14 12 (.force 2 6 (.force 42 62 (.force 32 47 (.fork 0 1 48))))))),
    (0x20000000000, .force 25 49 (.force 19 28 (.force 51 35 (.force 38 12 (.force 39 36 (.force 15 27 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000405008_1044000008002 : Winning 28 0x2000405008 0x1044000008002 :=
  nodePacked 63 0 false
    [(0xffeb99f0fbf2ff5, .force 46 29 (.force 62 30 (.fork 60 41 61))),
    (0x70000000f0000000, .force 23 43 (.force 21 20 (.force 5 53 (.force 6 9 (.fork 7 4 52))))),
    (0x20000000000, .force 7 52 (.force 6 9 (.force 5 4 (.force 21 53 (.fork 23 20 43)))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2002c08001_8041000280008,
     True.intro⟩

public theorem win_2000405008_1044000008020 : Winning 28 0x2000405008 0x1044000008020 :=
  nodePacked 0 1 false
    [(0x2646, .force 4 8 (.force 52 7 (.force 20 36 (.fork 60 40 41)))),
    (0xfffebb9bffbf0990, .force 2 1 (.fork 6 9 10))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_1044400008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_1444000008020,
     True.intro⟩

end TicTacToe.Qubic
