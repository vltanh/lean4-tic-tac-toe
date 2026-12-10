module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_1001010001000 : Winning 29 0x200029 0x1001010001000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffee1efee0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_1000a00080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_9000200080008,
     True.intro⟩

public theorem win_200029_1001040001000 : Winning 29 0x200029 0x1001040001000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1efbe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001080001000 : Winning 29 0x200029 0x1001080001000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1ef7e0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001200001000 : Winning 29 0x200029 0x1001200001000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1edfe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001400001000 : Winning 29 0x200029 0x1001400001000 :=
  nodePacked 24 1 false
    [(0x6004020000040006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffab1abfe0befd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90004c4000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001800001000 : Winning 29 0x200029 0x1001800001000 :=
  nodePacked 24 1 false
    [(0x6000030000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x90100c0000500010, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56))))))),
    (0xfeef0e7fe8fefc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1002000008040 : Winning 29 0x200029 0x1002000008040 :=
  nodePacked 26 1 false
    [(0x400006, .force 31 16 (.force 63 42 (.force 23 43 (.force 19 27 (.force 51 35 (.force 17 34 (.force 25 29 (.force 38 12 (.fork 55 4 59))))))))),
    (0x4eee50debb0f7f90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x31002b0140900000, .force 2 1 (.force 42 63 (.force 58 10 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))),
    (0x8010840000000000, .force 31 16 (.force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 28 30 (.fork 22 19 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1002000008100 : Winning 29 0x200029 0x1002000008100 :=
  nodePacked 26 1 false
    [(0x400006, .force 31 16 (.force 63 42 (.force 23 43 (.force 27 19 (.force 25 24 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))))))),
    (0xfeef0dffb8f7e50, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d0000100080, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x2000020000000000, .force 2 1 (.force 42 63 (.force 58 10 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1002000018000 : Winning 29 0x200029 0x1002000018000 :=
  nodePacked 26 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0xffe71defb0e7fd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x70008a0100d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63)))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_1002004100020,
     True.intro⟩

public theorem win_200029_1002400008000 : Winning 29 0x200029 0x1002400008000 :=
  nodePacked 26 1 false
    [(0x6, .force 31 16 (.force 63 42 (.force 23 43 (.force 19 27 (.force 22 20 (.force 28 25 (.fork 30 18 29))))))),
    (0xbde78db7b0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x7020830080d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63)))))),
    (0x8400040000000000, .force 31 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1010000000044 : Winning 29 0x200029 0x1010000000044 :=
  nodePacked 12 1 false
    [(0x7676babbfcddaa82, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x988004403020110, .force 15 10 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x4000, .force 10 15 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0x8000440000000000, .force 8 4 (.force 10 15 (.force 9 11 (.force 1 13 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_1000400000700,
     True.intro⟩

public theorem win_200029_1010000000402 : Winning 29 0x200029 0x1010000000402 :=
  nodePacked 12 2 false
    [(0xfffefeffffdfe004, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.force 43 23 (.force 47 35 (.force 15 31 (.fork 13 14 49))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1010000000404 : Winning 29 0x200029 0x1010000000404 :=
  nodePacked 6 1 false
    [(0xfffefeffffdfe802, .force 4 7 (.fork 12 8 9)),
    (0x90, .force 63 42 (.force 9 12 (.force 1 13 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))),
    (0x1300, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1010000000440 : Winning 29 0x200029 0x1010000000440 :=
  nodePacked 12 1 false
    [(0x7b70b0bbd9ddaa82, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x80000000000110, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 1 2 9)))))),
    (0xe4a4426024000, .force 2 1 (.force 4 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 36 (.fork 37 7 53))))))),
    (0x40000000000, .force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 13 (.fork 1 2 33))))))),
    (0x8400000000000000, .force 4 8 (.force 38 55 (.force 53 37 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 1 2 61)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_1000400000700,
     True.intro⟩

public theorem win_200029_1010000004400 : Winning 29 0x200029 0x1010000004400 :=
  nodePacked 12 1 false
    [(0xfffefeffffdfa006, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 41 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1010001001000 : Winning 29 0x200029 0x1010001001000 :=
  nodePacked 36 1 false
    [(0x70000e0000d00006, .force 15 10 (.force 37 53 (.force 38 39 (.force 7 11 (.fork 4 6 55))))),
    (0xefef0effe0feed0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [8, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000700000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000e00000008,
     True.intro⟩

public theorem win_200029_1011000001000 : Winning 29 0x200029 0x1011000001000 :=
  nodePacked 24 1 false
    [(0x7000020000500006, .force 63 42 (.force 43 23 (.force 15 10 (.force 31 47 (.force 26 16 (.force 11 7 (.fork 27 25 59))))))),
    (0xffee0eefe0fefd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_1000700000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_1000e00000008,
     True.intro⟩

public theorem win_200029_1020000000600 : Winning 29 0x200029 0x1020000000600 :=
  nodePacked 8 1 false
    [(0x7156f9bbdddde8c6, .force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x1010, .force 2 1 (.force 42 63 (.force 22 62 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 17 29 34))))))),
    (0xc20000420020000, .force 4 12 (.force 7 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))),
    (0x88004000000000, .force 2 1 (.force 4 12 (.force 7 6 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 52 36 37))))))),
    (0x8000040000000000, .force 2 1 (.force 4 12 (.force 7 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200129_1020002000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200129_201020000000600,
     True.intro⟩

public theorem win_200029_1020002000200 : Winning 29 0x200029 0x1020002000200 :=
  nodePacked 57 1 false
    [(0x71f6603771577056, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x8480, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 54 51 (.force 38 6 (.force 55 4 (.fork 53 37 52))))))))),
    (0x80899c88c880900, .force 10 15 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0x40000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 54 38 (.fork 60 40 51))))))))),
    (0x400000000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 42 62 63))))))),
    (0x8000000000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 54 22 (.force 51 60 (.force 34 17 (.force 50 18 (.force 42 46 (.fork 58 26 62)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1040000000600 : Winning 29 0x200029 0x1040000000600 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 37 53 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.force 17 29 (.fork 51 34 39))))))))))))),
    (0x4, .force 53 37 (.force 61 1 (.force 57 49 (.force 60 22 (.force 62 63 (.force 20 40 (.force 51 54 (.force 17 34 (.force 25 29 (.force 35 19 (.fork 38 12 44))))))))))),
    (0xdbfef9fffbdff0d0, .fork 1 2 61)]
    [8, 11, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_a000000020402000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_a000200000402000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_b000000000402000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_e000000000402000,
     True.intro⟩

public theorem win_200029_1080001001000 : Winning 29 0x200029 0x1080001001000 :=
  nodePacked 36 1 false
    [(0x5000470020d00006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0x2bdeb0efde0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8420000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 52 20 (.fork 37 22 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1081000001000 : Winning 29 0x200029 0x1081000001000 :=
  nodePacked 24 1 false
    [(0x4000440020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x2bdeb0efde0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8420010000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 25 27 57))))))),
    (0x1000020000000000, .force 1 2 (.force 13 9 (.force 10 15 (.force 37 53 (.force 25 49 (.force 26 27 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1088800000000 : Winning 29 0x200029 0x1088800000000 :=
  nodePacked 47 1 false
    [(0x7bde7356ffdfffd6, .force 42 63 (.fork 37 32 53)),
    (0x8420042100000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1100010001000 : Winning 29 0x200029 0x1100010001000 :=
  nodePacked 60 1 false
    [(0x2000020000000006, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0xcffeedefee9fefd0, .force 1 2 (.fork 41 22 61)),
    (0x400000, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_1b400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_b480000,
     True.intro⟩

public theorem win_200029_1102000008000 : Winning 29 0x200029 0x1102000008000 :=
  nodePacked 26 1 false
    [(0x6, .force 31 16 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 28 29 (.fork 19 25 27))))))),
    (0x4ffe60defb0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x30008b0100d00000, .force 31 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63))))))),
    (0x8000040000000000, .force 31 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1200001001000 : Winning 29 0x200029 0x1200001001000 :=
  nodePacked 36 1 false
    [(0xf0000e0020d02002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0xffed1efde0fcfd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1201000001000 : Winning 29 0x200029 0x1201000001000 :=
  nodePacked 24 1 false
    [(0x7000000020502006, .force 63 42 (.force 23 43 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 27 19 25)))))),
    (0xffed1efde0fcfd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 25 27 (.fork 9 13 57))))))),
    (0x20000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1800001001000 : Winning 29 0x200029 0x1800001001000 :=
  nodePacked 36 1 false
    [(0xf0000f0010510002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 10 (.force 37 53 (.force 7 11 (.force 52 22 (.fork 4 6 20))))),
    (0xffe70efee8eefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1801000001000 : Winning 29 0x200029 0x1801000001000 :=
  nodePacked 24 1 false
    [(0x6000030000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x90100c0000500010, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56))))))),
    (0xfee70effe8fefc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1808800000000 : Winning 29 0x200029 0x1808800000000 :=
  nodePacked 43 1 false
    [(0x7ffe7377ff5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000200010002 : Winning 29 0x200029 0x2000200010002 :=
  nodePacked 17 2 false
    [(0x7775fbb0dddcefc4, .force 51 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8808044d22001010, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000000, .force 51 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2002020002000 : Winning 29 0x200029 0x2002020002000 :=
  nodePacked 25 1 false
    [(0x90008f0100d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 51))))),
    (0x4, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 10 11 15))))),
    (0x4ffd50dedd0fdfd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61)))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000a000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_90002000800080,
     True.intro⟩

