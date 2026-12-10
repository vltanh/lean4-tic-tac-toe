module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200028_4005000 : Winning 30 0x200028 0x4005000 :=
  nodePacked 15 0 false
    [(0xfe0bfd0ffb0f2707, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))),
    (0x1f000b0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000900000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 2 1 (.force 7 11 (.force 4 6 (.force 53 37 (.force 63 42 (.force 58 48 (.force 23 43 (.fork 55 38 39)))))))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4000004005000,
     True.intro⟩

public theorem win_200028_4011000 : Winning 30 0x200028 0x4011000 :=
  nodePacked 22 0 false
    [(0xd1000f0000000807, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x2efff0fffb0ee7d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4021000 : Winning 30 0x200028 0x4021000 :=
  nodePacked 22 0 false
    [(0xff4fff0ffb0def07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4041000 : Winning 30 0x200028 0x4041000 :=
  nodePacked 22 0 false
    [(0xff0fff1ffb0bef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 41 60 (.force 1 61 (.force 33 45 (.force 13 9 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4081000 : Winning 30 0x200028 0x4081000 :=
  nodePacked 22 0 false
    [(0xff0fff1ffb07ef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4101000 : Winning 30 0x200028 0x4101000 :=
  nodePacked 41 0 false
    [(0xdfddddddd9cdcdd5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 22 60 (.force 7 52 (.force 15 11 (.force 0 10 (.force 32 16 (.fork 42 47 63))))))))),
    (0x22202222022200, .force 60 22 (.force 61 1 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4401000 : Winning 30 0x200028 0x4401000 :=
  nodePacked 15 0 false
    [(0x405, .force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 35 19 (.force 41 44 (.force 33 45 (.force 32 34 (.fork 47 42 43))))))))))),
    (0x2202200222022002, .force 0 10 (.force 7 11 (.force 4 6 (.force 53 37 (.force 63 42 (.force 58 48 (.force 23 43 (.fork 55 38 39)))))))),
    (0x99ddd9dd99990990, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x20000004240, .force 0 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0x2000000000, .force 0 10 (.force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 43 40 (.force 59 8 (.fork 11 7 27))))))))),
    (0x4400040000000000, .force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 35 19 (.force 41 44 (.force 1 61 (.fork 0 2 10)))))))))),
    (0x20000000000000, .force 0 10 (.force 1 2 (.force 9 13 (.force 11 7 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 27 (.fork 25 8 57)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4441000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_44401000,
     True.intro⟩

public theorem win_200028_4801000 : Winning 30 0x200028 0x4801000 :=
  nodePacked 41 0 false
    [(0xdfddddddd95dcdd5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 22 60 (.force 7 52 (.force 15 11 (.force 0 10 (.force 32 16 (.fork 42 47 63))))))))),
    (0x22202222022200, .force 60 22 (.force 1 61 (.force 0 2 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_5001000 : Winning 30 0x200028 0x5001000 :=
  nodePacked 15 0 false
    [(0xfe0efd0ff08f6707, .force 7 11 (.force 4 6 (.force 38 55 (.force 37 53 (.force 36 39 (.fork 52 20 22)))))),
    (0x1f000e0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000100000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [25, 27, 36, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_7001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_d001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1005001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1000005001000,
     True.intro⟩

public theorem win_200028_6001000 : Winning 30 0x200028 0x6001000 :=
  nodePacked 15 0 false
    [(0xfe07fd0ff08f6707, .force 7 11 (.force 4 6 (.force 38 55 (.force 37 53 (.force 36 39 (.fork 52 20 22)))))),
    (0x1f000b0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000100000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 7 11 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18)))))))))]
    [24, 27, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_7001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_e001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4006001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8000006001000,
     True.intro⟩

public theorem win_200028_c001000 : Winning 30 0x200028 0xc001000 :=
  nodePacked 15 0 false
    [(0xf60ff51ff00f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x9f008e0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000900000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [24, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_d001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_e001000,
     True.intro⟩

public theorem win_200028_14001000 : Winning 30 0x200028 0x14001000 :=
  nodePacked 0 1 false
    [(0xe000480020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffa0ffcb8fefd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x50000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100014001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000014001000,
     True.intro⟩

public theorem win_200028_24001000 : Winning 30 0x200028 0x24001000 :=
  nodePacked 63 0 false
    [(0x7000070000000105, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xffff0ffdb0feec2, .force 23 43 (.force 22 20 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x80000d00010, .force 53 37 (.force 0 42 (.force 10 15 (.force 48 58 (.force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_44001000 : Winning 30 0x200028 0x44001000 :=
  nodePacked 22 0 false
    [(0xff4fff0fbb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_84001000 : Winning 30 0x200028 0x84001000 :=
  nodePacked 22 0 false
    [(0xff0fff1f7b0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x900000, .force 37 53 (.force 41 60 (.force 1 61 (.force 33 45 (.force 13 9 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_104001000 : Winning 30 0x200028 0x104001000 :=
  nodePacked 22 0 false
    [(0xff0fff1efb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_204001000 : Winning 30 0x200028 0x204001000 :=
  nodePacked 22 0 false
    [(0xff4fff0dfb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_404001000 : Winning 30 0x200028 0x404001000 :=
  nodePacked 22 0 false
    [(0xff4fff0bfb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_804001000 : Winning 30 0x200028 0x804001000 :=
  nodePacked 41 0 false
    [(0xddddddd5f9ddcdd5, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 23 20 (.force 4 6 (.fork 55 38 39)))))),
    (0x222202202022200, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_1004001000 : Winning 30 0x200028 0x1004001000 :=
  nodePacked 15 0 false
    [(0xfe0efd0ffa0f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x1f000e0000008d0, .force 0 10 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000900000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1005001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1001004001000,
     True.intro⟩

public theorem win_200028_2004001000 : Winning 30 0x200028 0x2004001000 :=
  nodePacked 15 0 false
    [(0x7000410020100002, .force 0 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))))),
    (0xfffb8dfdb0f6bd0, .force 0 10 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0xc00000, .force 0 10 (.force 42 63 (.force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 43 40 (.force 59 8 (.fork 11 7 27))))))))),
    (0x8000000000000000, .force 0 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))))))))]
    [0, 2, 10, 41, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_2004001001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_2004001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_2004001400,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208828_22004001080),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_42004001000,
     True.intro⟩

public theorem win_200028_4004000001 : Winning 30 0x200028 0x4004000001 :=
  nodePacked 41 1 false
    [(0x2, .force 37 53 (.force 33 45 (.force 48 18 (.force 22 60 (.force 52 7 (.force 20 23 (.force 36 4 (.force 12 24 (.force 9 6 (.force 25 57 (.force 49 13 (.force 19 28 (.fork 51 35 50))))))))))))),
    (0xddd9dd9df9dd9dd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x200000000002200, .force 37 53 (.force 45 33 (.force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.force 42 40 (.force 47 32 (.fork 15 30 31))))))))),
    (0x200202020000, .force 22 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 1 61 (.fork 9 12 13)))))),
    (0x2000000000, .force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 23 43 (.fork 22 20 60)))))))),
    (0x2000000000000, .force 1 61 (.force 9 13 (.force 37 53 (.force 57 25 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x2000000000000000, .force 37 53 (.force 22 60 (.force 7 52 (.force 11 15 (.force 6 4 (.force 9 12 (.force 8 10 (.force 13 1 (.fork 25 49 57)))))))))]
    [14, 50, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1048002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1208002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1008002000000800,
     True.intro⟩

public theorem win_200028_4004000002 : Winning 30 0x200028 0x4004000002 :=
  nodePacked 22 0 false
    [(0x1, .force 23 20 (.force 53 37 (.force 63 43 (.force 48 58 (.force 60 41 (.force 61 62 (.force 57 49 (.force 54 51 (.fork 52 55 56))))))))),
    (0x20000000004, .force 23 20 (.force 63 43 (.force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.fork 7 11 52))))))),
    (0xffbf0bffb0fbfd0, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x100000, .force 37 53 (.force 41 60 (.force 33 45 (.force 48 18 (.force 7 52 (.force 15 11 (.force 0 10 (.force 42 63 (.fork 32 16 47))))))))),
    (0xf0000d0000800000, .force 37 53 (.force 7 52 (.force 6 4 (.force 15 11 (.force 12 9 (.force 10 0 (.fork 14 2 13)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000801000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000001801000,
     True.intro⟩

public theorem win_200028_4004000004 : Winning 30 0x200028 0x4004000004 :=
  nodePacked 22 0 false
    [(0xdd9dd9db99d1dd1, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0xe202200242022202, .force 60 41 (.force 20 23 (.force 37 53 (.force 0 40 (.force 15 10 (.fork 7 11 52)))))),
    (0x20002000008000, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57)))))))),
    (0x20000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 63 43 (.force 42 0 (.force 47 32 (.fork 15 11 31))))))),
    (0x1000000000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 15 11 (.force 63 43 (.fork 0 10 42))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000101000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000001101000,
     True.intro⟩

public theorem win_200028_4004000010 : Winning 30 0x200028 0x4004000010 :=
  nodePacked 0 1 false
    [(0xe000080000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbf0bffb8fbfc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x30000100000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x1000000000400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004000010,
     True.intro⟩

public theorem win_200028_4004000040 : Winning 30 0x200028 0x4004000040 :=
  nodePacked 22 0 false
    [(0x1000040000000001, .force 23 20 (.force 37 53 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0x2000020000000006, .force 23 20 (.force 37 53 (.force 7 52 (.force 63 43 (.force 42 0 (.force 47 32 (.fork 15 11 31))))))),
    (0x4ffbf0bffb0fbf90, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x8000090000900000, .force 41 60 (.force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.fork 1 2 61))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000001010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000001001010,
     True.intro⟩

public theorem win_200028_4004000080 : Winning 30 0x200028 0x4004000080 :=
  nodePacked 0 1 false
    [(0x2206, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x40000000409d50, .force 37 53 (.force 42 63 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0xffbbffbffb9f0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004000080,
     True.intro⟩

public theorem win_200028_4004000100 : Winning 30 0x200028 0x4004000100 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbf1bffb0fbed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004000100,
     True.intro⟩

public theorem win_200028_4004000200 : Winning 30 0x200028 0x4004000200 :=
  nodePacked 0 1 false
    [(0x2000000000400006, .force 15 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0xffbf1bffb0fbdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd000040000000000, .force 1 2 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004000200,
     True.intro⟩

public theorem win_200028_4004000400 : Winning 30 0x200028 0x4004000400 :=
  nodePacked 22 0 false
    [(0x90000900005, .force 41 60 (.force 37 53 (.force 7 52 (.force 1 61 (.force 9 13 (.fork 6 4 12)))))),
    (0x2000020000000002, .force 23 20 (.force 37 53 (.force 7 52 (.force 63 43 (.force 42 0 (.force 47 32 (.fork 15 11 31))))))),
    (0x4bfbf0bffb0fbbd0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x1000000000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 15 11 (.force 63 43 (.force 47 31 (.fork 42 0 32))))))),
    (0x8000000000000000, .force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 41 60 61))))))]
    [14, 42, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_11001000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1011000000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_11000001001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_111000000001000,
     True.intro⟩

public theorem win_200028_4004000800 : Winning 30 0x200028 0x4004000800 :=
  nodePacked 41 0 false
    [(0xdfd9dd9dd9dd95d5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2, .force 37 53 (.force 33 45 (.force 48 18 (.force 22 60 (.force 52 7 (.force 20 23 (.force 36 4 (.force 12 24 (.force 9 6 (.force 25 57 (.force 49 13 (.force 19 28 (.fork 51 35 50))))))))))))),
    (0x22202222022200, .force 22 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0x2000000000000000, .force 37 53 (.force 22 60 (.force 7 52 (.force 6 4 (.force 9 12 (.force 13 1 (.fork 25 49 57)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1048000000100000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1208000000100000,
     True.intro⟩

public theorem win_200028_4004001000 : Winning 30 0x200028 0x4004001000 :=
  nodePacked 15 0 false
    [(0x2400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xbf3e1bfe90f2b90, .force 0 10 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x1a0010900040, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd000000000400000, .force 0 10 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [14, 25, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4006001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004004001000,
     True.intro⟩

public theorem win_200028_4004002000 : Winning 30 0x200028 0x4004002000 :=
  nodePacked 15 0 false
    [(0x3400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xbcafb9ffb9f1350, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x31002000000880, .force 0 10 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 7 11 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))))),
    (0xc000000000000000, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004004002000,
     True.intro⟩

public theorem win_200028_4004004000 : Winning 30 0x200028 0x4004004000 :=
  nodePacked 50 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000001,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004040000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004104000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004204000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004404000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004804000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_5004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_6004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_c004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4005004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4006004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_400c004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_14004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_24004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_44004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_84004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004005000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004006000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_400400c000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4014004000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_24b000_8001000200004008),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4044004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4084004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_104004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_204004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_404004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_804004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004014000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004024000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004044000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004084000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4104004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4204004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4404004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4804004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_1004004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_2004004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_4004004004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224008_8004004004000000,
     True.intro⟩

public theorem win_200028_4004010000 : Winning 30 0x200028 0x4004010000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbf0bffb8ebfd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000500000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004014000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004010000,
     True.intro⟩

public theorem win_200028_4004020000 : Winning 30 0x200028 0x4004020000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbf1bffb0dbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004024000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004020000,
     True.intro⟩

public theorem win_200028_4004040000 : Winning 30 0x200028 0x4004040000 :=
  nodePacked 22 0 false
    [(0xd0000900005, .force 41 60 (.force 37 53 (.force 7 52 (.force 1 61 (.force 9 13 (.fork 6 4 12)))))),
    (0xb000000000000002, .force 37 53 (.force 7 52 (.force 6 4 (.force 15 11 (.force 12 9 (.force 10 0 (.fork 14 2 13))))))),
    (0x4ffbf0bffb0bbfd0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x20000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.fork 7 11 52)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000011000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000001011000,
     True.intro⟩

public theorem win_200028_4004080000 : Winning 30 0x200028 0x4004080000 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbf0bffb87bfd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000500000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004084000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004080000,
     True.intro⟩

public theorem win_200028_4004100000 : Winning 30 0x200028 0x4004100000 :=
  nodePacked 0 1 false
    [(0x2206, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51))))))))),
    (0x50001000409d50, .force 37 53 (.force 42 63 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0xffabffaffb8f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004100000,
     True.intro⟩

public theorem win_200028_4004400000 : Winning 30 0x200028 0x4004400000 :=
  nodePacked 6 0 false
    [(0xfefbfdbfbb9b0102, .force 7 4 (.force 12 9 (.force 15 11 (.force 10 0 (.fork 14 2 13))))),
    (0x20000002004, .force 4 7 (.force 12 9 (.force 0 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 18 33 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x100000000000c90, .force 9 12 (.force 1 13 (.force 0 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))))),
    (0x1000, .force 7 4 (.force 15 11 (.force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))))),
    (0x8000, .force 4 7 (.force 37 53 (.force 12 9 (.force 0 8 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 32 36 47)))))))))))]
    [0, 9, 14, 18, 30, 50] (by decide +kernel)
    ⟨moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010e8_4004400211)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200068_4004400200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200068_4004404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200068_4004440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200068_4044400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200068_4004004400000,
     True.intro⟩

