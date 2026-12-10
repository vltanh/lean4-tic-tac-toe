module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200028_8000000001200 : Winning 30 0x200028 0x8000000001200 :=
  nodePacked 0 1 false
    [(0x70000a0000d00006, .force 37 53 (.force 63 42 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0xff7f1bffd0fedd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001200,
     True.intro⟩

public theorem win_200028_8000000001400 : Winning 30 0x200028 0x8000000001400 :=
  nodePacked 0 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777b8bfdd0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880450020d00000, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25))))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001400,
     True.intro⟩

public theorem win_200028_8000000001800 : Winning 30 0x200028 0x8000000001800 :=
  nodePacked 0 1 false
    [(0x70000b0000500006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f0bffd8fe7d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001800,
     True.intro⟩

public theorem win_200028_8000000002400 : Winning 30 0x200028 0x8000000002400 :=
  nodePacked 22 0 false
    [(0xd0000f0000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x2ff7f0ffff0fdbd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000003000 : Winning 30 0x200028 0x8000000003000 :=
  nodePacked 15 0 false
    [(0x8401840104010401, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x7bd67b9ef9de4bd6, .force 37 53 (.force 0 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 0 10 (.force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8000002003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004000003000,
     True.intro⟩

public theorem win_200028_8000000004400 : Winning 30 0x200028 0x8000000004400 :=
  nodePacked 7 0 false
    [(0xff07ff0ff70f3b03, .force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))),
    (0xd0000000d00004, .force 6 4 (.force 9 12 (.force 1 13 (.force 15 11 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45)))))))),
    (0xd008008010, .force 37 53 (.force 22 52 (.force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))))),
    (0x20002000000000, .force 6 4 (.force 9 12 (.force 1 13 (.force 15 11 (.force 0 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a8_8000000004440,
     True.intro⟩

public theorem win_200028_8000000005000 : Winning 30 0x200028 0x8000000005000 :=
  nodePacked 15 0 false
    [(0x8401840084010405, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))),
    (0x7bd67b9f79de2b92, .force 0 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000040, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8000002005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004000005000,
     True.intro⟩

public theorem win_200028_8000000008002 : Winning 30 0x200028 0x8000000008002 :=
  nodePacked 22 0 false
    [(0xff07ff1ff70f7f05, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf00060000000d0, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x800000, .force 37 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 60 41 (.force 28 44 (.force 25 19 (.force 29 17 (.force 63 46 (.force 62 61 (.fork 42 0 2)))))))))))]
    [20, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002800004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002002800000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002802000,
     True.intro⟩

public theorem win_200028_8000000008004 : Winning 30 0x200028 0x8000000008004 :=
  nodePacked 22 0 false
    [(0xff07ff1ff70f3b03, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x900000009044d0, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x20006000000000, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57)))))))),
    (0x40000000000000, .force 20 23 (.force 37 53 (.force 52 7 (.force 60 41 (.force 0 40 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002002100000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002102000,
     True.intro⟩

public theorem win_200028_8000000008010 : Winning 30 0x200028 0x8000000008010 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xff7f17ff70f7fc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008010,
     True.intro⟩

public theorem win_200028_8000000008040 : Winning 30 0x200028 0x8000000008040 :=
  nodePacked 0 1 false
    [(0x6, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x2777787f770f7f90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880850080d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008040,
     True.intro⟩

public theorem win_200028_8000000008080 : Winning 30 0x200028 0x8000000008080 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xff7f17ff70f7f50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008080,
     True.intro⟩

public theorem win_200028_8000000008100 : Winning 30 0x200028 0x8000000008100 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78f7ed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008100,
     True.intro⟩

public theorem win_200028_8000000008200 : Winning 30 0x200028 0x8000000008200 :=
  nodePacked 0 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78f7dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000500000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8000000000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008200,
     True.intro⟩

public theorem win_200028_8000000008400 : Winning 30 0x200028 0x8000000008400 :=
  nodePacked 63 0 false
    [(0x7000070000000001, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xff7f07ff70f7bd2, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x400004, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 44 46 (.fork 35 38 39)))))))),
    (0x80000900000, .force 37 53 (.force 0 42 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_10000008401,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_10000008021,
     True.intro⟩

public theorem win_200028_8000000008800 : Winning 30 0x200028 0x8000000008800 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78f77d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008800,
     True.intro⟩

public theorem win_200028_8000000010400 : Winning 30 0x200028 0x8000000010400 :=
  nodePacked 22 0 false
    [(0xd0000f0000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x2ff7f0ffff0efbd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000011000 : Winning 30 0x200028 0x8000000011000 :=
  nodePacked 0 1 false
    [(0xe0000c0000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xff7f1bffd0eefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x1000000000500000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x20000800000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000011000,
     True.intro⟩

public theorem win_200028_8000000018000 : Winning 30 0x200028 0x8000000018000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f17ff70e7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000018000,
     True.intro⟩

public theorem win_200028_8000000020400 : Winning 30 0x200028 0x8000000020400 :=
  nodePacked 0 1 false
    [(0x2000200000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2775f8fdff0dfbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000021000 : Winning 30 0x200028 0x8000000021000 :=
  nodePacked 0 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0bffd8defd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000021000,
     True.intro⟩

public theorem win_200028_8000000028000 : Winning 30 0x200028 0x8000000028000 :=
  nodePacked 0 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78d7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000028000,
     True.intro⟩

public theorem win_200028_8000000040400 : Winning 30 0x200028 0x8000000040400 :=
  nodePacked 22 0 false
    [(0xf0000f0000000005, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xff7f0ffff0bfbd2, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 41 60 (.force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000041000 : Winning 30 0x200028 0x8000000041000 :=
  nodePacked 0 1 false
    [(0x7bd67b9f79da6bd6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000041000,
     True.intro⟩

public theorem win_200028_8000000048000 : Winning 30 0x200028 0x8000000048000 :=
  nodePacked 0 1 false
    [(0x2004000400000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff3f17bf70b7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000048000,
     True.intro⟩

public theorem win_200028_8000000080400 : Winning 30 0x200028 0x8000000080400 :=
  nodePacked 22 0 false
    [(0xf0000f0000000005, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xff7f0ffff07fbd2, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000081000 : Winning 30 0x200028 0x8000000081000 :=
  nodePacked 0 1 false
    [(0x7bd67b9f79d66bd6, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000081000,
     True.intro⟩

public theorem win_200028_8000000088000 : Winning 30 0x200028 0x8000000088000 :=
  nodePacked 22 0 false
    [(0xff07ff1ff7077f07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf00060000000d0, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002002020000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002022000,
     True.intro⟩

public theorem win_200028_8000000100400 : Winning 30 0x200028 0x8000000100400 :=
  nodePacked 41 0 false
    [(0xd0000d0000c00005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xff7f0ffff0ffbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000101000 : Winning 30 0x200028 0x8000000101000 :=
  nodePacked 0 1 false
    [(0x7bd67b9f79ce6bd6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8401840084018400, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x20002000000000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000101000,
     True.intro⟩

public theorem win_200028_8000000108000 : Winning 30 0x200028 0x8000000108000 :=
  nodePacked 1 0 false
    [(0xdfd0dd5fd5cd5dd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x200022002200, .force 0 2 (.force 63 42 (.force 53 37 (.force 48 58 (.force 33 18 (.force 49 17 (.fork 61 41 57))))))),
    (0x27002000020000, .force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x2000020000000000, .force 0 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8000008108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008000108000,
     True.intro⟩

public theorem win_200028_8000000400400 : Winning 30 0x200028 0x8000000400400 :=
  nodePacked 1 0 false
    [(0xddd5dddfdd9dd0d5, .force 61 41 (.force 13 9 (.force 29 45 (.force 37 53 (.fork 25 17 49))))),
    (0x202000022002b00, .force 0 2 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61))))))),
    (0x2000220000020000, .force 0 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x2000000000, .force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.fork 0 2 42))))))),
    (0x20000000000000, .force 0 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000401000 : Winning 30 0x200028 0x8000000401000 :=
  nodePacked 0 1 false
    [(0x7bd67b9eb99a6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401800144058400, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 37 53 (.fork 25 17 49)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000401000,
     True.intro⟩

public theorem win_200028_8000000408000 : Winning 30 0x200028 0x8000000408000 :=
  nodePacked 1 0 false
    [(0xdfd0dd5fd59d5dd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2000200, .force 37 53 (.force 0 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x20002000, .force 0 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x27002000020000, .force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x20000000000, .force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 37 53 (.force 42 63 (.force 59 25 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.fork 32 16 47))))))))))))),
    (0x200000000000, .force 0 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 41 61 (.force 48 18 (.fork 32 16 47))))))))),
    (0x2000000000000000, .force 0 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.fork 32 16 47)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8000008408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8008000408000,
     True.intro⟩

public theorem win_200028_8000000800400 : Winning 30 0x200028 0x8000000800400 :=
  nodePacked 41 0 false
    [(0x2000000000000003, .force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.force 60 22 (.fork 56 11 52)))))),
    (0xd0000d0000504044, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0xff7f0ffff0fbb90, .force 1 61 (.force 0 2 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000801000 : Winning 30 0x200028 0x8000000801000 :=
  nodePacked 0 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0bffd0fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000801000,
     True.intro⟩

public theorem win_200028_8000000808000 : Winning 30 0x200028 0x8000000808000 :=
  nodePacked 0 1 false
    [(0xff7f07ff70f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [1, 2, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000808002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000808004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000808000,
     True.intro⟩

public theorem win_200028_8000001000400 : Winning 30 0x200028 0x8000001000400 :=
  nodePacked 22 0 false
    [(0xd1000f0000000107, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x2ef7f0fffe0ffad0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000001001000 : Winning 30 0x200028 0x8000001001000 :=
  nodePacked 15 0 false
    [(0x8400840084000401, .force 37 53 (.force 7 11 (.force 4 6 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0x7bd67b8f78de6bd6, .force 0 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000010000, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [25, 36, 38, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8000003001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8001001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_9000001001000,
     True.intro⟩

public theorem win_200028_8000001008000 : Winning 30 0x200028 0x8000001008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f17ff60f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000009008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008001008000,
     True.intro⟩

public theorem win_200028_8000002000400 : Winning 30 0x200028 0x8000002000400 :=
  nodePacked 0 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x777f8bffd0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004002000400,
     True.intro⟩

public theorem win_200028_8000002001000 : Winning 30 0x200028 0x8000002001000 :=
  nodePacked 38 0 false
    [(0x7747ff0fed87ef07, .force 4 55 (.force 7 6 (.force 37 53 (.force 52 22 (.fork 36 20 39))))),
    (0x800000000000040, .force 55 4 (.force 37 53 (.force 39 36 (.force 23 7 (.force 43 63 (.force 35 47 (.force 41 44 (.fork 22 20 60)))))))),
    (0x80, .force 55 4 (.force 53 37 (.force 54 52 (.force 22 6 (.force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))))))),
    (0x10009010580000, .force 4 55 (.force 7 6 (.force 15 11 (.force 0 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))),
    (0x20002000000000, .force 4 55 (.force 7 6 (.force 15 11 (.force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))))))),
    (0x8000000000000000, .force 55 4 (.force 37 53 (.force 39 36 (.force 7 23 (.force 15 11 (.force 0 10 (.force 1 2 (.force 41 61 (.fork 22 52 60)))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_8004002000040,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_8004002000200,
     True.intro⟩

public theorem win_200028_8000002008000 : Winning 30 0x200028 0x8000002008000 :=
  nodePacked 12 0 false
    [(0x40000000001, .force 37 53 (.force 6 9 (.force 7 4 (.force 22 52 (.force 41 60 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.fork 23 20 43)))))))))),
    (0x6507f13ff50f6c06, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.fork 0 8 42))))))),
    (0x270004000800190, .force 9 6 (.force 1 13 (.force 0 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))),
    (0x1000000000500000, .force 9 6 (.force 1 13 (.force 0 2 (.force 4 8 (.force 37 53 (.force 41 61 (.force 45 33 (.force 38 55 (.force 44 35 (.force 46 47 (.fork 42 34 63))))))))))),
    (0x8880080000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.fork 11 10 26)))))))))]
    [6, 9, 27, 39, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8000002008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8000002008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_800000a008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201028_8008002008000,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010e8_1000004000408210)),
     True.intro⟩

