module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600028_20040000008444 : Winning 27 0x2004600028 0x20040000008444 :=
  nodePacked 14 0 false
    [(0x6bded9ddbb9b3b93, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x9401220240040000, .force 20 23 (.force 52 7 (.force 4 36 (.fork 38 50 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600028_2004000000c440 : Winning 27 0x2004600028 0x2004000000c440 :=
  nodePacked 2 0 false
    [(0x3000020000000003, .force 7 52 (.force 23 20 (.force 31 16 (.force 19 27 (.force 43 63 (.force 35 51 (.fork 39 47 55))))))),
    (0xcfdff9dffb9f0b90, .force 1 0 (.fork 41 60 61))]
    [12, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460002c_2004000000d440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460002c_2004000000e440,
     True.intro⟩

public theorem win_2004600044_1040000041208 : Winning 27 0x2004600044 0x1040000041208 :=
  nodePacked 33 0 false
    [(0xffbafb8dfa9ba9b3, .force 38 54 (.fork 14 10 50)),
    (0x44004000004400, .force 5 53 (.fork 7 4 52))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620402_8028400008021,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620402_8020408008021,
     True.intro⟩

public theorem win_2004600044_4000000800081208 : Winning 27 0x2004600044 0x4000000800081208 :=
  nodePacked 51 0 false
    [(0xbfc7ffd7fb97ed03, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 38 54 (.fork 14 10 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600044_4008000000081208 : Winning 27 0x2004600044 0x4008000000081208 :=
  nodePacked 35 0 false
    [(0xbfc7ff97f997ed03, .force 7 52 (.fork 5 4 53)),
    (0x300000020000b0, .force 38 54 (.fork 14 10 50))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620102_2008000402001011,
     True.intro⟩

public theorem win_2004600084_4010004000018008 : Winning 27 0x2004600084 0x4010004000018008 :=
  nodePacked 42 0 false
    [(0xbb8bbb9fbb9e0b03, .force 10 58 (.force 6 14 (.fork 5 4 53))),
    (0x20000000000450, .force 18 30 (.force 34 50 (.force 0 63 (.force 17 51 (.force 25 29 (.force 49 13 (.force 33 1 (.fork 32 35 47)))))))),
    (0x400040007020, .force 23 20 (.force 39 55 (.force 10 58 (.force 47 32 (.force 43 35 (.force 41 40 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))))),
    (0x444000000000000, .force 18 30 (.force 23 20 (.force 39 55 (.force 53 5 (.force 47 32 (.force 43 35 (.force 41 40 (.force 61 1 (.force 49 57 (.force 13 25 (.fork 45 29 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600084_4010004000088008 : Winning 27 0x2004600084 0x4010004000088008 :=
  nodePacked 51 0 false
    [(0x1, .force 18 30 (.force 50 34 (.force 48 49 (.force 23 20 (.force 55 39 (.force 63 59 (.fork 53 5 58))))))),
    (0x3763fb0bb9017e62, .force 23 20 (.force 55 39 (.force 63 59 (.force 0 42 (.force 34 17 (.fork 18 30 50)))))),
    (0x8880049000900010, .force 18 30 (.force 34 50 (.force 17 0 (.force 25 29 (.force 49 13 (.force 1 33 (.force 27 24 (.force 61 41 (.fork 53 5 57))))))))),
    (0x4000402020100, .force 18 30 (.force 23 20 (.force 55 39 (.force 63 59 (.force 53 5 (.force 58 48 (.fork 42 0 10))))))),
    (0x40040000, .force 16 31 (.force 23 20 (.force 55 39 (.force 63 59 (.force 53 5 (.force 0 42 (.fork 48 32 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20046000a0_30040000808400 : Winning 27 0x20046000a0 0x30040000808400 :=
  nodePacked 38 0 false
    [(0xff0ffb9ffb1f7b0f, .fork 6 4 54),
    (0x50, .force 14 50 (.force 31 16 (.force 30 18 (.force 29 28 (.force 46 62 (.force 12 63 (.fork 25 17 51))))))),
    (0x40000000000000, .force 55 4 (.force 18 30 (.force 16 31 (.force 19 17 (.force 36 39 (.force 28 25 (.force 24 20 (.force 48 12 (.force 3 33 (.force 51 35 (.fork 50 14 49))))))))))),
    (0x80000000000000, .force 54 6 (.force 39 36 (.force 14 50 (.force 31 16 (.force 30 18 (.force 29 28 (.force 46 62 (.force 12 63 (.fork 25 17 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600102_2000000b011 : Winning 27 0x2004600102 0x2000000b011 :=
  nodePacked 14 2 false
    [(0x4044444420000444, .force 5 53 (.force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))))),
    (0x3fbbb99b9b9b0a88, .force 38 50 (.force 30 18 (.force 6 54 (.force 62 46 (.fork 2 10 42))))),
    (0x40000, .force 5 53 (.force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.force 38 50 (.force 6 54 (.force 2 10 (.fork 62 42 46)))))))))),
    (0x8000000040000000, .force 38 50 (.force 6 54 (.force 5 53 (.force 10 2 (.force 11 9 (.force 23 20 (.force 31 16 (.force 27 19 (.force 59 43 (.fork 25 24 42))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604102_2000000b031,
     True.intro⟩

public theorem win_2004600102_20000083011 : Winning 27 0x2004600102 0x20000083011 :=
  nodePacked 14 2 false
    [(0x440c004c02060444, .force 5 53 (.force 16 31 (.force 48 15 (.force 52 7 (.force 56 60 (.force 24 40 (.fork 20 23 28))))))),
    (0xbbf3e993b9918aa8, .force 18 30 (.force 50 38 (.force 2 34 (.force 42 62 (.fork 10 6 58))))),
    (0x140040000000, .force 5 53 (.force 7 52 (.force 15 48 (.force 11 3 (.force 10 9 (.force 6 2 (.fork 38 50 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600102_20010003011 : Winning 27 0x2004600102 0x20010003011 :=
  nodePacked 38 2 false
    [(0xc404440400004404, .force 15 48 (.force 16 31 (.force 54 6 (.force 30 18 (.force 60 45 (.force 51 57 (.fork 39 27 36))))))),
    (0x2bbba99b8b9b8aa8, .force 14 50 (.force 6 54 (.force 30 18 (.force 62 46 (.fork 2 10 42))))),
    (0x40000000000040, .force 18 30 (.force 48 15 (.force 14 50 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58))))))),
    (0x40000, .force 50 14 (.force 15 48 (.force 7 52 (.force 54 6 (.force 58 62 (.force 10 42 (.fork 11 3 9))))))),
    (0x60000000, .force 48 15 (.force 14 50 (.force 7 52 (.force 6 54 (.force 53 5 (.force 10 2 (.fork 58 42 63)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2806600004_88c040000080008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2806600004_808c040000080008,
     True.intro⟩

public theorem win_2004600102_20040003011 : Winning 27 0x2004600102 0x20040003011 :=
  nodePacked 14 2 false
    [(0x4460000400040444, .force 7 52 (.force 15 48 (.force 3 11 (.force 38 50 (.force 23 20 (.force 36 39 (.force 63 43 (.fork 31 16 47)))))))),
    (0x290000002900a88, .force 16 31 (.force 38 50 (.force 6 54 (.force 10 2 (.force 48 15 (.force 53 5 (.fork 58 42 63))))))),
    (0xb90afd9bb90b0020, .force 7 52 (.force 20 23 (.force 38 50 (.force 6 54 (.force 10 2 (.force 11 9 (.fork 15 3 48))))))),
    (0x8000, .force 23 20 (.force 31 16 (.force 27 19 (.force 38 50 (.force 6 54 (.force 10 2 (.force 11 9 (.force 59 43 (.fork 25 24 42))))))))),
    (0x4004000000000, .force 7 52 (.force 15 48 (.force 11 3 (.force 10 9 (.force 6 2 (.force 16 31 (.force 20 23 (.force 42 58 (.force 25 59 (.fork 24 27 28)))))))))),
    (0x1000000000000, .force 7 52 (.force 38 50 (.force 6 54 (.force 10 2 (.force 11 9 (.force 3 15 (.force 23 20 (.force 36 39 (.force 43 63 (.force 27 59 (.fork 31 16 19)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600102_20080003011 : Winning 27 0x2004600102 0x20080003011 :=
  nodePacked 38 2 false
    [(0xc404440400004404, .force 15 48 (.force 7 52 (.force 54 6 (.force 30 18 (.force 60 45 (.force 51 57 (.fork 39 27 36))))))),
    (0x3bbbb99b1b9b8aa8, .force 14 50 (.force 6 54 (.force 30 18 (.force 62 46 (.fork 2 10 42))))),
    (0x40000000000040, .force 18 30 (.force 48 15 (.force 14 50 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58))))))),
    (0x40000, .force 50 14 (.force 15 48 (.force 7 52 (.force 54 6 (.force 58 62 (.force 10 42 (.fork 11 3 9))))))),
    (0x60000000, .force 48 15 (.force 14 50 (.force 7 52 (.force 6 54 (.force 53 5 (.force 10 2 (.fork 58 42 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600102_200000000000b011 : Winning 27 0x2004600102 0x200000000000b011 :=
  nodePacked 14 2 false
    [(0x440c4444000006cc, .force 5 53 (.force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))))),
    (0x8bf39b9b99990800, .force 18 30 (.force 50 38 (.force 2 34 (.force 10 6 (.fork 42 58 62))))),
    (0x2060000, .force 16 31 (.force 20 23 (.force 24 28 (.force 52 7 (.force 56 40 (.force 60 48 (.fork 41 3 11))))))),
    (0x1000000040000000, .force 38 50 (.force 6 54 (.force 10 2 (.force 11 9 (.force 16 31 (.force 20 23 (.force 56 41 (.fork 24 28 40))))))))]
    [5, 29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604102_200000000000b031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604102_200000002000b011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604102_200020000000b011,
     True.intro⟩

public theorem win_2004600102_2000000020003011 : Winning 27 0x2004600102 0x2000000020003011 :=
  nodePacked 45 2 false
    [(0x4ffe9fdf9b9b0eec, .force 30 18 (.fork 15 48 60)),
    (0x4000, .force 15 48 (.fork 30 18 60)),
    (0x1001000040040000, .force 20 23 (.force 41 33 (.force 56 11 (.force 24 40 (.fork 16 28 31)))))]
    [15, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400082_1000000010101d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400082_1001000010001d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400082_101000000010001d,
     True.intro⟩

public theorem win_2004600102_2000004002001011 : Winning 27 0x2004600102 0x2000004002001011 :=
  nodePacked 51 2 false
    [(0xdff0ff9db9990ac4, .force 48 15 (.force 49 50 (.force 33 17 (.fork 18 3 30)))),
    (0x6000240066428, .force 7 52 (.force 15 48 (.force 39 27 (.fork 23 20 55)))),
    (0x8000, .force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.force 33 48 (.fork 41 45 60)))))),
    (0x1000000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.force 7 52 (.force 11 15 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600102_2000200000003011 : Winning 27 0x2004600102 0x2000200000003011 :=
  nodePacked 29 2 false
    [(0xdfffdfdf0b9a0eec, .force 30 18 (.fork 31 16 28)),
    (0x4000, .force 15 48 (.force 30 18 (.fork 31 16 28))),
    (0xd0050000, .force 25 17 (.force 24 27 (.force 52 7 (.force 56 40 (.fork 48 15 60)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00014_8000800000808b,
     True.intro⟩

public theorem win_2004600102_2008000000021011 : Winning 27 0x2004600102 0x2008000000021011 :=
  nodePacked 34 2 false
    [(0xcfe6fe0a00006eec, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0x10001020108000, .force 5 53 (.force 13 9 (.force 18 30 (.force 2 50 (.force 31 16 (.force 42 62 (.fork 25 49 59))))))),
    (0x10000181d98d0000, .force 5 53 (.force 7 52 (.force 9 13 (.force 11 10 (.fork 15 3 48))))),
    (0x1000000000000, .force 5 53 (.force 7 52 (.force 13 9 (.force 16 31 (.force 20 23 (.force 24 28 (.fork 25 27 49)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404600102_2008000002021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404600102_2008004000021011,
     True.intro⟩

public theorem win_2004600102_2008000002001011 : Winning 27 0x2004600102 0x2008000002001011 :=
  nodePacked 38 2 false
    [(0xddd4ff9101106ee4, .force 18 30 (.force 16 31 (.force 17 19 (.force 33 49 (.fork 48 3 15))))),
    (0x40048008, .force 6 54 (.force 5 53 (.force 9 13 (.force 14 50 (.fork 10 2 11))))),
    (0x223000ab8890000, .force 18 30 (.force 50 14 (.force 54 6 (.force 62 58 (.fork 2 34 42)))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2806600004_4008004000081048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2806600004_4008004000081208,
     True.intro⟩

public theorem win_2004600102_2008000400001011 : Winning 27 0x2004600102 0x2008000400001011 :=
  nodePacked 17 2 false
    [(0xdff7ff9b3990eeec, .force 16 31 (.fork 18 19 30)),
    (0x40c00d0000, .force 25 29 (.fork 49 13 33))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620102_2008000402001011,
     True.intro⟩

public theorem win_2004600102_2008004000001011 : Winning 27 0x2004600102 0x2008004000001011 :=
  nodePacked 25 2 false
    [(0x5ff59f9dd99dceec, .force 17 29 (.fork 49 13 33)),
    (0x8002600220002000, .force 16 31 (.force 20 23 (.fork 24 27 28)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006600014_108002000010000b,
     True.intro⟩

public theorem win_2004600204_1040000041048 : Winning 27 0x2004600204 0x1040000041048 :=
  nodePacked 33 0 false
    [(0xdfded9cdda9bcd91, .force 41 45 (.force 1 61 (.fork 5 13 53))),
    (0x2020000020002022, .force 16 31 (.force 41 45 (.force 25 57 (.force 24 27 (.fork 20 23 28))))),
    (0x220000000000, .force 5 53 (.force 13 1 (.force 16 31 (.force 20 23 (.force 25 49 (.fork 24 27 28))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204600204_1040001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204600204_1041000041048,
     True.intro⟩

public theorem win_2004600204_4000000800081048 : Winning 27 0x2004600204 0x4000000800081048 :=
  nodePacked 51 0 false
    [(0xbff0bfd0bb932db3, .force 18 30 (.force 50 34 (.fork 48 15 49))),
    (0x6400740044000, .force 7 52 (.force 23 20 (.force 39 55 (.fork 15 27 48)))),
    (0x1000000008000, .force 18 30 (.force 16 31 (.force 34 50 (.force 17 0 (.force 5 53 (.force 13 1 (.fork 25 29 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600204_4008000000081048 : Winning 27 0x2004600204 0x4008000000081048 :=
  nodePacked 35 0 false
    [(0x3f06f70770076503, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))),
    (0x80b00890011008b0, .force 18 30 (.force 16 31 (.force 34 50 (.force 32 33 (.fork 48 0 15))))),
    (0x8000, .force 18 30 (.force 16 31 (.force 50 34 (.force 7 52 (.force 23 20 (.force 39 55 (.fork 38 14 36))))))),
    (0x41000088800000, .force 18 30 (.force 50 34 (.force 5 53 (.force 1 13 (.force 52 7 (.force 41 61 (.fork 38 14 44)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2404600102_2008004000021011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2404600102_2008000002021011,
     True.intro⟩

public theorem win_2004600300_a00070002000000 : Winning 27 0x2004600300 0xa00070002000000 :=
  nodePacked 43 0 false
    [(0x20000000000021, .force 7 52 (.force 11 10 (.fork 15 3 48))),
    (0xf0def0dff99f70de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008c00, .force 7 52 (.force 5 53 (.force 6 4 (.force 3 12 (.fork 23 20 63)))))]
    [56, 58] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_12c04600000_de4000000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_12c04600000_7e4000000000,
     True.intro⟩

public theorem win_2004600300_a000e0002000000 : Winning 27 0x2004600300 0xa000e0002000000 :=
  nodePacked 40 0 false
    [(0xe4eef0dff09f747f, .force 56 24 (.force 48 15 (.fork 52 7 60))),
    (0x1011000000008080, .force 16 31 (.force 20 23 (.fork 24 28 56))),
    (0x9000000, .force 11 10 (.force 7 52 (.fork 15 3 48)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406200044_4040444000404000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406200044_4044444000400000,
     True.intro⟩

public theorem win_2004600300_b00060002000000 : Winning 27 0x2004600300 0xb00060002000000 :=
  nodePacked 58 0 false
    [(0x70def0dff99f7cdf, .force 48 15 (.fork 53 5 63)),
    (0x8020000000000020, .force 15 48 (.force 11 10 (.fork 7 3 52))),
    (0x1000000008000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1600c400100_8000e0002000a00,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1600c400100_a000e0002000800,
     True.intro⟩

public theorem win_2004600300_e00060002000000 : Winning 27 0x2004600300 0xe00060002000000 :=
  nodePacked 56 0 false
    [(0xe0eef0dff99f7c7f, .force 48 15 (.fork 52 7 60)),
    (0x1011000000008080, .force 16 31 (.force 20 23 (.fork 24 28 40))),
    (0x80000000000, .force 40 24 (.force 48 15 (.fork 52 7 60)))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6002244004_4000440044400400,
     True.intro⟩

public theorem win_2004600402_8020000028021 : Winning 27 0x2004600402 0x8020000028021 :=
  nodePacked 34 2 false
    [(0x4044000040040004, .force 7 52 (.force 42 58 (.force 38 46 (.force 39 36 (.fork 23 20 55))))),
    (0xbbb3f95bb3997bd8, .force 42 58 (.force 2 62 (.fork 18 30 50))),
    (0x400040000000000, .force 18 30 (.force 50 2 (.force 7 52 (.force 23 20 (.force 38 14 (.fork 39 36 55))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2204600204_1041000041048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2204600204_1040001041048,
     True.intro⟩

public theorem win_2004600402_8020008008021 : Winning 27 0x2004600402 0x8020008008021 :=
  nodePacked 39 2 false
    [(0xff67fd5bf30d7b5c, .force 7 52 (.fork 23 20 55)),
    (0x90000000900080, .force 38 36 (.force 14 50 (.fork 6 2 54)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2205600004_1041000041048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2205600004_1041000041208,
     True.intro⟩

public theorem win_2004600402_8020400008021 : Winning 27 0x2004600402 0x8020400008021 :=
  nodePacked 17 2 false
    [(0xfff5fd59d19d5bdc, .force 25 29 (.fork 49 13 33)),
    (0x2000222002000, .force 18 30 (.fork 16 19 31))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620402_8020408008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620402_8028400008021,
     True.intro⟩

public theorem win_2004600402_8028000008021 : Winning 27 0x2004600402 0x8028000008021 :=
  nodePacked 27 2 false
    [(0xeff7fc5b73047bdc, .force 23 20 (.fork 31 16 19)),
    (0x1000010080990000, .force 25 24 (.force 17 29 (.fork 49 13 33)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600402_8028000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600402_8028400008021,
     True.intro⟩

public theorem win_2004601002_10024002000201 : Winning 27 0x2004601002 0x10024002000201 :=
  nodePacked 57 2 false
    [(0xfdeeed87680e69dc, .force 48 15 (.force 24 36 (.force 20 23 (.fork 16 28 31)))),
    (0x420, .force 20 23 (.force 16 31 (.force 24 28 (.fork 48 15 36)))),
    (0x1000000008000, .force 16 31 (.force 18 30 (.force 17 19 (.force 49 33 (.fork 53 5 61))))),
    (0x1091910000, .force 18 30 (.force 53 5 (.force 49 61 (.force 33 17 (.fork 48 3 15)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6024480001_800040002224008,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6024480001_40002224108,
     True.intro⟩

public theorem win_2004601002_10024802000001 : Winning 27 0x2004601002 0x10024802000001 :=
  nodePacked 44 2 false
    [(0xedefed976006edfc, .force 16 31 (.force 20 23 (.fork 28 24 60))),
    (0x1000000099990000, .force 5 53 (.force 9 13 (.force 3 6 (.force 18 30 (.fork 48 15 33)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806200018_2124000400041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806200018_42124000400001,
     True.intro⟩

public theorem win_2004601002_10124002000001 : Winning 27 0x2004601002 0x10124002000001 :=
  nodePacked 35 2 false
    [(0xfdeeed8700066dfc, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x1000040008000, .force 5 53 (.force 9 13 (.force 3 6 (.force 19 51 (.force 23 20 (.fork 31 16 27)))))),
    (0x10b9990000, .force 5 53 (.force 9 13 (.force 3 6 (.force 18 30 (.fork 48 15 33)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804601002_10124002000201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804601002_210124002000001,
     True.intro⟩

public theorem win_2004601002_210024002000001 : Winning 27 0x2004601002 0x210024002000001 :=
  nodePacked 9 2 false
    [(0xfdcfed97f99fcddc, .fork 5 13 53),
    (0x20000000002020, .force 3 6 (.force 18 30 (.fork 48 15 33)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601202_210024802000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601202_210124002000001,
     True.intro⟩

public theorem win_2004601002_2000000020002111 : Winning 27 0x2004601002 0x2000000020002111 :=
  nodePacked 45 2 false
    [(0xcffedfdf9b9b4eec, .force 30 18 (.fork 15 48 60)),
    (0x1000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x1000000040040000, .force 20 23 (.force 48 15 (.force 24 36 (.fork 16 28 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601002_2000040002000111 : Winning 27 0x2004601002 0x2000040002000111 :=
  nodePacked 59 2 false
    [(0xd7defbdef99e0ccc, .force 15 48 (.force 13 14 (.fork 5 9 53))),
    (0x20000100006220, .force 20 23 (.force 16 31 (.force 24 28 (.fork 48 15 36)))),
    (0x1000000018000, .force 23 20 (.force 5 53 (.force 9 13 (.force 3 6 (.force 63 43 (.force 55 51 (.fork 7 39 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601002_2000200000002111 : Winning 27 0x2004601002 0x2000200000002111 :=
  nodePacked 29 2 false
    [(0xdfffdfdf0b9aceec, .force 30 18 (.fork 31 16 28)),
    (0xd0050000, .force 25 17 (.force 24 27 (.fork 48 15 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601002_2008000000020111 : Winning 27 0x2004601002 0x2008000000020111 :=
  nodePacked 34 2 false
    [(0xddd4ffdbfb9d00cc, .force 5 53 (.force 13 9 (.fork 15 14 48))),
    (0x222000000006e20, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x1000000008000, .force 5 53 (.force 7 52 (.force 9 13 (.force 6 3 (.force 18 30 (.force 50 2 (.fork 38 14 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601002_2008000400000111 : Winning 27 0x2004601002 0x2008000400000111 :=
  nodePacked 17 2 false
    [(0xdff7ffdb3b90eeec, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 25 29 (.fork 49 13 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601002_2800000002000111 : Winning 27 0x2004601002 0x2800000002000111 :=
  nodePacked 42 2 false
    [(0xd7defbdef99e0ccc, .force 15 48 (.force 13 14 (.fork 5 9 53))),
    (0x20000100006220, .force 20 23 (.force 16 31 (.force 24 28 (.fork 48 15 36)))),
    (0x1000000018000, .force 10 58 (.force 2 62 (.force 14 6 (.force 18 30 (.fork 50 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_800400b008000 : Winning 27 0x2004601010 0x800400b008000 :=
  nodePacked 39 0 false
    [(0xffc7ff1ff09f6f0f, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 16 31 (.force 0 8 (.force 32 48 (.fork 42 47 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_d004002000080 : Winning 27 0x2004601010 0xd004002000080 :=
  nodePacked 49 0 false
    [(0x800048000000101, .force 16 31 (.force 18 30 (.force 17 19 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))),
    (0x73d0fb1ff19f6246, .force 0 8 (.force 5 53 (.force 10 15 (.fork 42 58 63)))),
    (0x8420000008008c28, .force 20 23 (.force 0 8 (.force 60 40 (.force 28 44 (.fork 16 24 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_d004002004000 : Winning 27 0x2004601010 0xd004002004000 :=
  nodePacked 49 0 false
    [(0xffe0ff8ff90faf6f, .force 20 23 (.fork 52 7 36)),
    (0x10001000900080, .force 0 8 (.force 5 53 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601080_10020002000248 : Winning 27 0x2004601080 0x10020002000248 :=
  nodePacked 57 0 false
    [(0xedeecd9509906d37, .force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.fork 15 45 48))))),
    (0x104800008000, .force 30 18 (.force 31 16 (.force 29 28 (.force 63 46 (.force 53 5 (.force 61 49 (.force 62 60 (.fork 42 0 2)))))))),
    (0x10012002f00f0000, .force 23 20 (.force 55 39 (.force 4 38 (.force 5 53 (.force 0 8 (.force 10 15 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601080_210020000000248 : Winning 27 0x2004601080 0x210020000000248 :=
  nodePacked 25 0 false
    [(0xfdeefdcff09f6d37, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 16 31 (.force 17 29 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004602002_2022200020000001 : Winning 27 0x2004602002 0x2022200020000001 :=
  nodePacked 57 2 false
    [(0xdddddfdf0000dffc, .force 20 23 (.force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0xd99f0000, .force 52 7 (.force 9 5 (.force 41 25 (.force 60 3 (.fork 56 11 48))))),
    (0x2000000, .force 5 9 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604004_4044400040000002 : Winning 27 0x2004604004 0x4044400040000002 :=
  nodePacked 58 0 false
    [(0xbbbbbbdfbb9fbbb9, .fork 10 6 42),
    (0x40000000440, .force 48 15 (.fork 53 5 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604004_4044400040000008 : Winning 27 0x2004604004 0x4044400040000008 :=
  nodePacked 58 0 false
    [(0xbbbbbbdfbb9fbbb3, .fork 10 6 42),
    (0x40000000440, .force 53 5 (.fork 48 15 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604004_4404400040000002 : Winning 27 0x2004604004 0x4404400040000002 :=
  nodePacked 54 0 false
    [(0xbbbbbf9fbb9fbbb9, .fork 6 10 38),
    (0x4000000440, .force 52 7 (.fork 53 5 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604004_4404400040000008 : Winning 27 0x2004604004 0x4404400040000008 :=
  nodePacked 54 0 false
    [(0xbbbbbf9fbb9fbbb3, .fork 6 10 38),
    (0x4000000440, .force 53 5 (.fork 52 7 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004608002_9020000010021 : Winning 27 0x2004608002 0x9020000010021 :=
  nodePacked 32 2 false
    [(0x6ee070da7b0c7754, .force 7 52 (.force 3 11 (.force 47 42 (.force 63 31 (.fork 23 20 43))))),
    (0x8, .force 18 30 (.force 42 47 (.force 10 58 (.force 2 62 (.force 14 6 (.fork 50 34 38)))))),
    (0x9110090080900880, .force 30 18 (.force 42 47 (.force 58 10 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))),
    (0x800000000000, .force 7 52 (.force 23 20 (.force 30 18 (.force 39 55 (.force 36 38 (.force 44 40 (.force 60 45 (.force 28 12 (.force 25 19 (.force 17 29 (.fork 49 13 33)))))))))))]
    [17, 34, 42, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104608002_9020000030021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104608002_9020400010021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104608002_9060000010021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104608002_b020000010021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104608002_d020000010021,
     True.intro⟩

public theorem win_2004608002_9020000020021 : Winning 27 0x2004608002 0x9020000020021 :=
  nodePacked 34 2 false
    [(0x66e070ca730c7744, .force 7 52 (.force 3 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))),
    (0x99008d0088000808, .force 20 23 (.force 18 30 (.force 50 2 (.force 38 14 (.force 36 39 (.fork 4 52 55)))))),
    (0x1000900010, .force 7 52 (.force 3 11 (.force 18 30 (.force 50 2 (.force 38 14 (.force 6 54 (.force 12 9 (.force 46 42 (.force 63 29 (.fork 31 16 47)))))))))),
    (0x10000100000080, .force 16 31 (.force 18 30 (.force 20 23 (.force 50 2 (.force 14 38 (.force 13 12 (.force 25 49 (.fork 24 27 28))))))))]
    [16, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404608002_9020000030021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404608002_b020000020021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404608002_d020000020021,
     True.intro⟩

public theorem win_2004608002_9020000800021 : Winning 27 0x2004608002 0x9020000800021 :=
  nodePacked 17 2 false
    [(0xfff0fddf33107fdc, .force 16 31 (.fork 18 19 30)),
    (0xc80c0000, .force 25 29 (.fork 49 13 33)),
    (0x4000000000000, .force 49 33 (.fork 25 13 29))]
    [16, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004628002_9020000810021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004628002_b020000800021,
     True.intro⟩

public theorem win_2004608002_9020400000021 : Winning 27 0x2004608002 0x9020400000021 :=
  nodePacked 17 2 false
    [(0xfff0fddb3b907fdc, .force 16 31 (.fork 18 19 30)),
    (0xc00c0000, .force 25 29 (.fork 49 13 33)),
    (0x4000000000000, .force 49 33 (.fork 25 13 29))]
    [16, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004628002_9020400010021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004628002_b020400000021,
     True.intro⟩

public theorem win_2004608002_b020000000021 : Winning 27 0x2004608002 0xb020000000021 :=
  nodePacked 50 2 false
    [(0xff60fd0afb0c3f4c, .force 20 23 (.force 38 14 (.force 36 39 (.fork 4 52 55)))),
    (0x9000c100004090, .force 16 31 (.force 20 23 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x1000900000, .force 18 30 (.force 38 14 (.force 54 6 (.force 62 58 (.fork 2 34 42)))))]
    [16, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6102281000_b041800000008,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6102281000_9041a00000008,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6102281000_9041800040008,
     True.intro⟩

public theorem win_2004608002_d020000000021 : Winning 27 0x2004608002 0xd020000000021 :=
  nodePacked 49 2 false
    [(0xfff0fddcd9985fd4, .force 17 33 (.fork 25 13 29)),
    (0x122002008, .force 16 31 (.force 17 33 (.fork 18 19 30))),
    (0x40000, .force 16 31 (.force 25 13 (.force 19 28 (.fork 17 29 33)))),
    (0x200000000, .force 16 31 (.force 25 13 (.force 19 28 (.fork 17 18 29))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014418000_1011000142000001,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014418000_1001000142100001,
     True.intro⟩

public theorem win_2004608004_1044010040008 : Winning 27 0x2004608004 0x1044010040008 :=
  nodePacked 33 0 false
    [(0x95d00010001044d1, .force 41 45 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x6a0ebb89eb8b3b02, .force 5 53 (.force 7 52 (.force 6 4 (.fork 10 0 14)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 31 16 19))))),
    (0x20000000000000, .force 41 45 (.force 1 61 (.force 7 52 (.force 49 17 (.force 13 25 (.force 5 9 (.force 6 4 (.fork 10 0 14))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204608004_1044410040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204608004_1444010040008,
     True.intro⟩

public theorem win_2004608004_1044080040008 : Winning 27 0x2004608004 0x1044080040008 :=
  nodePacked 33 0 false
    [(0x95d00010001044d1, .force 41 45 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x6a0ebb897b8b3b02, .force 5 53 (.force 7 52 (.force 6 4 (.fork 10 0 14)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.force 25 24 (.force 49 13 (.fork 17 1 29))))))),
    (0x20000000000000, .force 41 45 (.force 1 61 (.force 49 17 (.force 13 25 (.force 5 9 (.force 10 0 (.fork 14 6 12)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204608004_1044480040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204608004_1444080040008,
     True.intro⟩

public theorem win_2004614000_280008200a000 : Winning 27 0x2004614000 0x280008200a000 :=
  nodePacked 63 0 false
    [(0x4400040000000445, .force 23 20 (.force 7 52 (.force 38 50 (.fork 55 4 39)))),
    (0x3bfd7bdf799e1bba, .force 42 0 (.force 10 58 (.fork 2 6 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004614000_800200008200a000 : Winning 27 0x2004614000 0x800200008200a000 :=
  nodePacked 47 0 false
    [(0x3ffd3bde399a1ffb, .force 30 18 (.force 42 32 (.fork 62 2 46))),
    (0x4000440140040004, .force 23 20 (.force 7 52 (.force 38 50 (.fork 39 36 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004680100_80004000a020800 : Winning 27 0x2004680100 0x80004000a020800 :=
  nodePacked 43 0 false
    [(0x7776f3ddb10176f7, .force 18 30 (.force 23 20 (.force 3 63 (.fork 48 15 33)))),
    (0x8009000240048008, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x80000000900000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004680100_8000c000a020000 : Winning 27 0x2004680100 0x8000c000a020000 :=
  nodePacked 11 0 false
    [(0xf7eef0dff1957677, .force 7 52 (.fork 15 3 48)),
    (0x11010000008088, .force 41 56 (.force 1 61 (.force 9 10 (.fork 5 13 53))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004680900_8000e000a020000,
     True.intro⟩

end TicTacToe.Qubic
