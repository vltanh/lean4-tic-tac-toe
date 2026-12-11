module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000000008002000 : Winning 30 0x200003 0x2000000008002000 :=
  nodePacked 29 2 false
    [(0x5f77bb3fd5dd4eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x808044c000009110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008008000 : Winning 30 0x200003 0x2000000008008000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff0f7d07ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008040000 : Winning 30 0x200003 0x2000000008040000 :=
  nodePacked 12 2 false
    [(0x5777bbbfd5d9eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x800000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008080000 : Winning 30 0x200003 0x2000000008080000 :=
  nodePacked 12 2 false
    [(0x5777bbbf5555eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000070000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000d0000000,
     True.intro⟩

public theorem win_200003_2000000008100000 : Winning 30 0x200003 0x2000000008100000 :=
  nodePacked 51 2 false
    [(0x5777dbbbd5cdcfec, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8880244022003010, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 12 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008400000 : Winning 30 0x200003 0x2000000008400000 :=
  nodePacked 25 2 false
    [(0x4000040000000004, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x1f77bbbbd59deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080404000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 43 40 (.force 10 11 (.fork 5 13 15))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008800000 : Winning 30 0x200003 0x2000000008800000 :=
  nodePacked 12 2 false
    [(0x5f77bbbb5555eeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000070000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000e0000000,
     True.intro⟩

public theorem win_200003_200000000a000000 : Winning 30 0x200003 0x200000000a000000 :=
  nodePacked 26 2 false
    [(0x57de7bdf71de7adc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x821802080018120, .force 2 3 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))),
    (0x8000040000000400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000c000000 : Winning 30 0x200003 0x200000000c000000 :=
  nodePacked 25 2 false
    [(0x57779bbbd1ddcfec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x200420022000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 38 12 (.fork 55 4 59)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000020000008 : Winning 30 0x200003 0x2000000020000008 :=
  nodePacked 15 2 false
    [(0x5bde5bde5bde5bd4, .force 5 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x401000184010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 37 49 53))))))),
    (0x8000040000000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x20800000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))]
    [5, 10, 13, 37, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000020000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000020000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000020002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000002020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000200020000008,
     True.intro⟩

public theorem win_200003_2000000020000040 : Winning 30 0x200003 0x2000000020000040 :=
  nodePacked 48 2 false
    [(0x5bdedbde0bde5f9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x84200420d4008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000001000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000001000000,
     True.intro⟩

public theorem win_200003_2000000020000080 : Winning 30 0x200003 0x2000000020000080 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdff4dff0dfd0df70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 33 18 (.fork 37 5 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000010000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000010000000,
     True.intro⟩

public theorem win_200003_2000000020000100 : Winning 30 0x200003 0x2000000020000100 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xdff4dff0dfd0def0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000100000000,
     True.intro⟩

public theorem win_200003_2000000020000200 : Winning 30 0x200003 0x2000000020000200 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xdff4dff0dfd0ddf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0001000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0001000000000,
     True.intro⟩

public theorem win_200003_2000000020000800 : Winning 30 0x200003 0x2000000020000800 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdff4dff0dfd0d7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0100000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0100000000000,
     True.intro⟩

public theorem win_200003_2000000020008000 : Winning 30 0x200003 0x2000000020008000 :=
  nodePacked 13 2 false
    [(0x4, .force 5 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47))))))))))),
    (0x880404000005558, .force 5 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x5777bbbbdddd0880, .force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))))),
    (0x8000402020000, .force 5 9 (.force 37 53 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x40000000000, .force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0x8000000000000000, .force 5 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_4000000414,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_4000000484,
     True.intro⟩

public theorem win_200003_2000000020040000 : Winning 30 0x200003 0x2000000020040000 :=
  nodePacked 48 2 false
    [(0x5bdedbde5bda5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x2000000020, .force 2 3 (.force 16 32 (.force 42 63 (.force 62 22 (.force 26 31 (.force 10 58 (.force 14 6 (.force 38 50 (.fork 46 30 34))))))))),
    (0x400040000000400, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x180018000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))),
    (0x4000000, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x8020000000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000000200,
     True.intro⟩

public theorem win_200003_2000000020080000 : Winning 30 0x200003 0x2000000020080000 :=
  nodePacked 48 2 false
    [(0x22e000e0006000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0xddd0dff0dfd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000002000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000002000,
     True.intro⟩

public theorem win_200003_2000000020100000 : Winning 30 0x200003 0x2000000020100000 :=
  nodePacked 17 2 false
    [(0x40004, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53)))))))),
    (0x8, .force 51 34 (.force 63 42 (.force 49 33 (.force 48 50 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0xddd4dff1dfc0dff0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x223000200010000, .force 51 34 (.force 63 42 (.force 59 55 (.force 3 2 (.force 35 19 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))),
    (0x8000800080000, .force 3 2 (.force 63 42 (.force 33 49 (.force 48 18 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 18 48 (.force 19 16 (.force 27 31 (.force 51 35 (.force 55 59 (.fork 39 7 15))))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10444,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_14404,
     True.intro⟩

public theorem win_200003_2000000020400000 : Winning 30 0x200003 0x2000000020400000 :=
  nodePacked 37 2 false
    [(0xfde1bde1b9a4bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x4000040000001000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x9001c001c4050000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000000700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000000d00,
     True.intro⟩

public theorem win_200003_2000000020800000 : Winning 30 0x200003 0x2000000020800000 :=
  nodePacked 17 2 false
    [(0x40004, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53)))))))),
    (0x200000000000008, .force 63 42 (.force 49 33 (.force 51 34 (.force 48 50 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0xddd4dff1df50dff0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x23000200010000, .force 3 2 (.force 51 34 (.force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 12 9 25)))))))))),
    (0x8000800080000, .force 3 2 (.force 63 42 (.force 33 49 (.force 48 18 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 63 42 (.force 18 48 (.force 19 16 (.force 51 35 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.force 60 41 (.fork 54 6 57))))))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_100000444,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_100004404,
     True.intro⟩

public theorem win_200003_2000000021000000 : Winning 30 0x200003 0x2000000021000000 :=
  nodePacked 48 2 false
    [(0x5bdedbde5ade5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 18 33 (.fork 22 20 30))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000200000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000200000000,
     True.intro⟩

public theorem win_200003_2000000024000000 : Winning 30 0x200003 0x2000000024000000 :=
  nodePacked 48 2 false
    [(0x8404c000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0xdff4dff09b90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 35 32 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))))))))),
    (0x8000600020000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))),
    (0x100000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 18 (.force 49 17 (.force 37 45 (.force 13 25 (.fork 5 9 53)))))))))),
    (0x2000000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 19 17 (.force 35 51 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54)))))))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0020000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0020000000000,
     True.intro⟩