public theorem win_200028_8000004000400 : Winning 30 0x200028 0x8000004000400 :=
  nodePacked 41 0 false
    [(0xd000090040c40005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))),
    (0xbf7f0ffbb1bfbd0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1011000002000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1110000002000000,
     True.intro⟩

public theorem win_200028_8000004001000 : Winning 30 0x200028 0x8000004001000 :=
  nodePacked 15 0 false
    [(0xfe07fd1ff90f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x1f000a000800890, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x20000100040, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8000006001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004004001000,
     True.intro⟩

public theorem win_200028_8000008000400 : Winning 30 0x200028 0x8000008000400 :=
  nodePacked 15 0 false
    [(0xf707f71ff70f3003, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x8d008c0009049d4, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))))),
    (0x400200, .force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 41 56 (.force 1 61 (.fork 0 2 42)))))))),
    (0x20002000000000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 0 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000008001000 : Winning 30 0x200028 0x8000008001000 :=
  nodePacked 15 0 false
    [(0x8401840084010401, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x7bd67b9f71de6bd6, .force 0 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000000, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_800000a001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004008001000,
     True.intro⟩

public theorem win_200028_8000008008000 : Winning 30 0x200028 0x8000008008000 :=
  nodePacked 39 0 false
    [(0x7202000000000006, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.force 12 9 (.force 0 8 (.force 63 42 (.force 23 43 (.fork 22 20 54))))))))),
    (0x545f00ff70f7740, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 0 42 (.force 1 2 (.force 41 61 (.fork 22 20 60))))))))),
    (0xd0000900000, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.force 12 9 (.force 0 8 (.force 1 2 (.force 41 61 (.fork 22 54 60))))))))),
    (0x400000, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.force 12 9 (.force 0 8 (.force 1 2 (.force 41 61 (.force 35 44 (.force 47 43 (.fork 42 32 63))))))))))),
    (0x20000000000, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 42 0 (.force 34 46 (.force 32 47 (.force 33 35 (.force 18 48 (.force 50 2 (.force 26 14 (.fork 22 20 30)))))))))))))]
    [0, 4, 7, 11, 36, 37, 38, 52, 53, 55, 59, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_20a088_2002002400800),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002000040,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002000020,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_22002002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002004000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002000400,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002000800,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2002002000200,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_202002002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_202088_2022002000000,
     True.intro⟩

