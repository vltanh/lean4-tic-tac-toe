module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600010_80040000800082 : Winning 28 0x2004600010 0x80040000800082 :=
  nodePacked 39 0 false
    [(0xff70fb0ff11f0d4d, .force 38 36 (.force 14 50 (.force 15 48 (.force 12 13 (.fork 51 25 27))))),
    (0xe000002006220, .force 16 31 (.force 48 15 (.force 0 32 (.force 36 38 (.fork 12 8 24))))),
    (0x1000008009000, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.force 20 24 (.fork 36 38 52)))))),
    (0x5000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 5 53 (.force 15 48 (.force 27 51 (.fork 25 24 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_82000000040081 : Winning 28 0x2004600010 0x82000000040081 :=
  nodePacked 39 1 false
    [(0xff6dff0ffb0bff6e, .force 20 23 (.fork 36 38 52)),
    (0x900000, .force 15 48 (.force 51 27 (.force 38 36 (.force 12 25 (.fork 14 13 50))))),
    (0x10005000000000, .force 16 31 (.force 20 23 (.force 24 28 (.force 27 25 (.fork 15 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_82000000100081 : Winning 28 0x2004600010 0x82000000100081 :=
  nodePacked 60 1 false
    [(0xef7cdf5fbb0b7f6e, .force 30 18 (.fork 15 45 48)),
    (0x1000000008000, .force 41 3 (.force 11 56 (.force 16 31 (.force 45 33 (.force 18 30 (.force 17 19 (.force 29 25 (.fork 61 1 13)))))))),
    (0x200040040000, .force 48 15 (.force 56 52 (.fork 41 3 11)))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006280001_1080000b0020000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006280001_1080000d0020000,
     True.intro⟩

public theorem win_2004600010_82000000800081 : Winning 28 0x2004600010 0x82000000800081 :=
  nodePacked 39 1 false
    [(0x7f0c7f0f62066346, .force 16 31 (.force 48 15 (.force 36 38 (.force 20 52 (.fork 24 12 28))))),
    (0x8031800099199c28, .force 18 30 (.force 38 36 (.force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58)))))),
    (0x1000000000, .force 5 53 (.force 15 48 (.force 51 27 (.force 30 18 (.force 60 45 (.force 3 41 (.force 19 35 (.force 28 25 (.fork 31 16 29))))))))),
    (0x40004000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 48 15 (.force 28 25 (.force 20 24 (.force 52 36 (.force 60 56 (.fork 3 33 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_90000000000007 : Winning 28 0x2004600010 0x90000000000007 :=
  nodePacked 3 5 false
    [(0xff0effddbb9b7fe0, .force 18 30 (.fork 48 15 33)),
    (0x1000000008000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x40000240040000, .force 53 5 (.force 15 48 (.force 11 7 (.fork 41 56 60))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600018_b0000000000007,
     True.intro⟩

public theorem win_2004600010_9000000000000b : Winning 28 0x2004600010 0x9000000000000b :=
  nodePacked 2 5 false
    [(0x44044400000044e0, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0xbb0bbbdfbb9fbb00, .force 42 62 (.force 10 58 (.force 6 14 (.fork 5 7 53)))),
    (0x40000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.force 42 62 (.force 10 58 (.force 14 6 (.fork 50 34 38))))))))),
    (0x40000000000000, .force 53 5 (.force 42 62 (.force 32 47 (.force 18 30 (.force 10 58 (.force 50 34 (.fork 14 6 38)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600014_b000000000000b,
     True.intro⟩

public theorem win_2004600010_90000000040003 : Winning 28 0x2004600010 0x90000000040003 :=
  nodePacked 3 2 false
    [(0xee0effdefb9a7704, .force 15 48 (.force 7 11 (.fork 5 6 53))),
    (0x60, .force 15 48 (.force 11 7 (.fork 41 56 60))),
    (0x140000100010880, .force 53 5 (.force 23 20 (.force 63 43 (.fork 48 15 58)))),
    (0x1000000008000, .force 16 31 (.force 20 23 (.force 28 24 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 5 7 53))))))),
    (0x1000000000000000, .force 16 31 (.force 20 23 (.force 24 28 (.force 48 15 (.force 12 36 (.force 6 9 (.fork 5 7 53)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600018_b0000000040003,
     True.intro⟩

public theorem win_2004600010_90000000042001 : Winning 28 0x2004600010 0x90000000042001 :=
  nodePacked 38 1 false
    [(0x4400400040004666, .force 23 20 (.force 39 36 (.force 15 48 (.force 27 51 (.fork 31 16 19))))),
    (0x3b0abf9fbb9b0988, .force 50 14 (.force 54 6 (.force 53 5 (.force 58 62 (.fork 48 15 63))))),
    (0x8024000000001000, .force 54 6 (.force 16 31 (.force 20 23 (.force 39 36 (.force 24 28 (.force 27 25 (.fork 15 48 51))))))),
    (0x8000, .force 23 20 (.force 14 50 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.force 62 46 (.force 2 42 (.fork 6 10 54))))))))),
    (0x1000000000000, .force 16 31 (.force 20 23 (.force 39 36 (.force 54 6 (.force 24 28 (.force 27 25 (.force 51 15 (.force 60 57 (.force 41 3 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 47 42 43))))))))))))),
    (0x40000000000000, .force 53 5 (.force 16 31 (.force 20 23 (.force 39 36 (.force 24 28 (.force 27 25 (.fork 15 48 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_90000020040001 : Winning 28 0x2004600010 0x90000020040001 :=
  nodePacked 25 1 false
    [(0xff0fffdf4002ffee, .force 24 27 (.force 16 31 (.fork 28 19 20))),
    (0x90990000, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0x9000000, .force 13 49 (.force 15 48 (.force 12 14 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33))))))),
    (0x40000000000000, .force 53 5 (.force 16 31 (.force 20 23 (.fork 24 27 28))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006600002_2022000001800001,
     True.intro⟩

public theorem win_2004600010_90000040000003 : Winning 28 0x2004600010 0x90000040000003 :=
  nodePacked 3 2 false
    [(0xef0eddddbb9b7bc4, .force 48 15 (.force 33 18 (.fork 41 45 60))),
    (0x200200040420, .force 15 48 (.force 11 7 (.fork 41 56 60))),
    (0x1000000008000, .force 20 23 (.force 60 41 (.force 16 31 (.force 28 24 (.force 12 44 (.force 6 9 (.fork 5 7 53))))))),
    (0x1040020000000000, .force 53 5 (.force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.fork 48 15 33)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600018_b0000040000003,
     True.intro⟩

public theorem win_2004600010_90000100040001 : Winning 28 0x2004600010 0x90000100040001 :=
  nodePacked 38 1 false
    [(0xff00ff0ef89b0bce, .force 48 15 (.force 50 14 (.force 51 49 (.force 12 25 (.fork 36 24 39))))),
    (0x24000000004420, .force 54 6 (.force 16 31 (.force 20 23 (.force 39 36 (.force 24 28 (.force 27 25 (.fork 15 48 51))))))),
    (0xa009003003000, .force 50 14 (.force 53 5 (.force 54 6 (.force 58 62 (.fork 48 15 63))))),
    (0x8000, .force 50 14 (.force 36 39 (.force 54 6 (.force 58 62 (.force 53 5 (.force 10 42 (.force 48 63 (.force 51 49 (.fork 12 24 25))))))))),
    (0x1000000000000, .force 16 31 (.force 50 14 (.force 20 23 (.force 39 36 (.force 54 6 (.force 24 28 (.force 27 25 (.force 51 15 (.force 62 58 (.force 60 57 (.force 41 3 (.force 33 45 (.fork 61 1 63))))))))))))),
    (0x40000000000000, .force 53 5 (.force 16 31 (.force 20 23 (.force 39 36 (.force 24 28 (.force 27 25 (.fork 15 48 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_90004000040001 : Winning 28 0x2004600010 0x90004000040001 :=
  nodePacked 25 1 false
    [(0xff0fff9f6002ffee, .force 16 31 (.force 24 27 (.fork 20 23 28))),
    (0x40000099990000, .force 53 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006600002_2022020001000001,
     True.intro⟩

public theorem win_2004600010_90020000040001 : Winning 28 0x2004600010 0x90020000040001 :=
  nodePacked 25 1 false
    [(0xff0ffddf6002ffee, .force 16 31 (.force 24 27 (.fork 20 23 28))),
    (0x90990000, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0x40000009000000, .force 53 5 (.force 13 49 (.force 15 48 (.force 12 14 (.force 29 17 (.force 63 46 (.fork 31 16 47)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006600002_2022004001000001,
     True.intro⟩

public theorem win_2004600010_92000000040001 : Winning 28 0x2004600010 0x92000000040001 :=
  nodePacked 38 1 false
    [(0x3b08bf9fbb9b3b8a, .force 50 14 (.force 53 5 (.force 54 6 (.force 58 62 (.fork 48 15 63))))),
    (0x4404400040000044, .force 16 31 (.force 48 15 (.force 36 39 (.force 24 12 (.fork 20 23 28))))),
    (0x8020000000004420, .force 54 6 (.force 16 31 (.force 20 23 (.force 39 36 (.force 24 28 (.force 27 25 (.fork 15 48 51))))))),
    (0x8000, .force 23 20 (.force 14 50 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.force 62 46 (.force 2 42 (.fork 6 10 54))))))))),
    (0x1000000000000, .force 16 31 (.force 50 14 (.force 20 23 (.force 39 36 (.force 54 6 (.force 24 28 (.force 27 25 (.force 51 15 (.force 62 58 (.force 60 57 (.force 41 3 (.force 33 45 (.fork 61 1 63))))))))))))),
    (0x40000000000000, .force 53 5 (.force 16 31 (.force 20 23 (.force 39 36 (.force 24 28 (.force 27 25 (.fork 15 48 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0000000000003 : Winning 28 0x2004600010 0xb0000000000003 :=
  nodePacked 54 2 false
    [(0x3b0afb9bbb9bbba0, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0xc405044400004440, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 39 36 (.force 15 48 (.force 12 13 (.fork 51 25 27))))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_888000011010000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_8808000011010000,
     True.intro⟩

public theorem win_2004600010_b0000000000120 : Winning 28 0x2004600010 0xb0000000000120 :=
  nodePacked 54 0 false
    [(0xbb0bbb9bbb9bba8b, .force 38 6 (.force 50 14 (.force 18 30 (.force 2 34 (.fork 62 42 58))))),
    (0x4404444440044444, .force 31 16 (.force 15 48 (.force 63 47 (.force 23 20 (.force 3 43 (.force 11 7 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0000000002001 : Winning 28 0x2004600010 0xb0000000002001 :=
  nodePacked 54 1 false
    [(0xff0fff5f2000df6e, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x809b9b0080, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 48 15 (.force 36 39 (.force 24 12 (.force 16 31 (.fork 20 23 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0000002000001 : Winning 28 0x2004600010 0xb0000002000001 :=
  nodePacked 54 1 false
    [(0xbb03bb9bb999bfaa, .force 18 30 (.force 38 6 (.force 50 14 (.force 2 34 (.fork 62 42 58))))),
    (0x4404440440004004, .force 31 16 (.force 38 6 (.force 23 20 (.force 39 36 (.force 27 19 (.fork 15 48 51)))))),
    (0x8004000020040, .force 30 18 (.force 23 20 (.force 15 48 (.force 60 45 (.force 3 41 (.force 63 43 (.fork 31 16 47))))))),
    (0x40000, .force 20 23 (.force 38 6 (.force 14 50 (.force 16 31 (.force 24 28 (.force 48 15 (.fork 36 12 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0000020000001 : Winning 28 0x2004600010 0xb0000020000001 :=
  nodePacked 54 1 false
    [(0x3b0afb9b9b9bbbaa, .force 38 6 (.force 50 14 (.force 62 58 (.force 2 42 (.fork 18 30 34))))),
    (0xc405044400004444, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 15 48 (.force 12 13 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0000100000001 : Winning 28 0x2004600010 0xb0000100000001 :=
  nodePacked 54 1 false
    [(0xff07ffda0800ffee, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x440050000, .force 48 15 (.force 38 6 (.force 36 39 (.force 12 24 (.force 51 25 (.fork 50 14 49)))))),
    (0x80000b39a0000, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0001000000100 : Winning 28 0x2004600010 0xb0001000000100 :=
  nodePacked 54 0 false
    [(0xbb0bbb8bbb9bbaab, .force 38 6 (.force 50 14 (.force 18 30 (.force 2 34 (.fork 62 42 58))))),
    (0x4404444440044444, .force 31 16 (.force 15 48 (.force 63 47 (.force 23 20 (.force 3 43 (.force 11 7 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0004000000001 : Winning 28 0x2004600010 0xb0004000000001 :=
  nodePacked 54 1 false
    [(0xff0fff1f2000ff6e, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x801b0a0080, .force 30 18 (.force 15 48 (.force 60 45 (.force 23 20 (.force 3 41 (.force 63 43 (.fork 31 16 47))))))),
    (0x80910000, .force 48 15 (.force 18 30 (.force 3 33 (.force 60 41 (.force 51 57 (.force 49 50 (.force 25 13 (.fork 19 28 35)))))))),
    (0x40000000, .force 20 23 (.force 48 15 (.force 16 31 (.force 28 24 (.force 19 25 (.force 18 17 (.force 3 33 (.force 60 41 (.fork 51 35 57)))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_28000011410000,
     True.intro⟩

public theorem win_2004600010_b0004000000100 : Winning 28 0x2004600010 0xb0004000000100 :=
  nodePacked 54 0 false
    [(0xff0fff9f0100feef, .force 30 18 (.force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27))))),
    (0xba0b0000, .force 30 18 (.force 15 48 (.force 60 45 (.force 20 23 (.force 0 40 (.force 10 5 (.fork 42 58 63))))))),
    (0x40040000, .force 31 16 (.force 15 48 (.force 63 47 (.force 23 20 (.force 3 43 (.force 11 7 (.fork 41 56 60))))))),
    (0x900000, .force 30 18 (.force 31 16 (.force 15 48 (.force 60 45 (.force 63 47 (.force 61 62 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b0020000000001 : Winning 28 0x2004600010 0xb0020000000001 :=
  nodePacked 54 1 false
    [(0x3b0af99bbb9bbbaa, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0xc405044400004444, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 39 36 (.force 15 48 (.force 12 13 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_b2000000000001 : Winning 28 0x2004600010 0xb2000000000001 :=
  nodePacked 54 1 false
    [(0xdd0dff5f2000ff6e, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x809b9b0080, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 48 15 (.force 36 39 (.force 24 12 (.force 16 31 (.fork 20 23 28)))))))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_108010011010000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_108000011010100,
     True.intro⟩

public theorem win_2004600010_d0000000000120 : Winning 28 0x2004600010 0xd0000000000120 :=
  nodePacked 53 0 false
    [(0x8401840100008001, .force 30 18 (.force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27))))),
    (0x7b0e7bde7b9e7ece, .force 16 31 (.force 48 15 (.force 0 32 (.fork 63 42 58)))),
    (0x80010000, .force 23 20 (.force 48 15 (.force 63 58 (.force 3 43 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_101024800000000 : Winning 28 0x2004600010 0x101024800000000 :=
  nodePacked 44 0 false
    [(0xfeeeed87fb0fff6f, .force 52 7 (.fork 20 23 36)),
    (0x80, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x1000900000, .force 5 53 (.fork 7 6 52))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006280004_4001040100410000,
     True.intro⟩

public theorem win_2004600010_101124000000000 : Winning 28 0x2004600010 0x101124000000000 :=
  nodePacked 35 0 false
    [(0xfeeeed87fb0fff6f, .force 52 7 (.fork 20 23 36)),
    (0x80, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x1000900000, .force 5 53 (.fork 7 6 52))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004680100_800840082008000,
     True.intro⟩

public theorem win_2004600010_111024000000000 : Winning 28 0x2004600010 0x111024000000000 :=
  nodePacked 60 0 false
    [(0xeeeeed970800ffef, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0xf20f0000, .force 20 23 (.force 5 53 (.force 0 40 (.force 10 15 (.fork 42 58 63))))),
    (0x1900000, .force 30 18 (.force 15 45 (.force 5 53 (.force 0 10 (.force 31 16 (.fork 63 42 47))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006280001_4001040100410000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006280001_1040100410004,
     True.intro⟩

public theorem win_2004600010_280000000040081 : Winning 28 0x2004600010 0x280000000040081 :=
  nodePacked 39 1 false
    [(0xfd6fff0ffb0bff6e, .force 20 23 (.fork 36 38 52)),
    (0x900000, .force 15 48 (.force 51 27 (.force 38 36 (.force 12 25 (.fork 14 13 50))))),
    (0x10005000000000, .force 23 20 (.force 15 48 (.force 27 51 (.fork 31 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_280000000800081 : Winning 28 0x2004600010 0x280000000800081 :=
  nodePacked 39 1 false
    [(0x7d0e7f0f62066346, .force 16 31 (.force 48 15 (.force 36 38 (.force 20 52 (.fork 24 12 28))))),
    (0x8031800099199c28, .force 18 30 (.force 38 36 (.force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58)))))),
    (0x40005000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 48 15 (.force 3 33 (.force 51 35 (.force 49 50 (.fork 25 13 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_290000000040001 : Winning 28 0x2004600010 0x290000000040001 :=
  nodePacked 54 1 false
    [(0xfd0fff9ffb9bff0e, .force 6 38 (.fork 5 7 53)),
    (0x200000000000a0, .force 23 20 (.force 15 48 (.force 38 6 (.force 14 50 (.force 12 13 (.force 39 36 (.fork 51 25 27))))))),
    (0x4000000000, .force 5 53 (.force 23 20 (.force 7 6 (.force 15 48 (.force 3 11 (.force 63 43 (.fork 31 16 47)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_28010010810000,
     True.intro⟩

public theorem win_2004600010_2b0000000000001 : Winning 28 0x2004600010 0x2b0000000000001 :=
  nodePacked 54 1 false
    [(0xdd0dff5f2000ff6e, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x809b9b0080, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 48 15 (.force 36 39 (.force 24 12 (.force 16 31 (.fork 20 23 28)))))))]
    [49, 61] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_108010011010000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_8010011010100,
     True.intro⟩

public theorem win_2004600010_480000000800081 : Winning 28 0x2004600010 0x480000000800081 :=
  nodePacked 39 1 false
    [(0x7b667f0f60060346, .force 16 31 (.force 48 15 (.force 36 38 (.force 24 12 (.fork 20 28 52))))),
    (0x800980009b19b828, .force 30 18 (.force 38 36 (.force 6 54 (.force 14 50 (.force 62 46 (.fork 2 10 42)))))),
    (0x10005000004400, .force 18 30 (.force 16 31 (.force 15 48 (.force 17 19 (.force 27 51 (.fork 25 24 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_880000000040081 : Winning 28 0x2004600010 0x880000000040081 :=
  nodePacked 63 1 false
    [(0x735eff5ffb1b7b4e, .force 53 5 (.fork 48 15 58)),
    (0x420008000008420, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 29 30 (.force 12 46 (.force 60 44 (.fork 3 41 43)))))))),
    (0x1000000000000, .force 23 20 (.force 53 5 (.force 3 43 (.force 60 41 (.force 61 62 (.force 49 57 (.force 25 13 (.force 27 24 (.fork 31 16 19)))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006281000_281000b0000000,
     True.intro⟩

public theorem win_2004600010_880000000800081 : Winning 28 0x2004600010 0x880000000800081 :=
  nodePacked 39 1 false
    [(0x7770ff0ef01e0f6e, .force 38 36 (.force 15 48 (.force 14 50 (.force 12 13 (.fork 51 25 27))))),
    (0x600010b017000, .force 18 30 (.force 48 15 (.force 3 33 (.force 60 41 (.force 52 56 (.fork 36 20 38)))))),
    (0x1000000008000, .force 18 30 (.force 16 31 (.force 19 17 (.force 36 38 (.force 20 52 (.fork 28 24 25)))))),
    (0x5000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 48 15 (.force 3 33 (.force 51 35 (.force 49 50 (.fork 25 13 28))))))))]
    [51, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2005680000_100010111008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2005680000_1000100010110008,
     True.intro⟩

public theorem win_2004600010_888000000000081 : Winning 28 0x2004600010 0x888000000000081 :=
  nodePacked 63 1 false
    [(0x7356ff5bfb1d7b4e, .force 53 5 (.fork 48 15 58)),
    (0x420008000008420, .force 23 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0x1000000000000, .force 30 18 (.force 23 20 (.force 3 43 (.force 60 41 (.force 15 45 (.fork 31 16 47))))))]
    [17, 23, 34] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006281000_1208100090000000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006281000_10081000b0000000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006281000_1048100090000000,
     True.intro⟩

public theorem win_2004600010_1080000000800180 : Winning 28 0x2004600010 0x1080000000800180 :=
  nodePacked 39 0 false
    [(0xee60ff0ff11f0e6f, .force 38 36 (.force 14 50 (.force 15 48 (.force 12 13 (.fork 51 25 27))))),
    (0x11e005002007000, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58))))),
    (0x1000008008000, .force 38 36 (.force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 30 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_2080000000040081 : Winning 28 0x2004600010 0x2080000000040081 :=
  nodePacked 39 1 false
    [(0xdf6fff0ffb0bff6e, .force 20 23 (.fork 36 38 52)),
    (0x900000, .force 15 48 (.force 51 27 (.force 38 36 (.force 12 25 (.fork 14 13 50))))),
    (0x10005000000000, .force 23 20 (.force 15 48 (.force 27 51 (.fork 31 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_2080000000800081 : Winning 28 0x2004600010 0x2080000000800081 :=
  nodePacked 39 1 false
    [(0xdf72ff0e71160f6e, .force 15 48 (.force 51 27 (.force 38 36 (.force 12 25 (.fork 14 13 50))))),
    (0xc00018a097000, .force 18 30 (.force 48 15 (.force 3 33 (.force 60 41 (.force 52 56 (.fork 36 20 38)))))),
    (0x1000000008000, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.force 20 24 (.fork 36 38 52)))))),
    (0x5000000000, .force 18 30 (.force 16 31 (.force 5 53 (.force 15 48 (.force 17 19 (.force 27 51 (.fork 25 24 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_2090000000040001 : Winning 28 0x2004600010 0x2090000000040001 :=
  nodePacked 38 1 false
    [(0xb0abf9fbb9b3b8a, .force 54 6 (.force 53 5 (.force 50 14 (.force 58 62 (.fork 48 15 63))))),
    (0x5404400000004044, .force 20 23 (.force 48 15 (.force 16 31 (.force 24 28 (.fork 36 12 39))))),
    (0x8020000040000420, .force 54 6 (.force 14 50 (.force 15 48 (.force 12 13 (.force 20 23 (.force 39 36 (.fork 51 25 27))))))),
    (0x8000, .force 14 50 (.force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.force 30 29 (.force 62 46 (.force 2 42 (.fork 6 10 54))))))))),
    (0x1000000000000, .force 20 23 (.force 54 6 (.force 39 36 (.force 16 31 (.force 24 28 (.force 27 25 (.force 51 15 (.force 60 57 (.force 41 3 (.force 33 45 (.force 11 56 (.force 35 44 (.fork 43 47 59))))))))))))),
    (0x40000000000000, .force 53 5 (.force 14 50 (.force 15 48 (.force 12 13 (.force 20 23 (.force 39 36 (.fork 51 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_20b0000000000001 : Winning 28 0x2004600010 0x20b0000000000001 :=
  nodePacked 54 1 false
    [(0xdd0dff5f2000ff6e, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x809b9b0080, .force 38 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0x40040000, .force 38 6 (.force 14 50 (.force 39 36 (.force 15 48 (.force 12 13 (.fork 51 25 27))))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_108000011010100,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006380000_8010011010100,
     True.intro⟩

public theorem win_2004600010_8088001000000020 : Winning 28 0x2004600010 0x8088001000000020 :=
  nodePacked 59 0 false
    [(0x7777bfcf0100efcf, .force 30 18 (.force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27))))),
    (0x40001000, .force 31 16 (.force 23 20 (.force 7 52 (.force 27 19 (.force 11 43 (.fork 15 3 48)))))),
    (0x4000ba9b0000, .force 15 48 (.force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52))))),
    (0x40000, .force 31 16 (.force 52 7 (.force 23 20 (.force 48 15 (.force 56 60 (.force 11 41 (.fork 27 19 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_8880000000000081 : Winning 28 0x2004600010 0x8880000000000081 :=
  nodePacked 51 1 false
    [(0x7346f70ef30e776e, .force 15 48 (.force 39 27 (.force 36 38 (.fork 20 23 52)))),
    (0x431085108000800, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x8000008000, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0x110000, .force 48 15 (.force 50 49 (.force 38 14 (.force 12 25 (.fork 36 24 39)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004681000_1000100010110008,
     True.intro⟩

public theorem win_2004600010_8880001000000020 : Winning 28 0x2004600010 0x8880001000000020 :=
  nodePacked 51 0 false
    [(0x7777bfcf0100efcf, .force 23 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0x40003a9b1000, .force 48 15 (.force 18 30 (.force 3 33 (.force 60 41 (.fork 52 7 56))))),
    (0xc0040000, .force 15 48 (.force 27 39 (.force 25 24 (.force 12 38 (.fork 13 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20044400000004 : Winning 28 0x2004600020 0x20044400000004 :=
  nodePacked 46 0 false
    [(0xeeceb999bb9b7753, .force 18 30 (.force 52 7 (.force 48 15 (.force 60 56 (.fork 3 33 41))))),
    (0x1111020200008888, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x40000000, .force 31 16 (.force 15 48 (.force 63 47 (.force 7 52 (.force 3 11 (.fork 23 20 43))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_200e200040_e0004001400000,
     True.intro⟩

public theorem win_2004600020_20044400000200 : Winning 28 0x2004600020 0x20044400000200 :=
  nodePacked 46 0 false
    [(0xffdfbb9b2000fddf, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x9b9b0000, .force 52 7 (.force 48 15 (.force 60 56 (.force 18 30 (.fork 3 33 41))))),
    (0x40040000, .force 31 16 (.force 15 48 (.force 63 47 (.force 7 52 (.force 3 11 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20444000000004 : Winning 28 0x2004600020 0x20444000000004 :=
  nodePacked 34 0 false
    [(0xffdfbb9b0002ffdb, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0xbb990000, .force 48 15 (.force 18 30 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x40040000, .force 16 31 (.force 48 15 (.force 0 32 (.force 52 7 (.force 60 56 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20444000000200 : Winning 28 0x2004600020 0x20444000000200 :=
  nodePacked 34 0 false
    [(0xffdfbb9b0002fddf, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0xbb990000, .force 48 15 (.force 18 30 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x40040000, .force 16 31 (.force 48 15 (.force 0 32 (.force 52 7 (.force 60 56 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_70040000000200 : Winning 28 0x2004600020 0x70040000000200 :=
  nodePacked 55 0 false
    [(0xff0ffb0ffb0ffd4f, .force 23 20 (.force 39 7 (.fork 38 4 36))),
    (0xd000900090, .force 18 30 (.force 16 31 (.force 48 15 (.force 3 33 (.force 0 32 (.force 1 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_b0040000000200 : Winning 28 0x2004600020 0xb0040000000200 :=
  nodePacked 54 0 false
    [(0xff0ffb5f0800fd5f, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x80b30b0080, .force 15 48 (.force 0 10 (.force 30 18 (.force 60 45 (.fork 20 23 40))))),
    (0x40940000, .force 48 15 (.force 38 6 (.force 50 14 (.force 51 49 (.force 62 58 (.force 60 57 (.force 61 63 (.fork 41 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_44400000018 : Winning 28 0x2004600040 0x44400000018 :=
  nodePacked 46 0 false
    [(0xf7e7bb8b0002eea7, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x81800103b181100, .force 31 16 (.force 15 48 (.force 47 63 (.force 45 44 (.fork 30 18 60))))),
    (0xc0850000, .force 53 5 (.force 48 15 (.force 63 58 (.force 29 12 (.force 25 17 (.force 13 49 (.force 61 45 (.force 60 62 (.fork 52 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000000018 : Winning 28 0x2004600040 0x444000000018 :=
  nodePacked 34 0 false
    [(0x8427000000008425, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x3bd0bb9bbb9b3b82, .force 18 30 (.force 2 50 (.force 5 53 (.force 15 48 (.fork 10 0 14))))),
    (0x4008000040044000, .force 16 31 (.force 48 15 (.force 0 32 (.force 5 53 (.force 20 23 (.force 60 40 (.fork 52 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10040000100018 : Winning 28 0x2004600040 0x10040000100018 :=
  nodePacked 36 0 false
    [(0xffaffb0ffb8fffa7, .fork 38 39 54),
    (0x4000c000000000, .force 31 16 (.force 48 15 (.force 30 18 (.force 29 28 (.force 24 12 (.fork 25 17 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10044400000008 : Winning 28 0x2004600040 0x10044400000008 :=
  nodePacked 46 0 false
    [(0xf7e7bb8b0002eea7, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x800000008980110, .force 15 48 (.force 31 16 (.force 63 47 (.force 29 12 (.fork 30 18 28))))),
    (0x80010b3011000, .force 20 23 (.force 5 53 (.force 7 4 (.force 15 48 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))),
    (0x40040000, .force 53 5 (.force 48 15 (.force 63 58 (.force 12 29 (.force 20 23 (.force 24 36 (.fork 16 28 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10444000000008 : Winning 28 0x2004600040 0x10444000000008 :=
  nodePacked 34 0 false
    [(0xffeebb890002ffa7, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0x12bb990010, .force 18 30 (.force 2 50 (.force 5 53 (.force 15 48 (.fork 10 0 14))))),
    (0x40040000, .force 16 31 (.force 20 23 (.force 28 24 (.force 48 15 (.force 0 32 (.force 17 51 (.fork 25 19 29))))))),
    (0x1000000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20044400000008 : Winning 28 0x2004600040 0x20044400000008 :=
  nodePacked 46 0 false
    [(0x8001801300008001, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x7fd63b88089a6fb6, .force 31 16 (.force 15 48 (.force 63 47 (.force 29 12 (.fork 30 18 28))))),
    (0x8000073041000, .force 20 23 (.force 48 15 (.force 16 31 (.force 0 32 (.force 60 40 (.fork 52 7 56)))))),
    (0x80010000, .force 15 48 (.force 20 23 (.force 7 52 (.force 5 4 (.force 0 10 (.force 60 40 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20444000000008 : Winning 28 0x2004600040 0x20444000000008 :=
  nodePacked 34 0 false
    [(0xf7d7bb9b0002eeb7, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x800000031900100, .force 48 15 (.force 16 31 (.force 0 32 (.force 17 51 (.fork 18 19 30))))),
    (0x8a091000, .force 7 52 (.force 5 4 (.force 15 48 (.force 18 30 (.force 2 50 (.fork 10 0 14)))))),
    (0x8000040040000, .force 48 15 (.force 20 23 (.force 16 31 (.force 0 32 (.force 60 40 (.fork 52 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10000000008428 : Winning 28 0x2004600080 0x10000000008428 :=
  nodePacked 0 1 false
    [(0x6eee7bdc7b9a7b56, .force 16 31 (.force 32 48 (.fork 42 47 63))),
    (0x80050000, .force 63 42 (.force 23 20 (.force 55 39 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 38 4 12))))))),
    (0x9101840300000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10000080000428 : Winning 28 0x2004600080 0x10000080000428 :=
  nodePacked 0 1 false
    [(0x7fee7bde7b9e7b56, .force 48 15 (.force 32 16 (.fork 42 47 63))),
    (0x1800100018000, .force 23 20 (.force 55 39 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 38 4 12))))))),
    (0x8000040000000000, .force 15 48 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.fork 38 12 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_1000400200c000 : Winning 28 0x2004600080 0x1000400200c000 :=
  nodePacked 12 0 false
    [(0x800840180010505, .force 5 53 (.force 6 4 (.force 3 9 (.force 18 30 (.force 33 48 (.fork 41 45 60)))))),
    (0x620e7b9e799e2a0a, .force 5 53 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))))),
    (0xe0000000000070, .force 20 23 (.force 16 31 (.force 28 24 (.force 60 44 (.force 0 40 (.force 32 48 (.fork 42 47 63))))))),
    (0x8501000000000000, .force 5 53 (.force 30 18 (.force 6 4 (.force 3 9 (.force 31 16 (.force 28 29 (.fork 60 41 44))))))),
    (0x1000000000000000, .force 20 23 (.force 16 31 (.force 24 28 (.force 48 36 (.force 53 5 (.force 63 58 (.fork 0 32 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10005000100008 : Winning 28 0x2004600080 0x10005000100008 :=
  nodePacked 4 0 false
    [(0xffcfff8ffb8fff07, .fork 5 6 53),
    (0x20000000000060, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 12 8 (.force 13 14 (.force 25 49 (.fork 29 17 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10020000000248 : Winning 28 0x2004600080 0x10020000000248 :=
  nodePacked 12 0 false
    [(0xfd6eed07f80f6d37, .force 48 15 (.force 36 24 (.force 39 38 (.fork 23 20 55)))),
    (0x1000000008000, .force 20 23 (.force 16 31 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x8010d801900000, .force 16 31 (.force 53 5 (.force 48 15 (.force 0 32 (.fork 63 42 58)))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601080_10020002000248,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601080_210020000000248,
     True.intro⟩

public theorem win_2004600080_10020000001048 : Winning 28 0x2004600080 0x10020000001048 :=
  nodePacked 9 0 false
    [(0xffe7fd9f0800ed37, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x80010000, .force 5 53 (.force 1 13 (.force 15 48 (.force 0 10 (.force 20 23 (.force 60 40 (.fork 30 18 45))))))),
    (0x80040739e0000, .force 48 15 (.force 53 5 (.force 63 58 (.force 16 31 (.fork 0 32 42)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
