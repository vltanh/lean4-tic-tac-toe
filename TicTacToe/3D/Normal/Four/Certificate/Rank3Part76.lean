module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200028_48000000000400 : Winning 30 0x200028 0x48000000000400 :=
  nodePacked 0 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xdb7f0bfff8fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d4000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000000400,
     True.intro⟩

public theorem win_200028_48000000001000 : Winning 30 0x200028 0x48000000001000 :=
  nodePacked 0 1 false
    [(0x60000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xdb7f1bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_48000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_48004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000001000,
     True.intro⟩

public theorem win_200028_48000000008000 : Winning 30 0x200028 0x48000000008000 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 37 53 (.force 22 20 (.force 60 41 (.force 61 62 (.force 52 7 (.force 48 56 (.force 18 33 (.force 26 30 (.force 16 31 (.force 17 19 (.force 29 25 (.force 13 45 (.force 9 1 (.fork 12 6 46))))))))))))))),
    (0xdb7f07ff70f7fd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x6000000000400004, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 44 46 (.fork 35 38 39)))))))),
    (0x90000900000, .force 37 53 (.force 0 42 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))),
    (0x20000000000, .force 0 42 (.force 1 2 (.force 9 13 (.force 53 37 (.force 43 23 (.force 12 6 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))),
    (0x40000000000, .force 23 43 (.force 53 37 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.force 16 31 (.force 17 19 (.force 29 25 (.force 12 46 (.force 6 9 (.force 4 7 (.fork 0 8 32)))))))))))))]
    [27, 39, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8000008401,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8000008021,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8008008001,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8008000008001,
     True.intro⟩

public theorem win_200028_80000004001000 : Winning 30 0x200028 0x80000004001000 :=
  nodePacked 0 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))),
    (0xf7fe1ffeb0fefd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0001c0010d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_80004004000000 : Winning 30 0x200028 0x80004004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xf7bf1bffb0fbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_80004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_84004004000000,
     True.intro⟩

public theorem win_200028_80040000000001 : Winning 30 0x200028 0x80040000000001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xdd0dd9ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x30002200000000, .force 1 61 (.force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x200000000000, .force 61 1 (.force 53 37 (.force 57 49 (.force 25 9 (.force 17 29 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))))),
    (0x40000000000000, .force 1 61 (.force 13 9 (.force 22 60 (.force 37 53 (.force 52 7 (.force 49 25 (.fork 33 17 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_88000000000400 : Winning 30 0x200028 0x88000000000400 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 37 53 (.force 22 20 (.force 60 41 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))))),
    (0xf77f0ffff0ffbd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x7000030000000004, .force 37 53 (.force 42 0 (.force 47 32 (.force 15 31 (.force 7 11 (.force 23 43 (.fork 22 20 52))))))),
    (0x80000900000, .force 37 53 (.force 0 42 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))),
    (0x400000, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 15 31 (.force 41 40 (.force 33 45 (.fork 48 18 26)))))))),
    (0x40000000000, .force 23 43 (.force 37 53 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_88000000001000 : Winning 30 0x200028 0x88000000001000 :=
  nodePacked 15 0 false
    [(0x400840180010401, .force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))),
    (0x73567b9e79de6bd6, .force 0 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x21002004000000, .force 0 10 (.force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [25, 38, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_88000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_88004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_888000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8088000000001000,
     True.intro⟩

public theorem win_200028_88000000008000 : Winning 30 0x200028 0x88000000008000 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 53 37 (.force 22 20 (.force 60 41 (.force 62 61 (.force 42 2 (.force 58 48 (.force 26 10 (.force 30 18 (.force 14 46 (.fork 50 38 54))))))))))),
    (0xf77f07ff70f7fd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x4000040000000004, .force 23 43 (.force 37 53 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))),
    (0x10000b0000900000, .force 53 37 (.force 0 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x2000000000400000, .force 37 53 (.force 43 23 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 44 46 (.fork 35 38 39))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8481,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_80a1,
     True.intro⟩

public theorem win_200028_100000004001000 : Winning 30 0x200028 0x100000004001000 :=
  nodePacked 41 0 false
    [(0xdeddddddd9ddcdd5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 22 60 (.force 7 52 (.force 23 20 (.force 4 6 (.fork 55 38 39)))))))),
    (0x22202222022200, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_100004004000000 : Winning 30 0x200028 0x100004004000000 :=
  nodePacked 41 0 false
    [(0xd0000d0000500005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 22 60 (.force 7 52 (.force 15 11 (.force 0 10 (.force 32 16 (.fork 42 47 63))))))))),
    (0xefbf0bffb8fbfd0, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1048010000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1208010000000000,
     True.intro⟩

public theorem win_200028_100040000000001 : Winning 30 0x200028 0x100040000000001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))),
    (0xdcddd9ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x200000000000, .force 60 22 (.force 61 1 (.force 62 63 (.force 53 37 (.force 57 49 (.force 51 54 (.force 35 19 (.force 38 44 (.fork 25 9 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_108000000000400 : Winning 30 0x200028 0x108000000000400 :=
  nodePacked 41 0 false
    [(0xd0000d0000c00005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 22 60 (.fork 7 11 52)))))),
    (0xef7f0ffff1ffbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_108000000001000 : Winning 30 0x200028 0x108000000001000 :=
  nodePacked 0 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xef7f1bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108004000001000,
     True.intro⟩

public theorem win_200028_108000000008000 : Winning 30 0x200028 0x108000000008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xef7f17ff70f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_108008000008000,
     True.intro⟩

public theorem win_200028_200000004001000 : Winning 30 0x200028 0x200000004001000 :=
  nodePacked 22 0 false
    [(0xdd4dff0ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x20b200f0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_200004004000000 : Winning 30 0x200028 0x200004004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xdfbf8bffb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000070000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_200004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_204004004000000,
     True.intro⟩

public theorem win_200028_200040000000001 : Winning 30 0x200028 0x200040000000001 :=
  nodePacked 4 1 false
    [(0xdd0dfb0fff8fff06, .force 7 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0x10003000100000, .force 6 7 (.force 9 12 (.force 1 13 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0xc000c000000000, .force 7 6 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x2002000000000000, .force 7 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))),
    (0x20000000000000, .force 7 6 (.force 15 11 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_200040000000081,
     True.intro⟩

public theorem win_200028_208000000000400 : Winning 30 0x200028 0x208000000000400 :=
  nodePacked 0 1 false
    [(0x20002000206, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x2537f8fffd0ff9d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000000400,
     True.intro⟩

public theorem win_200028_208000000001000 : Winning 30 0x200028 0x208000000001000 :=
  nodePacked 0 1 false
    [(0x60000b0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xdb7f0bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_208000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_208004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000001000,
     True.intro⟩

public theorem win_200028_208000000008000 : Winning 30 0x200028 0x208000000008000 :=
  nodePacked 63 0 false
    [(0x70000000007, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x4db7f07ff70f7fd0, .force 0 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x2000080000900000, .force 53 37 (.force 0 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x400000, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 44 46 (.fork 35 38 39))))))))]
    [27, 39, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8008401,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8008021,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8008008001,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8000008008001,
     True.intro⟩

public theorem win_200028_400000004001000 : Winning 30 0x200028 0x400000004001000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0xbffe1ffeb0febd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x100010800400, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x50000c0000500000, .force 10 15 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.fork 63 42 43))))))))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_400004004000000 : Winning 30 0x200028 0x400004004000000 :=
  nodePacked 22 0 false
    [(0x90000900005, .force 37 53 (.force 41 60 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))),
    (0xbfbf0bffb0fbbd2, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x7000020000000000, .force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 1 13 (.force 0 2 (.fork 15 10 11))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))]
    [10, 14, 42, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_111000000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_101001000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1101000000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_101000001001000,
     True.intro⟩

public theorem win_200028_400040000000001 : Winning 30 0x200028 0x400040000000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0x59dcd9ddf9ddd9d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x8021002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [10, 26] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_111002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1101002000000000,
     True.intro⟩

public theorem win_200028_408000000000400 : Winning 30 0x200028 0x408000000000400 :=
  nodePacked 41 0 false
    [(0x5044090000c00005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xbb3f0fffb1ffbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40))))),
    (0x8000000000000000, .force 1 61 (.force 9 13 (.force 25 57 (.force 60 22 (.force 6 12 (.force 7 4 (.force 15 11 (.force 45 30 (.fork 37 33 53)))))))))]
    [26, 42] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1110000002000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_111000002000000,
     True.intro⟩