public theorem win_200028_8000010000400 : Winning 30 0x200028 0x8000010000400 :=
  nodePacked 41 0 false
    [(0x2000000000000003, .force 37 53 (.force 33 45 (.force 48 18 (.force 60 22 (.force 26 15 (.fork 56 11 52)))))),
    (0xdfd5ddd9cdddd9d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x22202622022200, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000010001000 : Winning 30 0x200028 0x8000010001000 :=
  nodePacked 0 1 false
    [(0x60000a0000d00006, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7e1bfed0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000012001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8100010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1008000010001000,
     True.intro⟩

public theorem win_200028_8000010008000 : Winning 30 0x200028 0x8000010008000 :=
  nodePacked 22 0 false
    [(0xd0000f0000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x2ff7f07fe70f7fd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002402000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2402002000,
     True.intro⟩

public theorem win_200028_8000020000400 : Winning 30 0x200028 0x8000020000400 :=
  nodePacked 22 0 false
    [(0xd0000f0000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x2ff7f0ffdf0ffbd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000020008000 : Winning 30 0x200028 0x8000020008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4ff7f07fd70f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 12 8 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000028008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008020008000,
     True.intro⟩

public theorem win_200028_8000040000400 : Winning 30 0x200028 0x8000040000400 :=
  nodePacked 41 0 false
    [(0xdfd5dd9dbdddc0d5, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0x22206202023b00, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000040001000 : Winning 30 0x200028 0x8000040001000 :=
  nodePacked 0 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1bfbd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000042001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004040001000,
     True.intro⟩

public theorem win_200028_8000080000400 : Winning 30 0x200028 0x8000080000400 :=
  nodePacked 22 0 false
    [(0xf0000f0000000005, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xff7f0ff7f0ffbd2, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000080001000 : Winning 30 0x200028 0x8000080001000 :=
  nodePacked 0 1 false
    [(0x7bd67b9e79de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000082001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004080001000,
     True.intro⟩

public theorem win_200028_8000080008000 : Winning 30 0x200028 0x8000080008000 :=
  nodePacked 63 0 false
    [(0x7f07f71f770f7f07, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xf0082000900090, .force 0 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 41 61 (.fork 25 17 57))))))),
    (0x4000400040, .force 43 23 (.force 37 53 (.force 42 0 (.force 47 32 (.force 41 40 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 46 12 44)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8405,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_8025,
     True.intro⟩

public theorem win_200028_8000100000400 : Winning 30 0x200028 0x8000100000400 :=
  nodePacked 22 0 false
    [(0xf0000f0000000005, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xff7f0feff0ffbd2, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000100001000 : Winning 30 0x200028 0x8000100001000 :=
  nodePacked 0 1 false
    [(0x7bd67b9e79de6bd6, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x421802084018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000102001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004100001000,
     True.intro⟩

public theorem win_200028_8000100008000 : Winning 30 0x200028 0x8000100008000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ef78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000108008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008100008000,
     True.intro⟩

public theorem win_200028_8000200000400 : Winning 30 0x200028 0x8000200000400 :=
  nodePacked 22 0 false
    [(0xb2400f0000000007, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x4db7f0fdff0ffbd0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 7 52 (.force 15 11 (.force 30 45 (.fork 26 18 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000200001000 : Winning 30 0x200028 0x8000200001000 :=
  nodePacked 0 1 false
    [(0x7bd67b9cf9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 61 41 (.force 29 45 (.fork 25 17 49))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000202001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004200001000,
     True.intro⟩

public theorem win_200028_8000200008000 : Winning 30 0x200028 0x8000200008000 :=
  nodePacked 22 0 false
    [(0xff07ff1df70f7f07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf00060000000d0, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 9 13 (.force 37 53 (.force 7 52 (.fork 6 4 12))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2002082000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_2082002000,
     True.intro⟩

end TicTacToe.Qubic
