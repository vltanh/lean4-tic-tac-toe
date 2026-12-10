module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_587640100_8010000480b1801 : Winning 23 0x587640100 0x8010000480b1801 :=
  nodePacked 43 1 false
    [(0xa0eaf0fa3090e6fa, .force 40 56 (.force 42 41 (.fork 2 50 62))),
    (0x4714060000000004, .force 23 20 (.force 35 33 (.force 47 39 (.fork 63 3 15)))),
    (0x1000010000000000, .force 35 33 (.force 2 50 (.force 47 39 (.fork 42 37 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_587640100_8010800480b1001 : Winning 23 0x587640100 0x8010800480b1001 :=
  nodePacked 11 1 false
    [(0xf6fef4fa3090e6fe, .fork 56 40 41),
    (0x100030000000000, .force 2 50 (.force 10 9 (.fork 42 58 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60240481b_184024004250004 : Winning 23 0x60240481b 0x184024004250004 :=
  nodePacked 31 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0x2000000020000, .force 19 28 (.fork 35 32 51)),
    (0x8100000000000, .force 35 32 (.force 15 7 (.fork 12 8 13)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420218d_8120421024a0002,
     True.intro⟩

public theorem win_60240481b_184024084240004 : Winning 23 0x60240481b 0x184024084240004 :=
  nodePacked 16 5 false
    [(0xfe73fdb07990b7e0, .force 35 32 (.fork 51 17 19)),
    (0x80001000a0000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024884240004,
     True.intro⟩

public theorem win_60240481b_184024804240004 : Winning 23 0x60240481b 0x184024804240004 :=
  nodePacked 44 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 12 8 (.fork 15 7 13))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802405813_2104124005210100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802405813_2104124085200100,
     True.intro⟩

public theorem win_60241401b_84024004260804 : Winning 23 0x60241401b 0x84024004260804 :=
  nodePacked 56 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020185_8120424024d0000,
     True.intro⟩

public theorem win_60241401b_840240042c0804 : Winning 23 0x60241401b 0x840240042c0804 :=
  nodePacked 56 5 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020185_8160420024d0000,
     True.intro⟩

public theorem win_60241401b_84024014240804 : Winning 23 0x60241401b 0x84024014240804 :=
  nodePacked 56 5 false
    [(0xfe71fdb0e998b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020185_8120420024d4000,
     True.intro⟩

public theorem win_60241401b_84024084240804 : Winning 23 0x60241401b 0x84024084240804 :=
  nodePacked 56 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 8 12 (.force 28 19 (.fork 24 20 40))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1004314020185_48120420024d0000,
     True.intro⟩

public theorem win_60241401b_84024804260004 : Winning 23 0x60241401b 0x84024804260004 :=
  nodePacked 44 5 false
    [(0xb360, .force 28 19 (.force 20 24 (.force 40 60 (.fork 32 36 48)))),
    (0xfe7bedb1f9980480, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2100124005304100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2104124005300100,
     True.intro⟩

public theorem win_60241401b_840248042c0004 : Winning 23 0x60241401b 0x840248042c0004 :=
  nodePacked 44 5 false
    [(0xfe71edb1f990b7e0, .fork 17 49 51),
    (0xa000000020000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2100124015204100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2104124015200100,
     True.intro⟩

public theorem win_60241401b_84024814240004 : Winning 23 0x60241401b 0x84024814240004 :=
  nodePacked 44 5 false
    [(0xfe71edb1e998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2100124005284100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2104124005280100,
     True.intro⟩

public theorem win_60241401b_84024884240004 : Winning 23 0x60241401b 0x84024884240004 :=
  nodePacked 44 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 12 8 (.fork 28 19 60))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2100124085204100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411813_2104124085200100,
     True.intro⟩

public theorem win_60241401b_184024004260004 : Winning 23 0x60241401b 0x184024004260004 :=
  nodePacked 11 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024804260004,
     True.intro⟩

public theorem win_60241401b_1840240042c0004 : Winning 23 0x60241401b 0x1840240042c0004 :=
  nodePacked 11 5 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_1840248042c0004,
     True.intro⟩

public theorem win_60241401b_184024014240004 : Winning 23 0x60241401b 0x184024014240004 :=
  nodePacked 11 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 51 17 19)),
    (0x80001000a0000, .force 12 8 (.fork 15 7 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024814240004,
     True.intro⟩

public theorem win_60241401b_184024084240004 : Winning 23 0x60241401b 0x184024084240004 :=
  nodePacked 11 5 false
    [(0xfe73fdb07990b7e0, .force 35 32 (.fork 51 17 19)),
    (0x80001000a0000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024884240004,
     True.intro⟩

public theorem win_60241480b_104024004260014 : Winning 23 0x60241480b 0x104024004260014 :=
  nodePacked 55 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200411020068d_842002482162,
     True.intro⟩

public theorem win_60241480b_1040240042c0014 : Winning 23 0x60241480b 0x1040240042c0014 :=
  nodePacked 55 5 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200411020068d_842002482132,
     True.intro⟩

public theorem win_60241480b_104024014240014 : Winning 23 0x60241480b 0x104024014240014 :=
  nodePacked 55 5 false
    [(0xfe71fdb0e998b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.force 5 10 (.fork 13 9 12)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200411020068d_80842002482122,
     True.intro⟩

public theorem win_60241480b_104024084240014 : Winning 23 0x60241480b 0x104024084240014 :=
  nodePacked 55 5 false
    [(0xfe73fdb06992b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.force 5 10 (.fork 13 9 12)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200411020068d_10842002482122,
     True.intro⟩

public theorem win_60241480b_104024804260004 : Winning 23 0x60241480b 0x104024804260004 :=
  nodePacked 44 4 false
    [(0xb6a0, .force 28 19 (.force 20 24 (.force 40 60 (.fork 32 36 48)))),
    (0xfe7bedb1f9980140, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_104124005300102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_2104124005300100,
     True.intro⟩

public theorem win_60241480b_1040248042c0004 : Winning 23 0x60241480b 0x1040248042c0004 :=
  nodePacked 44 4 false
    [(0xfe71edb1f990b7e0, .fork 17 49 51),
    (0xa000000020000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_104124015200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_2104124015200100,
     True.intro⟩

public theorem win_60241480b_104024814240004 : Winning 23 0x60241480b 0x104024814240004 :=
  nodePacked 44 4 false
    [(0xfe71edb1e998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_104124005280102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_2104124005280100,
     True.intro⟩

public theorem win_60241480b_104024884240004 : Winning 23 0x60241480b 0x104024884240004 :=
  nodePacked 44 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 15 7 (.force 12 13 (.fork 28 19 60)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_104124085200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802415811_2104124085200100,
     True.intro⟩

public theorem win_60241480b_184024004260004 : Winning 23 0x60241480b 0x184024004260004 :=
  nodePacked 4 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024804260004,
     True.intro⟩

public theorem win_60241480b_1840240042c0004 : Winning 23 0x60241480b 0x1840240042c0004 :=
  nodePacked 4 5 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_1840248042c0004,
     True.intro⟩

public theorem win_60241480b_184024014240004 : Winning 23 0x60241480b 0x184024014240004 :=
  nodePacked 4 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 51 17 19)),
    (0x80001000a0000, .force 12 8 (.fork 15 7 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024814240004,
     True.intro⟩

public theorem win_60241480b_184024084240004 : Winning 23 0x60241480b 0x184024084240004 :=
  nodePacked 4 5 false
    [(0xfe73fdb07990b7e0, .force 35 32 (.fork 51 17 19)),
    (0x80001000a0000, .force 15 7 (.fork 12 8 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241481b_184024884240004,
     True.intro⟩

public theorem win_60241c00b_4024104260014 : Winning 23 0x60241c00b 0x4024104260014 :=
  nodePacked 55 5 false
    [(0x420, .force 28 19 (.force 20 24 (.force 60 40 (.force 30 45 (.force 29 31 (.force 46 62 (.fork 12 13 44))))))),
    (0xc0, .force 5 10 (.fork 13 9 12)),
    (0xff7bedb0f9980100, .force 11 7 (.force 13 12 (.fork 5 9 10))),
    (0x200, .force 5 10 (.force 13 12 (.force 37 49 (.fork 7 11 52)))),
    (0x1000, .force 5 10 (.force 13 9 (.force 37 49 (.fork 7 11 52)))),
    (0x2000, .force 28 19 (.force 20 24 (.force 60 40 (.force 30 45 (.force 29 31 (.force 46 62 (.fork 12 44 63)))))))]
    [11, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c090720408_1048000028898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c090720408_1008000068898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c090720408_1008200028898021,
     True.intro⟩

public theorem win_60241c00b_4024104260804 : Winning 23 0x60241c00b 0x4024104260804 :=
  nodePacked 56 4 false
    [(0x1620, .force 28 19 (.force 20 24 (.force 60 40 (.force 30 45 (.force 62 46 (.force 31 29 (.fork 63 47 61))))))),
    (0xfe7bedb0f99801c0, .force 13 12 (.fork 5 9 10)),
    (0x2000, .force 28 19 (.force 20 24 (.force 60 40 (.force 30 45 (.force 46 62 (.force 29 31 (.fork 12 44 63)))))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10404c4581020_1048000010878401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10404c4581020_1008000018878401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10404c4581020_1008008010878401,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_10404c4581020_1208000010878401,
     True.intro⟩

public theorem win_60241c00b_4024904260004 : Winning 23 0x60241c00b 0x4024904260004 :=
  nodePacked 44 4 false
    [(0xee7becb0e88027e0, .force 28 19 (.force 20 24 (.fork 60 12 40))),
    (0x1000, .force 5 10 (.force 13 9 (.force 37 49 (.fork 7 11 52)))),
    (0x1100010011180000, .force 11 7 (.force 13 12 (.fork 5 9 10)))]
    [4, 11, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802419811_100124105300102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802419811_100124105304100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802419811_2100124105300100,
     True.intro⟩

public theorem win_60241c00b_4124104260004 : Winning 23 0x60241c00b 0x4124104260004 :=
  nodePacked 35 4 false
    [(0xfe73eca0e99037e0, .fork 19 28 51),
    (0x108000010080000, .force 11 7 (.force 5 10 (.fork 13 9 12)))]
    [4, 11, 36, 40, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_70428300d_2842802460082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_70428300d_2842802460102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_70428300d_284a802460002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_70428300d_28c2802460002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_70428300d_12842802460002,
     True.intro⟩

public theorem win_60241c00b_84024104260004 : Winning 23 0x60241c00b 0x84024104260004 :=
  nodePacked 4 5 false
    [(0xfe7bedb0f99806e0, .fork 12 8 13),
    (0x3100, .force 5 10 (.fork 7 6 11)),
    (0x100000000000000, .force 11 7 (.fork 12 8 13))]
    [11, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c01b_84024104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c01b_84024904260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c01b_84124104260004,
     True.intro⟩

public theorem win_60270900a_1048222010820001 : Winning 23 0x60270900a 0x1048222010820001 :=
  nodePacked 57 2 false
    [(0xedb7ddd9ed0d0d94, .force 13 14 (.fork 9 5 6)),
    (0x6260, .force 48 18 (.force 11 7 (.force 24 36 (.force 27 26 (.force 59 43 (.force 56 58 (.fork 8 40 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60270900a_1208222010820001 : Winning 23 0x60270900a 0x1208222010820001 :=
  nodePacked 54 2 false
    [(0xedb7dd99ed0d6db4, .fork 6 9 38),
    (0x4000000240, .force 18 48 (.force 50 2 (.force 30 26 (.force 14 13 (.fork 62 46 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61420208d_120420024a0102 : Winning 23 0x61420208d 0x120420024a0102 :=
  nodePacked 59 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x1000000040000, .force 16 31 (.force 15 11 (.force 10 5 (.fork 14 6 12)))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208801420818c_480084200a482800,
     True.intro⟩

public theorem win_61420208d_120421024a0002 : Winning 23 0x61420208d 0x120421024a0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x5000000040000, .force 16 31 (.force 15 11 (.force 10 5 (.fork 14 6 12))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882401813_2100124005214100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882401813_2104124005210100,
     True.intro⟩

public theorem win_61420208d_8120420024a0002 : Winning 23 0x61420208d 0x8120420024a0002 :=
  nodePacked 8 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x4000000040000, .force 16 31 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 12 4 (.fork 15 11 14)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420218d_8120421024a0002,
     True.intro⟩

public theorem win_61420210d_8020420024a0082 : Winning 23 0x61420210d 0x8020420024a0082 :=
  nodePacked 52 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x1000000040000, .force 16 31 (.force 20 24 (.fork 4 12 36))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1014101282085_4012042012510100,
     True.intro⟩

public theorem win_61420210d_8020421024a0002 : Winning 23 0x61420210d 0x8020421024a0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x5000000040000, .force 16 31 (.force 12 4 (.force 14 15 (.fork 6 9 10))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882405811_104124005210102,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882405811_2104124005210100,
     True.intro⟩

public theorem win_61420210d_8120420024a0002 : Winning 23 0x61420210d 0x8120420024a0002 :=
  nodePacked 7 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x4000000040000, .force 16 31 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 12 4 (.fork 15 11 14)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420218d_8120421024a0002,
     True.intro⟩

public theorem win_61430010d_8020400824a2002 : Winning 23 0x61430010d 0x8020400824a2002 :=
  nodePacked 37 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [5, 23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430010d_8020400824a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430010d_802040082ca2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430010d_80204008a4a2002,
     True.intro⟩

public theorem win_61430010d_802040082ca0002 : Winning 23 0x61430010d 0x802040082ca0002 :=
  nodePacked 27 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30010d_802040082ca2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30010d_802042082ca0002,
     True.intro⟩

public theorem win_61430010d_80204008a4a0002 : Winning 23 0x61430010d 0x80204008a4a0002 :=
  nodePacked 23 4 false
    [(0xf7f8f3d96101d6f0, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [13, 37, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0010d_80204008a4a2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0010d_80204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0010d_8020c008a4a0002,
     True.intro⟩

public theorem win_61430010d_8020420824a0002 : Winning 23 0x61430010d 0x8020420824a0002 :=
  nodePacked 13 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 23, 27, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_8020420824a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_802042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_80204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_8020421824a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_8120420824a0002,
     True.intro⟩

public theorem win_61430200d_20420824a0082 : Winning 23 0x61430200d 0x20420824a0082 :=
  nodePacked 52 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x4000000040000, .force 16 24 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 40 60 (.fork 36 4 44)))]
    [8, 23, 27, 32, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100849070040c_10480002088a8021,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100849070040c_10080002088a8023,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100849070040c_100a0002088a8021,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100849070040c_10080002488a8021,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100849070040c_12080002088a8021,
     True.intro⟩

public theorem win_61430200d_20420824a0102 : Winning 23 0x61430200d 0x20420824a0102 :=
  nodePacked 59 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x4000000040000, .force 16 24 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 14 10 15)))))]
    [7, 23, 27, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054208188_80004200a492804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054208188_80004200a4d2800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054208188_80004200a4b2800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054208188_80084200a492800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054208188_480004200a492800,
     True.intro⟩

public theorem win_61430200d_2042082ca0002 : Winning 23 0x61430200d 0x2042082ca0002 :=
  nodePacked 27 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 14 10 15))))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 8, 32, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_2042082ca0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_2042082ca0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_2042182ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_12042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_802042082ca0002,
     True.intro⟩

public theorem win_61430200d_204208a4a0002 : Winning 23 0x61430200d 0x204208a4a0002 :=
  nodePacked 23 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 14 10 15))))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 8, 32, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_204208a4a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_204208a4a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_204218a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_1204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_80204208a4a0002,
     True.intro⟩

public theorem win_61430200d_20421824a0002 : Winning 23 0x61430200d 0x20421824a0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x40000, .force 16 24 (.force 60 40 (.force 44 12 (.force 45 46 (.force 15 30 (.force 10 5 (.force 14 6 (.force 38 50 (.force 41 35 (.fork 11 7 56)))))))))),
    (0x1000000000000, .force 16 24 (.force 50 18 (.force 14 38 (.force 6 10 (.fork 12 9 15))))),
    (0x4000000000000, .force 60 40 (.force 44 12 (.force 45 46 (.force 15 30 (.force 7 11 (.force 5 10 (.force 4 6 (.force 52 36 (.fork 48 18 56)))))))))]
    [7, 8, 23, 27, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2401811_100124005290102,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2401811_100124005294100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2401811_1001240052b0100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2401811_1001240052d0100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2401811_2100124005290100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2401811_104124005290100,
     True.intro⟩

public theorem win_61430200d_120420824a0002 : Winning 23 0x61430200d 0x120420824a0002 :=
  nodePacked 7 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 15 11 (.force 10 5 (.fork 14 6 12)))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [8, 23, 27, 32, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430208d_120420824a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430208d_12042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430208d_1204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430208d_120421824a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430208d_8120420824a0002,
     True.intro⟩

public theorem win_61430200d_8020420824a0002 : Winning 23 0x61430200d 0x8020420824a0002 :=
  nodePacked 8 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 23, 27, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_8020420824a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_802042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_80204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_8020421824a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430210d_8120420824a0002,
     True.intro⟩

public theorem win_614b0000d_204008a4a0102 : Winning 23 0x614b0000d 0x204008a4a0102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x4000000040000, .force 16 24 (.fork 32 35 48)),
    (0x1000000000000, .force 50 18 (.force 16 24 (.force 38 14 (.force 55 4 (.fork 63 43 51)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054248088_80000200a4b2900,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2088054248088_80004200a4b2800,
     True.intro⟩

public theorem win_614b0000d_204008a4a2002 : Winning 23 0x614b0000d 0x204008a4a2002 :=
  nodePacked 37 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0000d_204008a4a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0000d_204008a4a2102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0000d_80204008a4a2002,
     True.intro⟩

public theorem win_614b0000d_204208a4a0002 : Winning 23 0x614b0000d 0x204208a4a0002 :=
  nodePacked 13 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 14 10 15))))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 8, 32, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_204208a4a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_204208a4a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_204218a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_1204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0200d_80204208a4a0002,
     True.intro⟩

public theorem win_614b0000d_80204008a4a0002 : Winning 23 0x614b0000d 0x80204008a4a0002 :=
  nodePacked 8 4 false
    [(0xf7f8f3d96101d6f0, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [13, 37, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0010d_80204008a4a2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0010d_80204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0010d_8020c008a4a0002,
     True.intro⟩

public theorem win_61c30000d_2040082ca0102 : Winning 23 0x61c30000d 0x2040082ca0102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x4000000040000, .force 16 24 (.fork 32 35 48)),
    (0x1000000000000, .force 11 43 (.force 41 56 (.force 37 45 (.force 5 53 (.fork 15 7 10)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20202302084c8_2800202002482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20202302084c8_2000242002482b00,
     True.intro⟩

public theorem win_61c30000d_2040082ca2002 : Winning 23 0x61c30000d 0x2040082ca2002 :=
  nodePacked 37 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30000d_2040082ca2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30000d_2040082ca2102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30000d_802040082ca2002,
     True.intro⟩

public theorem win_61c30000d_2042082ca0002 : Winning 23 0x61c30000d 0x2042082ca0002 :=
  nodePacked 13 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 14 10 15))))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 8, 32, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_2042082ca0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_2042082ca0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_2042182ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_12042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30200d_802042082ca0002,
     True.intro⟩

public theorem win_61c30000d_802040082ca0002 : Winning 23 0x61c30000d 0x802040082ca0002 :=
  nodePacked 8 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30010d_802040082ca2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30010d_802042082ca0002,
     True.intro⟩

public theorem win_12068800a9_90002020760010 : Winning 23 0x12068800a9 0x90002020760010 :=
  nodePacked 38 1 false
    [(0xff0fff8dd9017346, .fork 15 10 11),
    (0x8c00, .fork 51 12 35)]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_52068800a9_b0002020760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_52068800a9_d0002020760010,
     True.intro⟩

public theorem win_12248800a9_10002002762010 : Winning 23 0x12248800a9 0x10002002762010 :=
  nodePacked 49 1 false
    [(0xff6dff8dd9015346, .fork 15 10 11),
    (0x4000008c00, .force 55 39 (.force 51 35 (.fork 63 43 59)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008886240a2_800800009864d,
     True.intro⟩

public theorem win_12248800a9_12002002760010 : Winning 23 0x12248800a9 0x12002002760010 :=
  nodePacked 13 1 false
    [(0xff6dff8dd9015346, .fork 15 10 11),
    (0x4000008c00, .force 55 39 (.fork 1 2 9))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12248820a9_92002002760010,
     True.intro⟩

end TicTacToe.Qubic