public theorem win_200028_408000000001000 : Winning 30 0x200028 0x408000000001000 :=
  nodePacked 0 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xbf7f0bffd8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408004000001000,
     True.intro⟩

public theorem win_200028_408000000008000 : Winning 30 0x200028 0x408000000008000 :=
  nodePacked 0 1 false
    [(0x3000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbf7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 7 6 (.force 22 52 (.fork 23 20 43)))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_408008000008000,
     True.intro⟩

public theorem win_200028_800000004001000 : Winning 30 0x200028 0x800000004001000 :=
  nodePacked 22 0 false
    [(0xf74fff0ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 41 60 (.force 1 61 (.force 33 45 (.force 13 9 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_800004004000000 : Winning 30 0x200028 0x800004004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7fbf1bffb0fbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_800004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_804004004000000,
     True.intro⟩

public theorem win_200028_800040000000001 : Winning 30 0x200028 0x800040000000001 :=
  nodePacked 4 1 false
    [(0xf74fbb1bfd0ffe06, .force 7 6 (.force 37 53 (.force 22 52 (.force 55 38 (.fork 23 20 39))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0x80004000100000, .force 7 6 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0x3040a400800000, .force 6 7 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.fork 38 54 55))))))]
    [7, 8, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_800040000000081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_800040000000101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_800040002000001,
     True.intro⟩

public theorem win_200028_808000000000400 : Winning 30 0x200028 0x808000000000400 :=
  nodePacked 63 0 false
    [(0x7000070400020003, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x7f7f0fbff1dfbd4, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62))))),
    (0x400000, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 15 31 (.force 11 7 (.force 41 40 (.fork 26 48 56)))))))),
    (0x80000800000, .force 37 53 (.force 0 42 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_808000000001000 : Winning 30 0x200028 0x808000000001000 :=
  nodePacked 15 0 false
    [(0x401840104010401, .force 7 11 (.force 4 6 (.force 37 53 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0x73567b9ef9de6bd6, .force 0 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))]
    [25, 38, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_808000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_808004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_888000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8808000000001000,
     True.intro⟩

public theorem win_200028_808000000008000 : Winning 30 0x200028 0x808000000008000 :=
  nodePacked 63 0 false
    [(0x7707f71ff70f7707, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xf0082000900890, .force 0 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 25 17 (.fork 41 57 61))))))),
    (0x4000400040, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 46 12 44)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8c01,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8821,
     True.intro⟩