public theorem win_200028_4004800000 : Winning 30 0x200028 0x4004800000 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xffbf0bffb0fbfd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000500000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004804000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004800000,
     True.intro⟩

public theorem win_200028_4005000000 : Winning 30 0x200028 0x4005000000 :=
  nodePacked 15 0 false
    [(0x10000000403, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xfefbfebff0df0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14))))),
    (0x100000000003bd0, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))]
    [14, 25, 27, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4005004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4007000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400d000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004005000000,
     True.intro⟩

public theorem win_200028_4006000000 : Winning 30 0x200028 0x4006000000 :=
  nodePacked 15 0 false
    [(0x40000000403, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xf7f3fbbff0df0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14))))),
    (0x800000000002bd0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [12, 14, 24, 27, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4006001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4006004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4007000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400e000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004006000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004006000000,
     True.intro⟩

public theorem win_200028_400c000000 : Winning 30 0x200028 0x400c000000 :=
  nodePacked 15 0 false
    [(0x405, .force 37 53 (.force 7 11 (.force 22 52 (.force 41 60 (.force 1 61 (.force 6 4 (.fork 9 12 13))))))),
    (0xf6fbf5bff0df0102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x9000a0000003250, .force 37 53 (.force 0 10 (.force 42 63 (.force 32 47 (.force 2 1 (.force 22 62 (.fork 7 11 52))))))),
    (0x880, .force 0 10 (.force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [14, 24, 25, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400c004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400d000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400e000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400400c000000,
     True.intro⟩

public theorem win_200028_4014000000 : Winning 30 0x200028 0x4014000000 :=
  nodePacked 0 1 false
    [(0x1000000000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0xffbf8bfeb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xe000070000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4014004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004014000000,
     True.intro⟩

public theorem win_200028_4024000000 : Winning 30 0x200028 0x4024000000 :=
  nodePacked 0 1 false
    [(0xa000200000002006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbd1bfdb0f9fd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x50000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4024004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004024000000,
     True.intro⟩

public theorem win_200028_4044000000 : Winning 30 0x200028 0x4044000000 :=
  nodePacked 22 0 false
    [(0xd0000900005, .force 41 60 (.force 37 53 (.force 7 52 (.force 1 61 (.force 9 13 (.fork 6 4 12)))))),
    (0xffbf0bfbb0fbfd2, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x20000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.fork 7 11 52))))))),
    (0xf000000000000000, .force 37 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 15 11 (.force 10 0 (.fork 14 2 13)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001100001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000101001000,
     True.intro⟩

public theorem win_200028_4084000000 : Winning 30 0x200028 0x4084000000 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbf1bf7b0fbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4084004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004084000000,
     True.intro⟩

public theorem win_200028_4104000000 : Winning 30 0x200028 0x4104000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbf8befb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000070000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4104004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004104000000,
     True.intro⟩

public theorem win_200028_4204000000 : Winning 30 0x200028 0x4204000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbf1bdfb0fbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4204004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004204000000,
     True.intro⟩

public theorem win_200028_4404000000 : Winning 30 0x200028 0x4404000000 :=
  nodePacked 22 0 false
    [(0x90000900005, .force 41 60 (.force 37 53 (.force 7 52 (.force 1 61 (.force 9 13 (.fork 6 4 12)))))),
    (0xb000000000000002, .force 37 53 (.force 7 52 (.force 6 4 (.force 15 11 (.force 12 9 (.force 14 13 (.fork 10 0 2))))))),
    (0x4ffbb0bbfb0fbfd0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x20000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.fork 7 11 52)))))))]
    [14, 42, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001010001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000010001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1100010001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1000011001000,
     True.intro⟩

public theorem win_200028_4804000000 : Winning 30 0x200028 0x4804000000 :=
  nodePacked 41 0 false
    [(0xd0000c0000d00005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 15 11 (.force 23 20 (.force 0 10 (.fork 63 42 43))))))),
    (0xffbf1b7fb0fbfd0, .force 22 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1048000000020000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1208000000020000,
     True.intro⟩

public theorem win_200028_5004000000 : Winning 30 0x200028 0x5004000000 :=
  nodePacked 15 0 false
    [(0x8000000501, .force 37 53 (.force 7 11 (.force 22 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))),
    (0x3ad2, .force 0 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))),
    (0xfffbff0ffbdf0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14)))))]
    [14, 37, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_5004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_7004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4005004000000,
     True.intro⟩

public theorem win_200028_6004000000 : Winning 30 0x200028 0x6004000000 :=
  nodePacked 15 0 false
    [(0xfefbfd0ffbdf0102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x100020000000014, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x3ac0, .force 0 10 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x400, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42)))))))))]
    [0, 14, 36, 39, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_6004000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_6004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_7004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_e004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4006004000000,
     True.intro⟩

public theorem win_200028_8004001000 : Winning 30 0x200028 0x8004001000 :=
  nodePacked 41 0 false
    [(0xdddddd5df9ddcdd5, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 15 11 (.force 23 20 (.force 0 10 (.fork 63 42 43))))))),
    (0x222202202022200, .force 60 22 (.force 1 61 (.force 0 2 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_c004000000 : Winning 30 0x200028 0xc004000000 :=
  nodePacked 15 0 false
    [(0x1000001455, .force 37 53 (.force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))))),
    (0xfefbfd0ffbdf0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x100020000002a80, .force 0 10 (.force 1 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [14, 37, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_c004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_e004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_400c004000000,
     True.intro⟩

public theorem win_200028_10004001000 : Winning 30 0x200028 0x10004001000 :=
  nodePacked 41 0 false
    [(0xdfdddcddd9ddcdd5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0x22202222022200, .force 22 60 (.force 1 61 (.force 23 20 (.force 0 2 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_14004000000 : Winning 30 0x200028 0x14004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0xffbf0bffb0fbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_14004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4014004000000,
     True.intro⟩

public theorem win_200028_20004001000 : Winning 30 0x200028 0x20004001000 :=
  nodePacked 0 1 false
    [(0x400020400006, .force 53 37 (.force 63 42 (.force 43 23 (.force 15 10 (.force 58 48 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0x70d000c0009000d0, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))),
    (0xa0eb91fdb0fe700, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x401040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 7 52 (.fork 15 10 11)))))))))))]
    [11, 37, 53, 56, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20004001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_22004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20020004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100020004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000020004001000,
     True.intro⟩

public theorem win_200028_40000000005 : Winning 30 0x200028 0x40000000005 :=
  nodePacked 22 1 false
    [(0xff0fbb1bff0fbb02, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xd040c4008044d0, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x100000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))),
    (0x20002000000000, .force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000000011 : Winning 30 0x200028 0x40000000011 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xddddd9ddfdddccc4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x200000000000, .force 37 53 (.force 1 61 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_100b000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_100e000000000,
     True.intro⟩

public theorem win_200028_40000000041 : Winning 30 0x200028 0x40000000041 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))),
    (0xddddd9ddfddddd94, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2200000000, .force 1 61 (.force 22 60 (.force 20 23 (.force 9 13 (.force 25 57 (.force 29 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))))))),
    (0x200000000000, .force 37 53 (.force 1 61 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_81002000000800,
     True.intro⟩

public theorem win_200028_40000000081 : Winning 30 0x200028 0x40000000081 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xddddd9ddfddddd54, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2200000000, .force 1 61 (.force 9 13 (.force 25 57 (.force 12 6 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x200000000000, .force 37 53 (.force 1 61 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))),
    (0x20000000000000, .force 1 61 (.force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000000101 : Winning 30 0x200028 0x40000000101 :=
  nodePacked 4 1 false
    [(0xf70ffb0ffd8ffe06, .force 7 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0x30003000100000, .force 6 7 (.force 9 12 (.force 1 13 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 12 24 (.force 13 14 (.fork 25 49 51)))))))))),
    (0xc000c000000000, .force 7 6 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [7, 25, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_40000000181,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_40002000101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_800040000000101,
     True.intro⟩

end TicTacToe.Qubic