public theorem win_200029_2002022000000 : Winning 29 0x200029 0x2002022000000 :=
  nodePacked 13 1 false
    [(0x206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xfffdffdfdddfddd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2002400002000 : Winning 29 0x200029 0x2002400002000 :=
  nodePacked 25 1 false
    [(0x7775fbdbfddf4086, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 10 11 15))))),
    (0x888000000009f50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2002402000000 : Winning 29 0x200029 0x2002402000000 :=
  nodePacked 13 1 false
    [(0x206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xfffdffdbfddfddd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2004200000002 : Winning 29 0x200029 0x2004200000002 :=
  nodePacked 17 2 false
    [(0x59dc7b9cfbdc7bd4, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x2621802104008400, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 34 35)))))),
    (0x8000040000010000, .force 37 53 (.force 25 29 (.force 15 10 (.force 7 11 (.force 22 52 (.force 19 28 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000400010004 : Winning 29 0x200029 0x4000400010004 :=
  nodePacked 18 1 false
    [(0xffdaffd0fbda7bd2, .force 48 33 (.force 37 53 (.fork 15 10 26))),
    (0x804008400, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0x21002300000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004000004010 : Winning 29 0x200029 0x4004000004010 :=
  nodePacked 26 1 false
    [(0xffdaff9ffbdf3bc6, .force 37 53 (.fork 15 10 48)),
    (0x21002000008400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004000004200 : Winning 29 0x200029 0x4004000004200 :=
  nodePacked 26 1 false
    [(0xffdaff9ffbdf39d6, .force 37 53 (.fork 15 10 48)),
    (0x21002000008400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8808800000000 : Winning 29 0x200029 0x8808800000000 :=
  nodePacked 43 1 false
    [(0x7ff77377f75f7fd6, .fork 63 23 42),
    (0x8000040008800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_8000d00000001,
     True.intro⟩

public theorem win_200029_8880800000000 : Winning 29 0x200029 0x8880800000000 :=
  nodePacked 39 1 false
    [(0x8006, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0x7f50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfff77777ffdf0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000000100 : Winning 29 0x200029 0xb000000000100 :=
  nodePacked 50 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0x200200fed0, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xfff0ffdffddf0000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000800000 : Winning 29 0x200029 0xb000000800000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.force 14 38 (.force 12 13 (.force 4 8 (.fork 6 7 9))))))))),
    (0xbfd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xfff0ffffff5f4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000020000000 : Winning 29 0x200029 0xb000020000000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.fork 7 11 52)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xfff0ffffdfdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000400000000 : Winning 29 0x200029 0xb000400000000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.fork 7 11 52)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xfff0fffbffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b010000000000 : Winning 29 0x200029 0xb010000000000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0xbfd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xfff0feffffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000100 : Winning 29 0x200029 0xd000000000100 :=
  nodePacked 49 1 false
    [(0x400040006, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.fork 7 11 52)))))),
    (0xddd0fddbffdbfed0, .force 1 2 (.force 61 41 (.fork 53 37 57))),
    (0x2220022000000000, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000800000 : Winning 29 0x200029 0xd000000800000 :=
  nodePacked 49 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 37 53 (.force 13 25 (.fork 12 9 14)))))),
    (0xddd0fddbff5bffd0, .force 1 2 (.force 61 41 (.fork 53 37 57))),
    (0x2220022400040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d010000000000 : Winning 29 0x200029 0xd010000000000 :=
  nodePacked 49 1 false
    [(0x20002000000002, .force 63 42 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 39 43)))))),
    (0x22000e0400040004, .force 15 10 (.force 37 53 (.force 13 25 (.force 9 1 (.fork 12 6 14))))),
    (0xddd0f0dbffdbffd0, .force 1 2 (.force 61 41 (.fork 53 37 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10044400000000 : Winning 29 0x200029 0x10044400000000 :=
  nodePacked 46 1 false
    [(0x4000000000206, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 29 12 (.fork 30 18 28))))))))),
    (0x400d5d0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0xffebbbbbfbdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10444000000000 : Winning 29 0x200029 0x10444000000000 :=
  nodePacked 34 1 false
    [(0x6, .force 51 17 (.force 35 19 (.force 33 32 (.force 37 53 (.force 15 10 (.fork 48 18 26)))))),
    (0xffe23b90ffd0ffd0, .force 51 17 (.force 35 19 (.force 33 32 (.force 2 1 (.fork 18 48 50))))),
    (0xd802b000f0000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10808800000000 : Winning 29 0x200029 0x10808800000000 :=
  nodePacked 43 1 false
    [(0x7fef7377ff5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10880800000000 : Winning 29 0x200029 0x10880800000000 :=
  nodePacked 39 1 false
    [(0xf76f7737f75f7006, .force 15 10 (.force 7 11 (.force 55 23 (.fork 4 6 38)))),
    (0x880004008000fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x808000, .force 37 53 (.force 38 36 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_11000001001000 : Winning 29 0x200029 0x11000001001000 :=
  nodePacked 36 1 false
    [(0xe0000e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 15 10 (.force 7 11 (.fork 4 6 55))))),
    (0xeeef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000a00080008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_9000200080008,
     True.intro⟩

public theorem win_200029_11001000001000 : Winning 29 0x200029 0x11001000001000 :=
  nodePacked 24 1 false
    [(0x2000020000000006, .force 63 42 (.force 43 23 (.force 15 10 (.force 31 47 (.force 26 16 (.force 11 7 (.fork 27 25 59))))))),
    (0xeeef1effe0fefc0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0xc0000c0000c00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 25 57 (.force 26 27 (.fork 11 7 56)))))))]
    [4, 20, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_300020000000a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_3000200020008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_7000200000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_b000200000008,
     True.intro⟩

public theorem win_200029_20000700000000 : Winning 29 0x200029 0x20000700000000 :=
  nodePacked 35 1 false
    [(0x7bdf33307b5f7bd6, .force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 39)))),
    (0x8400ccc084808400, .force 51 19 (.force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.fork 60 22 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000b00000000 : Winning 29 0x200029 0x20000b00000000 :=
  nodePacked 34 1 false
    [(0xbed6, .force 17 51 (.force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0xffdffff0ffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000d00000000 : Winning 29 0x200029 0x20000d00000000 :=
  nodePacked 33 1 false
    [(0x6, .force 18 48 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 31 16 47))))))),
    (0xd7d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xffdffff0ffdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000e00000000 : Winning 29 0x200029 0x20000e00000000 :=
  nodePacked 32 1 false
    [(0x7fde7bd0fbde7bd6, .force 48 16 (.force 42 63 (.force 15 10 (.fork 37 26 47)))),
    (0x8400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8001842004010000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20088800000000 : Winning 29 0x200029 0x20088800000000 :=
  nodePacked 47 1 false
    [(0x7fdf73777fdf7bd6, .force 15 10 (.fork 63 31 42)),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040080000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20808800000000 : Winning 29 0x200029 0x20808800000000 :=
  nodePacked 43 1 false
    [(0x7fdf7377ff5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20880800000000 : Winning 29 0x200029 0x20880800000000 :=
  nodePacked 39 1 false
    [(0xf75f7737f75f7006, .force 15 10 (.force 7 11 (.force 55 23 (.fork 4 6 38)))),
    (0x880004008000fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x808000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40004000008040 : Winning 29 0x200029 0x40004000008040 :=
  nodePacked 22 1 false
    [(0xc000040000000006, .force 20 23 (.fork 60 40 41)),
    (0x3fbffbbfff9f7f90, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40004000408000 : Winning 29 0x200029 0x40004000408000 :=
  nodePacked 6 1 false
    [(0xffbfffbfff9f6c06, .force 12 9 (.fork 4 7 8)),
    (0x1390, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