public theorem win_200028_1000000004001000 : Winning 30 0x200028 0x1000000004001000 :=
  nodePacked 0 1 false
    [(0x2202200022022206, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xcdddcddfc9ddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000014001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000100004001000,
     True.intro⟩

public theorem win_200028_1000004004000000 : Winning 30 0x200028 0x1000004004000000 :=
  nodePacked 0 1 false
    [(0x2206, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x40000000409d50, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0xefbbffbffb9f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1004004004000000,
     True.intro⟩

public theorem win_200028_1008000000000400 : Winning 30 0x200028 0x1008000000000400 :=
  nodePacked 0 1 false
    [(0x2006200022026b06, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xcd90dddfdddd9090, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x40, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x21002000000000, .force 63 42 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 23 43 (.force 22 20 (.fork 38 54 55)))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000000400,
     True.intro⟩

public theorem win_200028_1008000000001000 : Winning 30 0x200028 0x1008000000001000 :=
  nodePacked 0 1 false
    [(0x69966b9ee9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400840104018400, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x21002000000000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [25, 28, 38, 44, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008000010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008100000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1208000000001000,
     True.intro⟩

public theorem win_200028_1008000000008000 : Winning 30 0x200028 0x1008000000008000 :=
  nodePacked 4 0 false
    [(0x10000000001, .force 7 6 (.force 37 53 (.force 38 55 (.force 52 22 (.fork 36 20 39))))),
    (0xed07de0fb78f7f06, .force 7 6 (.force 37 53 (.force 52 22 (.force 36 20 (.fork 38 39 55))))),
    (0x500000, .force 6 7 (.force 12 9 (.force 0 8 (.force 1 2 (.force 37 53 (.force 38 55 (.force 39 36 (.force 41 61 (.force 35 44 (.force 43 47 (.fork 42 40 63))))))))))),
    (0x30003000000000, .force 6 7 (.force 12 9 (.force 0 8 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54))))))),
    (0x80004000000000, .force 6 7 (.force 12 9 (.force 0 8 (.force 53 37 (.force 63 42 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52)))))))))]
    [6, 7, 27, 30, 39, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1008000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1008000000008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1008000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1008000040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1008008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1008200000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1048000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_1208000000008000,
     True.intro⟩

public theorem win_200028_2000000004001000 : Winning 30 0x200028 0x2000000004001000 :=
  nodePacked 22 0 false
    [(0xdd0dff1ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x2f200e0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_2000004004000000 : Winning 30 0x200028 0x2000004004000000 :=
  nodePacked 0 1 false
    [(0x806, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xefbe8b7fb0fb7d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd100170800d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2000004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004004004000000,
     True.intro⟩

public theorem win_200028_2000040000000001 : Winning 30 0x200028 0x2000040000000001 :=
  nodePacked 4 1 false
    [(0xdd0dfb0fff8fff06, .force 7 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0x30003000100000, .force 6 7 (.force 12 9 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0xc000c000000000, .force 7 6 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x202000000000000, .force 7 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_2000040000000081,
     True.intro⟩

public theorem win_200028_2008000000000400 : Winning 30 0x200028 0x2008000000000400 :=
  nodePacked 22 0 false
    [(0xd0000f0000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xff7f0ffff0ffbd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_2008000000001000 : Winning 30 0x200028 0x2008000000001000 :=
  nodePacked 0 1 false
    [(0x5bd67b9e79de6bd6, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x421802184018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008004000001000,
     True.intro⟩

public theorem win_200028_2008000000008000 : Winning 30 0x200028 0x2008000000008000 :=
  nodePacked 0 1 false
    [(0x5800800080000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x777787f770f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x10000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 32 16 47)))))))),
    (0x80020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008008000008000,
     True.intro⟩

public theorem win_200028_4000000004001000 : Winning 30 0x200028 0x4000000004001000 :=
  nodePacked 22 0 false
    [(0xbf4fff0ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4000004004000000 : Winning 30 0x200028 0x4000004004000000 :=
  nodePacked 22 0 false
    [(0x1000040000000001, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.force 15 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))),
    (0x2000020000000006, .force 23 20 (.force 37 53 (.force 7 52 (.force 63 43 (.force 42 0 (.force 47 32 (.fork 15 11 31))))))),
    (0xffbf0bffb0fbfd0, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x8000090000900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 1 2 (.fork 41 60 61))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1011000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1010001001000,
     True.intro⟩

public theorem win_200028_4008000000000400 : Winning 30 0x200028 0x4008000000000400 :=
  nodePacked 22 0 false
    [(0xbf47ff0ff70f7b07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0080080d0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4008000000001000 : Winning 30 0x200028 0x4008000000001000 :=
  nodePacked 0 1 false
    [(0x3bd67b9ef9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4008000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4008004000001000,
     True.intro⟩

public theorem win_200028_4008000000008000 : Winning 30 0x200028 0x4008000000008000 :=
  nodePacked 22 0 false
    [(0xbf07ff1ff70f7f07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf00060000000d0, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 37 53 (.force 52 7 (.force 60 41 (.force 48 56 (.force 18 33 (.force 26 30 (.force 16 31 (.force 19 17 (.force 0 32 (.force 1 2 (.force 28 25 (.force 12 44 (.fork 9 6 13)))))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2012002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_12002002000,
     True.intro⟩

public theorem win_200028_8000000004001000 : Winning 30 0x200028 0x8000000004001000 :=
  nodePacked 0 1 false
    [(0x2202200202022006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x5cdd9dddd9ddc5d0, .force 1 2 (.force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x100000000000a00, .force 1 2 (.force 41 61 (.force 60 22 (.force 37 53 (.force 45 33 (.fork 15 10 30)))))),
    (0x2000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 9 13 (.force 25 57 (.force 8 59 (.fork 10 11 15))))))))),
    (0x20000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 41 60 (.fork 1 2 61))))))))]
    [29, 41, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000024001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000020004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400004001000,
     True.intro⟩

public theorem win_200028_8000004004000000 : Winning 30 0x200028 0x8000004004000000 :=
  nodePacked 22 0 false
    [(0x1, .force 20 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 11 15 (.force 9 12 (.force 8 10 (.force 41 60 (.fork 1 13 61))))))))),
    (0x6acae097fb0f3356, .force 60 41 (.force 20 23 (.force 37 53 (.force 0 40 (.force 15 10 (.fork 7 11 52)))))),
    (0x431002000000080, .force 20 23 (.force 60 41 (.force 0 40 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 8 4 (.fork 10 11 15))))))))),
    (0xd0800808c00, .force 41 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.fork 1 13 61)))))),
    (0x100000100000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 1 2 (.fork 41 60 61)))))),
    (0x1100020000000000, .force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 1 13 (.force 0 2 (.fork 15 10 11)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1021000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1020001001000,
     True.intro⟩

public theorem win_200028_8000040000000001 : Winning 30 0x200028 0x8000040000000001 :=
  nodePacked 41 1 false
    [(0x202200202022202, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0x9dcd9ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x421002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x7000000000000000, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 22 20 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8008000000000400 : Winning 30 0x200028 0x8008000000000400 :=
  nodePacked 41 0 false
    [(0x154ddddfdddd0d5, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2200202022b02, .force 22 60 (.force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x21002000000000, .force 1 61 (.force 9 13 (.force 2 0 (.force 6 12 (.force 4 7 (.force 22 60 (.force 62 42 (.fork 38 54 55)))))))),
    (0x7200000000000000, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 22 20 52))))))))),
    (0x400000000000000, .force 1 61 (.force 9 13 (.force 25 57 (.force 60 22 (.force 6 12 (.force 7 4 (.force 15 11 (.force 45 30 (.fork 37 33 53)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1000000e000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_10000007000000,
     True.intro⟩

public theorem win_200028_8008000000001000 : Winning 30 0x200028 0x8008000000001000 :=
  nodePacked 15 0 false
    [(0x67469d9d999b6757, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x11000000000880, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x1000220244040000, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x20000000400000, .force 0 10 (.force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x2000000000, .force 0 10 (.force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60)))))))))]
    [25, 29, 38, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8008000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8008000020001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8008004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8008400000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8088000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8808000000001000,
     True.intro⟩

public theorem win_200028_8008000000008000 : Winning 30 0x200028 0x8008000000008000 :=
  nodePacked 1 0 false
    [(0x53505d5f55dd5dd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x20002200, .force 2 0 (.force 37 53 (.force 41 61 (.force 22 60 (.force 62 42 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))))),
    (0x427002002020000, .force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.fork 11 10 26))))))))),
    (0x200000000000, .force 0 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 61 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31))))))))))),
    (0x2000000000000000, .force 0 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [27, 31, 39, 41, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008000080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008020000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008800000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8088000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8808000000008000,
     True.intro⟩

public theorem win_200041_2000006 : Winning 30 0x200041 0x2000006 :=
  nodePacked 38 3 false
    [(0xff2fff0ffd0fff08, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x800020000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 63 42 (.force 62 61 (.force 41 3 (.force 44 35 (.force 12 28 (.force 46 29 (.force 30 14 (.fork 45 15 47))))))))))),
    (0x50001000500000, .force 4 55 (.force 5 7 (.force 12 8 (.force 15 10 (.force 14 13 (.force 26 50 (.fork 37 48 53))))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))))),
    (0x8000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_200000a : Winning 30 0x200041 0x200000a :=
  nodePacked 22 2 false
    [(0xff0dff8ffd0fdd04, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0xb20030001022b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x800000, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 36 20 (.force 12 8 (.force 48 24 (.force 16 32 (.force 26 31 (.force 18 30 (.force 50 14 (.force 2 34 (.fork 42 62 63))))))))))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000012 : Winning 30 0x200041 0x2000012 :=
  nodePacked 22 2 false
    [(0x4000440000004404, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 28 12 (.force 16 24 (.force 48 32 (.force 26 31 (.fork 56 11 52)))))))))),
    (0xfbbbbbbf09bbba8, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x204400440d040000, .force 20 23 (.force 60 40 (.force 3 41 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 11 7 (.fork 9 8 12))))))))),
    (0x1000000000000000, .force 20 23 (.force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 16 31 (.force 18 30 (.force 48 32 (.force 3 33 (.force 12 9 (.fork 24 28 36)))))))))))),
    (0x8000000000000000, .force 20 23 (.force 54 38 (.force 60 40 (.force 3 41 (.force 51 57 (.force 9 12 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 30 26 (.force 14 10 (.fork 62 42 46))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000022 : Winning 30 0x200041 0x2000022 :=
  nodePacked 22 2 false
    [(0x770ff0bffd0fcc84, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x8b00b0000901118, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x4000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 30 18 (.force 15 37 (.force 60 45 (.fork 20 23 40)))))))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x40000000000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 42 63 (.force 2 62 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58))))))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 3 41 (.fork 12 8 9))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_11000000100010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1001000100010,
     True.intro⟩