public theorem win_200003_2000000028000000 : Winning 30 0x200003 0x2000000028000000 :=
  nodePacked 5 2 false
    [(0x5ddc5bdf53de5bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x400, .force 2 3 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))))),
    (0x200000008000, .force 13 9 (.force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0x8223842084010000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_100000000700,
     True.intro⟩

public theorem win_200003_2000000080000004 : Winning 30 0x200003 0x2000000080000004 :=
  nodePacked 5 3 false
    [(0x59dc7bde7bde3b98, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x200000000000040, .force 53 37 (.force 9 13 (.force 63 42 (.force 48 58 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 17 25 (.force 49 33 (.fork 51 34 50))))))))))),
    (0xc400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 34 51 (.force 42 63 (.force 47 32 (.force 38 46 (.force 55 4 (.force 39 36 (.force 23 7 (.force 20 22 (.force 43 35 (.fork 40 41 60)))))))))))))),
    (0x8400840000010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x23002104000000, .force 9 13 (.force 63 42 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.force 3 6 (.force 23 43 (.force 22 20 (.fork 41 57 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000008 : Winning 30 0x200003 0x2000000080000008 :=
  nodePacked 5 2 false
    [(0x59dc7bde7bde7bd4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8400840000010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x223002104000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000040 : Winning 30 0x200003 0x2000000080000040 :=
  nodePacked 51 2 false
    [(0x3000b000d440c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff07fd0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000080 : Winning 30 0x200003 0x2000000080000080 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 42 63 (.force 32 16 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4fff07fd0ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 18 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000100 : Winning 30 0x200003 0x2000000080000100 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff07fd0fef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000200 : Winning 30 0x200003 0x2000000080000200 :=
  nodePacked 51 2 false
    [(0x5777fbbb5dddecec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000800 : Winning 30 0x200003 0x2000000080000800 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4fff07fd0f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080001000 : Winning 30 0x200003 0x2000000080001000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4fff07fd0eff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080002000 : Winning 30 0x200003 0x2000000080002000 :=
  nodePacked 29 2 false
    [(0x5f77bbbf5dddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080040000 : Winning 30 0x200003 0x2000000080040000 :=
  nodePacked 12 2 false
    [(0x5f77bbbf5dd9eeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080080000 : Winning 30 0x200003 0x2000000080080000 :=
  nodePacked 12 2 false
    [(0x5777bbbf5555eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51)))))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000b0000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000d0000000,
     True.intro⟩

public theorem win_200003_2000000080100000 : Winning 30 0x200003 0x2000000080100000 :=
  nodePacked 51 2 false
    [(0x5767fbab5dcdeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x8890045022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080400000 : Winning 30 0x200003 0x2000000080400000 :=
  nodePacked 17 2 false
    [(0x227000b000d000c, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xddd0fff07f90fff0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080800000 : Winning 30 0x200003 0x2000000080800000 :=
  nodePacked 12 2 false
    [(0x5f77bbbb5555eeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 28 19 44))))))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000b0000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000e0000000,
     True.intro⟩

public theorem win_200003_2000000081000000 : Winning 30 0x200003 0x2000000081000000 :=
  nodePacked 51 2 false
    [(0x5777fbbb5cddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000082000000 : Winning 30 0x200003 0x2000000082000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4fff07dd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 18 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000084000000 : Winning 30 0x200003 0x2000000084000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdff4fff07bd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000088000000 : Winning 30 0x200003 0x2000000088000000 :=
  nodePacked 12 2 false
    [(0x5777bbbb7055eeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))),
    (0x8888444407020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000d0000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_800000e0000000,
     True.intro⟩

public theorem win_200003_20000000a0000000 : Winning 30 0x200003 0x20000000a0000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0xdfffdfff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 28, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000080800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000080880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000088800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008080800000,
     True.intro⟩

public theorem win_200003_2000000100000100 : Winning 30 0x200003 0x2000000100000100 :=
  nodePacked 15 2 false
    [(0x18dc, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x200020002620, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xdfffdffedfdf4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000100000200 : Winning 30 0x200003 0x2000000100000200 :=
  nodePacked 51 2 false
    [(0x223000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xddd4fff0ffd0fdf0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000100000800 : Winning 30 0x200003 0x2000000100000800 :=
  nodePacked 51 2 false
    [(0xf77bbbafddde6ec, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd080444002001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000100001000 : Winning 30 0x200003 0x2000000100001000 :=
  nodePacked 37 2 false
    [(0x59dc7bde7bde6bdc, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x222000000000420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 31 47 (.fork 26 16 48)))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 41 45 (.force 23 43 (.fork 22 20 60)))))))),
    (0x8401840084010000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000100002000 : Winning 30 0x200003 0x2000000100002000 :=
  nodePacked 12 2 false
    [(0x57779bbeddddceec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80004000000110, .force 3 2 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x8808440002020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000100800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008100000080,
     True.intro⟩

public theorem win_200003_2000000100008000 : Winning 30 0x200003 0x2000000100008000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xddd0fff0ffd07ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000101000000 : Winning 30 0x200003 0x2000000101000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 63 42 (.force 47 31 (.force 3 2 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdffffffefedf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000102000000 : Winning 30 0x200003 0x2000000102000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xdffffffefddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000104000000 : Winning 30 0x200003 0x2000000104000000 :=
  nodePacked 51 2 false
    [(0xf77bbbad9ddeeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000108000000 : Winning 30 0x200003 0x2000000108000000 :=
  nodePacked 15 2 false
    [(0x5ddc7bde73de7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x8223842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000120000000 : Winning 30 0x200003 0x2000000120000000 :=
  nodePacked 5 2 false
    [(0x5bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x200000008400, .force 13 9 (.force 37 53 (.force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0xdfffdffedfdf0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_800700,
     True.intro⟩

public theorem win_200003_2000000180000000 : Winning 30 0x200003 0x2000000180000000 :=
  nodePacked 51 2 false
    [(0x223000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xddd4fff07fd0fff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000200002000 : Winning 30 0x200003 0x2000000200002000 :=
  nodePacked 37 2 false
    [(0x5bdedbdc5bde0fdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x2000000000c020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 4 44)))))))))),
    (0x8401040184011000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_780,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e80,
     True.intro⟩

public theorem win_200003_2000000200008000 : Winning 30 0x200003 0x2000000200008000 :=
  nodePacked 12 2 false
    [(0x5777bbb9fddd6eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80004000000110, .force 3 2 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x8808440402020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000202000000 : Winning 30 0x200003 0x2000000202000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffffffdfddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000208000000 : Winning 30 0x200003 0x2000000208000000 :=
  nodePacked 12 2 false
    [(0x5f77bbb9d5ddeeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000220000000 : Winning 30 0x200003 0x2000000220000000 :=
  nodePacked 37 2 false
    [(0x5bdedbdc5bde5fdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000008020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 4 44)))))))))),
    (0x8401040184010000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_780,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d80,
     True.intro⟩

public theorem win_200003_2000000280000000 : Winning 30 0x200003 0x2000000280000000 :=
  nodePacked 12 2 false
    [(0x5f77bbbd5dddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000800002000 : Winning 30 0x200003 0x2000000800002000 :=
  nodePacked 48 2 false
    [(0x5bdedbd65bde0bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x42000200000d420, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32))))))),
    (0x180010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.fork 41 45 60))))))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 45 (.force 29 25 (.fork 53 5 58))))))))))),
    (0x40000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.fork 18 30 33))))))))),
    (0x8000000000000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000004000,
     True.intro⟩

public theorem win_200003_2000000800008000 : Winning 30 0x200003 0x2000000800008000 :=
  nodePacked 38 2 false
    [(0x5777bbb3fddd6eec, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000001110, .force 2 3 (.force 42 63 (.force 62 22 (.force 46 34 (.force 14 30 (.force 26 50 (.fork 10 6 58))))))),
    (0x8808440402020000, .force 3 2 (.force 4 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000802000000 : Winning 30 0x200003 0x2000000802000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 39 55 (.fork 27 19 51))))))),
    (0xdffffff7fddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