public theorem win_200041_2000024 : Winning 30 0x200041 0x2000024 :=
  nodePacked 22 1 false
    [(0x7000000000002002, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x80000a0000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0xffff0fffd0fdd90, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x40000000200, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x10000900000, .force 38 54 (.force 4 55 (.force 42 63 (.force 34 46 (.force 12 8 (.force 51 17 (.force 3 9 (.force 41 60 (.fork 35 19 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000028 : Winning 30 0x200041 0x2000028 :=
  nodePacked 22 1 false
    [(0xfbbb3bbf01bbb92, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x6004400404044404, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x80009000000, .force 23 20 (.force 38 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 14 10 (.fork 50 18 26))))))),
    (0x4000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 30 18 (.force 15 37 (.force 60 45 (.fork 20 23 40))))))))))]
    [23, 42, 54, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000000400014,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000400010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000000400810,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1020000400010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1040000400010,
     True.intro⟩

public theorem win_200041_2000030 : Winning 30 0x200041 0x2000030 :=
  nodePacked 22 1 false
    [(0xb000090000a, .force 38 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x40000000004, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 1 61 (.force 44 35 (.force 28 12 (.force 16 24 (.force 48 32 (.force 26 31 (.fork 56 11 52))))))))))),
    (0x2ffff0fffd0fff80, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000000000000000, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 46 29 (.force 30 62 (.fork 26 18 50))))))))))),
    (0x4000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 63))))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000082 : Winning 30 0x200041 0x2000082 :=
  nodePacked 22 2 false
    [(0x700440040d044404, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0xfbbbbbbf09bbb38, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58)))))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x8000000000000000, .force 20 23 (.force 54 38 (.force 60 40 (.force 3 41 (.force 12 9 (.force 57 51 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000a0 : Winning 30 0x200041 0x20000a0 :=
  nodePacked 22 1 false
    [(0x8000a000090010a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x3000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x47fff1fffd0ffe10, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
