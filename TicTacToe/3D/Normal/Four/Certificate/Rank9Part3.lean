module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_60241400b_4024804260004 : Winning 24 0x60241400b 0x4024804260004 :=
  nodePacked 44 4 false
    [(0xb260, .force 28 19 (.force 20 24 (.force 40 60 (.fork 32 36 48)))),
    (0xee7bedb1e9900580, .force 28 19 (.force 12 60 (.force 9 6 (.fork 13 5 15)))),
    (0x80000, .force 32 48 (.force 40 36 (.force 60 20 (.force 12 28 (.force 9 6 (.fork 13 5 15)))))),
    (0x1000000000000000, .force 28 19 (.force 24 20 (.force 48 32 (.force 12 36 (.force 4 8 (.force 9 6 (.fork 13 5 15)))))))]
    [4, 11, 28, 55, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124005300102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124005304100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124005380100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_2100124005300100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_104124005300100,
     True.intro⟩

public theorem win_60241400b_40248042c0004 : Winning 24 0x60241400b 0x40248042c0004 :=
  nodePacked 44 4 false
    [(0xfe71edb1f990b7e0, .fork 17 49 51),
    (0x20000, .force 32 48 (.force 40 36 (.force 60 20 (.force 12 28 (.force 9 6 (.fork 13 5 15)))))),
    (0x2000000000000, .force 32 48 (.force 51 17 (.force 40 36 (.force 60 20 (.force 12 28 (.force 9 6 (.fork 13 5 15))))))),
    (0x8000000000000, .force 49 17 (.force 13 37 (.force 15 12 (.fork 5 9 10))))]
    [4, 11, 55, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124015200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124015204100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_2100124015200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_104124015200100,
     True.intro⟩

public theorem win_60241400b_4024814240004 : Winning 24 0x60241400b 0x4024814240004 :=
  nodePacked 44 4 false
    [(0xfe71edb1e998b7e0, .fork 17 49 51),
    (0x8000000000000, .force 49 17 (.force 13 37 (.force 5 9 (.fork 15 10 12))))]
    [4, 11, 17, 49, 55, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124005280102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124005284100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124005380100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_110124005280100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_2100124005280100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_104124005280100,
     True.intro⟩

public theorem win_60241400b_4024884240004 : Winning 24 0x60241400b 0x4024884240004 :=
  nodePacked 44 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa000000020000, .force 28 19 (.force 20 24 (.fork 60 12 40)))]
    [4, 11, 55, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124085200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_100124085204100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_2100124085200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11802411811_104124085200100,
     True.intro⟩

public theorem win_60241400b_84024004260004 : Winning 24 0x60241400b 0x84024004260004 :=
  nodePacked 4 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024004260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024804260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_184024004260004,
     True.intro⟩

public theorem win_60241400b_840240042c0004 : Winning 24 0x60241400b 0x840240042c0004 :=
  nodePacked 4 5 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_840240042c0804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_840248042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_1840240042c0004,
     True.intro⟩

public theorem win_60241400b_84024014240004 : Winning 24 0x60241400b 0x84024014240004 :=
  nodePacked 4 5 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 51 17 19)),
    (0x80001000a0000, .force 12 8 (.force 9 6 (.fork 13 5 15)))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024014240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024814240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_184024014240004,
     True.intro⟩

public theorem win_60241400b_84024084240004 : Winning 24 0x60241400b 0x84024084240004 :=
  nodePacked 4 5 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 12 8 (.force 9 6 (.fork 13 5 15))))]
    [11, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024084240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_84024884240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241401b_184024084240004,
     True.intro⟩

public theorem win_60241400b_104024004260004 : Winning 24 0x60241400b 0x104024004260004 :=
  nodePacked 11 4 false
    [(0xfe73fdb0e990b7e0, .force 35 32 (.fork 19 28 51)),
    (0x8000110080000, .force 15 7 (.force 13 12 (.fork 5 9 10)))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024004260014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024804260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024004260004,
     True.intro⟩

public theorem win_60241400b_1040240042c0004 : Winning 24 0x60241400b 0x1040240042c0004 :=
  nodePacked 11 4 false
    [(0xfe71fdb0f990b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.force 5 10 (.fork 13 9 12)))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_1040240042c0014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_1040248042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_1840240042c0004,
     True.intro⟩

public theorem win_60241400b_104024014240004 : Winning 24 0x60241400b 0x104024014240004 :=
  nodePacked 11 4 false
    [(0xfe71fdb0e998b7e0, .force 35 32 (.fork 17 49 51)),
    (0xa000100020000, .force 15 7 (.force 5 10 (.fork 13 9 12)))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024014240014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024814240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024014240004,
     True.intro⟩

public theorem win_60241400b_104024084240004 : Winning 24 0x60241400b 0x104024084240004 :=
  nodePacked 11 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0xa100000020000, .force 35 32 (.force 15 7 (.force 5 10 (.fork 13 9 12))))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024084240014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_104024884240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241480b_184024084240004,
     True.intro⟩

public theorem win_60241800b_4020104260804 : Winning 24 0x60241800b 0x4020104260804 :=
  nodePacked 56 4 false
    [(0xfaf3e9b0e9900190, .force 19 28 (.force 51 35 (.force 5 10 (.force 9 13 (.fork 12 6 38))))),
    (0x400000800002660, .force 28 19 (.force 24 20 (.force 8 40 (.force 42 59 (.force 38 46 (.fork 12 4 51)))))),
    (0x1000, .force 5 10 (.force 28 19 (.force 20 24 (.force 60 40 (.force 52 48 (.force 36 4 (.force 37 7 (.fork 13 9 49)))))))),
    (0x8100010080000, .force 5 10 (.force 9 13 (.force 6 12 (.force 7 4 (.force 38 54 (.force 42 46 (.force 8 59 (.force 40 24 (.force 52 37 (.fork 60 20 48)))))))))),
    (0x40000000000, .force 19 28 (.force 51 35 (.force 39 27 (.force 38 12 (.force 37 36 (.force 13 49 (.fork 5 9 10)))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1040080405231_100004004212d40,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1040080405231_24004212d40,
     True.intro⟩

public theorem win_60241800b_4020104264004 : Winning 24 0x60241800b 0x4020104264004 :=
  nodePacked 38 4 false
    [(0xbab3fdb8f99825b0, .force 6 54 (.fork 12 9 51)),
    (0x4440000000000240, .force 10 5 (.force 19 28 (.fork 51 12 35))),
    (0x108000000001000, .force 11 7 (.force 10 5 (.force 8 9 (.fork 42 46 59))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_260428100d_2040802462102,
     True.intro⟩

public theorem win_60241800b_4024104260004 : Winning 24 0x60241800b 0x4024104260004 :=
  nodePacked 14 4 false
    [(0x620, .force 13 12 (.force 37 49 (.fork 7 11 52))),
    (0xfe7bedb0f99801c0, .force 13 12 (.fork 5 9 10)),
    (0x100000000003000, .force 11 7 (.force 10 5 (.force 8 9 (.force 59 42 (.force 43 27 (.force 63 23 (.force 47 31 (.force 19 28 (.fork 35 39 51)))))))))]
    [4, 11, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4024104260014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4024104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4024904260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_4124104260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241c00b_84024104260004,
     True.intro⟩

public theorem win_602720003_e022020840004 : Winning 24 0x602720003 0xe022020840004 :=
  nodePacked 48 3 false
    [(0xfff0fdd0dd08fff8, .fork 32 16 35),
    (0x100010000, .force 60 40 (.force 52 56 (.force 36 4 (.force 28 19 (.fork 12 24 44))))),
    (0x800000000, .force 16 32 (.fork 28 19 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_61420010d_8020400024a2002 : Winning 24 0x61420010d 0x8020400024a2002 :=
  nodePacked 37 4 false
    [(0xf7f8fbd9e991dcd0, .fork 18 48 50),
    (0x4000000000200, .force 5 53 (.fork 48 15 18)),
    (0x1000000040000, .force 16 31 (.force 12 4 (.force 20 24 (.fork 60 40 44))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261420010d_8020400024a2022,
     True.intro⟩

public theorem win_61420010d_8020420024a0002 : Winning 24 0x61420010d 0x8020420024a0002 :=
  nodePacked 13 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x4000000040000, .force 16 31 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 12 4 (.force 6 9 (.fork 14 10 15))))]
    [7, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420210d_8020420024a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420210d_8020421024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420210d_8120420024a0002,
     True.intro⟩

public theorem win_61420200d_20420024a0082 : Winning 24 0x61420200d 0x20420024a0082 :=
  nodePacked 52 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x1000000040000, .force 16 31 (.force 20 24 (.force 36 4 (.force 40 60 (.fork 32 35 44))))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [8, 32, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1008490700408_10480000088a8021,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1008490700408_10080000488a8021,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1008490700408_12080000088a8021,
     True.intro⟩

public theorem win_61420200d_20420024a0102 : Winning 24 0x61420200d 0x20420024a0102 :=
  nodePacked 59 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x40000, .force 16 31 (.fork 32 35 48)),
    (0x4800000000000, .force 32 35 (.fork 48 16 18)),
    (0x1000000000000, .force 16 31 (.force 50 18 (.force 14 38 (.force 12 15 (.fork 6 9 10)))))]
    [7, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_101049e000028_1208000001138401,
     transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_101049e000028_1008000041138401,
     transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_101049e000028_1048000001138401,
     True.intro⟩

public theorem win_61420200d_20421024a0002 : Winning 24 0x61420200d 0x20421024a0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x40000, .force 16 31 (.force 20 24 (.force 60 40 (.force 44 12 (.force 45 46 (.force 15 30 (.force 10 5 (.force 14 6 (.force 38 50 (.force 41 35 (.fork 11 7 56))))))))))),
    (0x1000000000000, .force 16 31 (.force 50 18 (.force 14 38 (.force 6 10 (.fork 12 9 15))))),
    (0x4000000000000, .force 16 31 (.force 24 20 (.force 48 18 (.force 12 36 (.force 6 9 (.fork 14 10 15))))))]
    [7, 8, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882401811_100124005210102,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882401811_100124005214100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882401811_2100124005210100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_11882401811_104124005210100,
     True.intro⟩

public theorem win_61420200d_120420024a0002 : Winning 24 0x61420200d 0x120420024a0002 :=
  nodePacked 7 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x4000000040000, .force 16 31 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 15 11 (.force 10 5 (.fork 14 6 12))))]
    [8, 32, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420208d_120420024a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420208d_120421024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420208d_8120420024a0002,
     True.intro⟩

public theorem win_61420200d_8020420024a0002 : Winning 24 0x61420200d 0x8020420024a0002 :=
  nodePacked 8 4 false
    [(0xf7e87bd8e991de70, .fork 18 48 50),
    (0x4000000040000, .force 16 31 (.fork 32 35 48)),
    (0x1800000000000, .force 32 35 (.force 12 4 (.force 6 9 (.fork 14 10 15))))]
    [7, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420210d_8020420024a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420210d_8020421024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61420210d_8120420024a0002,
     True.intro⟩

public theorem win_61424000d_50400024b0002 : Winning 24 0x61424000d 0x50400024b0002 :=
  nodePacked 37 4 false
    [(0x90, .force 5 53 (.force 10 15 (.force 6 14 (.force 41 45 (.force 11 56 (.fork 9 8 12)))))),
    (0x8420000000007660, .force 35 32 (.force 41 45 (.force 11 56 (.force 7 15 (.force 38 44 (.force 55 4 (.fork 39 23 36))))))),
    (0x73d0fbd9e9900800, .force 5 53 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9))))),
    (0x8000, .force 5 53 (.force 35 32 (.force 41 45 (.force 38 44 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))]
    [8, 49, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424000d_50400024b0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424000d_70400024b0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424000d_d0400024b0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424000d_8050400024b0002,
     True.intro⟩

public theorem win_61430000d_20400824a0102 : Winning 24 0x61430000d 0x20400824a0102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x4000000040000, .force 16 24 (.fork 32 35 48)),
    (0x1000000000000, .force 16 24 (.force 35 32 (.force 50 18 (.force 38 14 (.force 44 41 (.fork 60 12 40))))))]
    [13, 23, 27, 37] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20202102084c8_2800002002482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20202102084c8_2000202002482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20202102084c8_2000002022482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20202102084c8_2000042002482b00,
     True.intro⟩

public theorem win_61430000d_20400824a2002 : Winning 24 0x61430000d 0x20400824a2002 :=
  nodePacked 37 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5, 8, 23, 27, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430000d_20400824a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430000d_20400824a2102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430000d_2040082ca2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430000d_204008a4a2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430000d_8020400824a2002,
     True.intro⟩

public theorem win_61430000d_2040082ca0002 : Winning 24 0x61430000d 0x2040082ca0002 :=
  nodePacked 27 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))))]
    [8, 13, 37, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30000d_2040082ca0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30000d_2040082ca2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30000d_2042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30000d_802040082ca0002,
     True.intro⟩

public theorem win_61430000d_204008a4a0002 : Winning 24 0x61430000d 0x204008a4a0002 :=
  nodePacked 23 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))))]
    [8, 13, 37, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0000d_204008a4a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0000d_204008a4a2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0000d_204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0000d_80204008a4a0002,
     True.intro⟩

public theorem win_61430000d_20420824a0002 : Winning 24 0x61430000d 0x20420824a0002 :=
  nodePacked 13 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 14 10 15))))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [7, 8, 23, 27, 32, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_20420824a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_20420824a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_2042082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_204208a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_20421824a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_120420824a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430200d_8020420824a0002,
     True.intro⟩

public theorem win_61430000d_8020400824a0002 : Winning 24 0x61430000d 0x8020400824a0002 :=
  nodePacked 8 4 false
    [(0xf7f8fbd96101def0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [13, 23, 27, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430010d_8020400824a2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430010d_802040082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430010d_80204008a4a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61430010d_8020420824a0002,
     True.intro⟩

public theorem win_916640004_d020040090009 : Winning 24 0x916640004 0xd020040090009 :=
  nodePacked 49 1 false
    [(0x20020002, .force 34 33 (.force 37 13 (.fork 42 47 62))),
    (0xfff0fdf08990fff0, .force 17 29 (.fork 33 1 34)),
    (0x600000000, .force 17 29 (.force 37 13 (.fork 42 47 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12048800a9_10002002760010 : Winning 24 0x12048800a9 0x10002002760010 :=
  nodePacked 29 1 false
    [(0xff6dff8dd9015346, .fork 15 10 11),
    (0x4000008c00, .force 55 39 (.force 51 35 (.fork 63 43 59)))]
    [13, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12248800a9_10002002762010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12248800a9_12002002760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12248800a9_90002002760010,
     True.intro⟩

public theorem win_12048800a9_10002020760010 : Winning 24 0x12048800a9 0x10002020760010 :=
  nodePacked 25 1 false
    [(0xff6fff8dd9017346, .fork 15 10 11),
    (0x4000008c00, .force 55 39 (.fork 27 24 31))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12068800a9_90002020760010,
     True.intro⟩

public theorem win_12048800a9_90002000760010 : Winning 24 0x12048800a9 0x90002000760010 :=
  nodePacked 38 1 false
    [(0xff0fff8dd9017346, .fork 15 10 11),
    (0x8c00, .force 51 35 (.force 27 31 (.fork 25 12 24)))]
    [25, 29, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200a150419_4094e80060,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200a150419_40000094e80060,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200a150419_d4e80060,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200a150419_b4e80060,
     True.intro⟩

public theorem win_1404405029_446101000444 : Winning 24 0x1404405029 0x446101000444 :=
  nodePacked 47 1 false
    [(0xeeee388afabf0212, .force 41 60 (.force 11 56 (.fork 15 7 13))),
    (0x100000000a080, .force 4 8 (.force 20 52 (.fork 60 40 41))),
    (0x1110030000000900, .force 15 13 (.force 51 17 (.force 39 27 (.fork 35 19 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404405029_c46001000444 : Winning 24 0x1404405029 0xc46001000444 :=
  nodePacked 32 1 false
    [(0xfffe0b80babbab92, .force 18 30 (.fork 33 35 48)),
    (0x1200a40040000, .force 44 40 (.fork 60 28 41))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504405029_d46001000444,
     True.intro⟩

public theorem win_1406540005_d044041201000 : Winning 24 0x1406540005 0xd044041201000 :=
  nodePacked 49 1 false
    [(0xff60fb8bb88b0f6a, .force 37 13 (.fork 52 4 7)),
    (0x1000200000e080, .force 3 1 (.fork 60 40 41)),
    (0x80000000000000, .force 4 52 (.force 3 1 (.fork 60 40 41)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_21022e0608_1020024418821,
     True.intro⟩

public theorem win_1407001221_1446108000500 : Winning 24 0x1407001221 0x1446108000500 :=
  nodePacked 47 1 false
    [(0x204e, .force 17 51 (.force 21 29 (.force 16 31 (.force 28 20 (.fork 19 18 22))))),
    (0xfffe3b8af0ffc890, .force 1 13 (.fork 3 2 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_1407001221_1c46008000500 : Winning 24 0x1407001221 0x1c46008000500 :=
  nodePacked 32 1 false
    [(0x20000000204e, .force 44 40 (.force 51 17 (.force 60 28 (.fork 57 41 54)))),
    (0xfffe0b8af0ffc890, .force 1 13 (.fork 3 2 6))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1507001221_1d46008000500,
     True.intro⟩

public theorem win_1502700011_10d46000800100 : Winning 24 0x1502700011 0x10d46000800100 :=
  nodePacked 45 1 false
    [(0xffe70982dd0dfeee, .fork 17 29 51),
    (0x8020020020000, .force 35 33 (.force 28 19 (.fork 16 24 48)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2442200075_4024444000404180,
     True.intro⟩

public theorem win_1504001829_d46001000600 : Winning 24 0x1504001829 0xd46001000600 :=
  nodePacked 45 1 false
    [(0xfff70b80faf5e1d6, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 41 56 (.force 7 15 (.fork 4 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1504219040_c460c0004200 : Winning 24 0x1504219040 0xc460c0004200 :=
  nodePacked 62 0 false
    [(0xaffe208a0ace2dbf, .force 44 40 (.force 24 48 (.fork 28 20 60))),
    (0x10000b0001100000, .force 0 48 (.force 5 10 (.fork 4 7 8))),
    (0x1000000000000, .force 44 40 (.force 28 60 (.force 20 24 (.force 22 23 (.force 19 25 (.force 17 18 (.force 51 0 (.fork 35 3 33))))))))]
    [28, 29, 44] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1004009481824_40080090001080d8,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1004009481824_40180090000080d8,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1004009481824_40080090008080d8,
     True.intro⟩

public theorem win_1504219040_d46080004200 : Winning 24 0x1504219040 0xd46080004200 :=
  nodePacked 45 0 false
    [(0x1, .force 30 60 (.force 18 22 (.force 48 24 (.fork 33 3 35)))),
    (0xbffe0b803ade2dbe, .force 35 33 (.fork 48 0 24)),
    (0x1000000, .force 30 60 (.force 18 22 (.force 48 0 (.fork 33 3 35)))),
    (0x200000000, .force 30 60 (.force 18 22 (.fork 48 0 24))),
    (0x4001000000000000, .force 30 60 (.force 18 22 (.force 2 50 (.force 17 19 (.force 25 29 (.force 27 24 (.fork 51 0 39)))))))]
    [30, 35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18304218208_8e2888000840,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18304218208_9e2880000840,
     True.intro⟩

public theorem win_1504219040_4000c46080004200 : Winning 24 0x1504219040 0x4000c46080004200 :=
  nodePacked 30 0 false
    [(0x1000001000005, .force 22 18 (.force 44 40 (.fork 60 28 45))),
    (0xffe1b8a3a9e2dba, .force 45 60 (.fork 48 0 24)),
    (0xb000200000000000, .force 44 40 (.fork 48 0 24))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1544219040_4000c46080404200,
     True.intro⟩

public theorem win_1504401029_c46001000444 : Winning 24 0x1504401029 0xc46001000444 :=
  nodePacked 14 1 false
    [(0xfffe0b80babbab92, .force 18 30 (.fork 33 35 48)),
    (0x1200a40040000, .force 44 40 (.fork 60 28 41))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504405029_d46001000444,
     True.intro⟩

public theorem win_1504401029_d46001000440 : Winning 24 0x1504401029 0xd46001000440 :=
  nodePacked 45 1 false
    [(0xfff70b80fab5ab92, .force 35 33 (.fork 51 17 19)),
    (0x80002000a4000, .force 2 1 (.fork 18 30 50)),
    (0x800000000, .force 41 60 (.force 2 1 (.fork 18 30 50)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_60018a8209_4127100e0,
     True.intro⟩

public theorem win_1507200009_1d46008100000 : Winning 24 0x1507200009 0x1d46008100000 :=
  nodePacked 45 1 false
    [(0xfff60b80f0c5fff6, .force 35 33 (.fork 51 17 19)),
    (0x80002000a0000, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 60 22 30)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18304641001_19e2840020000,
     True.intro⟩

public theorem win_1802c88028_802e210000480 : Winning 24 0x1802c88028 0x802e210000480 :=
  nodePacked 45 0 false
    [(0x7ff7550565377b57, .force 31 27 (.fork 63 43 47)),
    (0x8000880088000000, .force 21 20 (.force 17 29 (.force 30 60 (.fork 18 16 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802c88028_822e010000480 : Winning 24 0x1802c88028 0x822e010000480 :=
  nodePacked 33 0 false
    [(0x7ff7550565377b57, .force 31 27 (.fork 63 43 47)),
    (0x8000880088000000, .force 18 48 (.force 21 20 (.fork 17 16 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802c88048_802e210000280 : Winning 24 0x1802c88048 0x802e210000280 :=
  nodePacked 45 0 false
    [(0x7ff7550565377d37, .force 31 27 (.fork 63 43 47)),
    (0x8000880088000000, .force 21 20 (.force 17 29 (.force 30 60 (.fork 18 16 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802c88048_822e010000280 : Winning 24 0x1802c88048 0x822e010000280 :=
  nodePacked 33 0 false
    [(0x7ff7550565377d37, .force 31 27 (.fork 63 43 47)),
    (0x8000880088000000, .force 18 48 (.force 21 20 (.fork 17 16 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a00e09001_8001124000120018 : Winning 24 0x1a00e09001 0x8001124000120018 :=
  nodePacked 37 1 false
    [(0x7bdeed85ff0d6bc6, .fork 5 10 53),
    (0x420, .force 7 52 (.force 39 55 (.force 47 43 (.fork 32 34 42)))),
    (0x400000000000000, .force 53 5 (.force 7 52 (.force 39 55 (.force 32 34 (.fork 47 42 43)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2c0060d00a_8824004022821,
     True.intro⟩

public theorem win_1a00e09001_8021124000100018 : Winning 24 0x1a00e09001 0x8021124000100018 :=
  nodePacked 58 1 false
    [(0x6002, .force 34 32 (.force 17 51 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))),
    (0x4100040004000ee4, .force 34 32 (.force 17 51 (.force 49 1 (.force 25 29 (.fork 13 14 37))))),
    (0x3adee9a5fb0f0100, .force 14 13 (.force 10 5 (.force 42 26 (.fork 2 6 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a00e09001_8401124000100018 : Winning 24 0x1a00e09001 0x8401124000100018 :=
  nodePacked 53 1 false
    [(0x7bdeed85ff0f6bc6, .fork 5 10 37),
    (0x2000000420, .force 34 32 (.force 17 51 (.force 49 1 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000404a1b_10024000208464 : Winning 24 0x2000404a1b 0x10024000208464 :=
  nodePacked 25 7 false
    [(0xffe5ed91ed951180, .force 19 28 (.force 49 13 (.force 17 33 (.fork 51 34 35)))),
    (0x2000200022000, .force 8 12 (.force 59 42 (.force 43 27 (.force 63 23 (.force 19 28 (.fork 51 35 55)))))),
    (0x8000410080000, .force 49 13 (.force 8 12 (.force 33 17 (.force 42 59 (.force 32 47 (.fork 48 16 18))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002404a1b_10024800208464,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002404a1b_10124000208464,
     True.intro⟩

public theorem win_2000404a1b_10024800200464 : Winning 24 0x2000404a1b 0x10024800200464 :=
  nodePacked 44 7 false
    [(0x8080, .force 12 8 (.force 28 60 (.force 25 19 (.force 49 13 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 24 20 36)))))))),
    (0x3100, .force 15 7 (.force 26 48 (.force 30 18 (.force 46 62 (.fork 45 47 60))))),
    (0xffefed97ff9f0000, .force 12 8 (.fork 15 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000404a1b_10124000200464 : Winning 24 0x2000404a1b 0x10124000200464 :=
  nodePacked 35 7 false
    [(0xb180, .force 51 19 (.force 34 17 (.force 32 33 (.force 47 42 (.force 43 39 (.force 59 27 (.fork 63 23 55))))))),
    (0xffefed97ff9f0000, .force 12 8 (.fork 15 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040c21b_248002005c4 : Winning 24 0x200040c21b 0x248002005c4 :=
  nodePacked 44 5 false
    [(0x3020, .force 26 48 (.force 30 18 (.force 46 62 (.fork 45 47 60)))),
    (0xffffed97ff9f0800, .fork 13 5 12)]
    [] (by decide +kernel)
    True.intro

public theorem win_200040c21b_1240002005c4 : Winning 24 0x200040c21b 0x1240002005c4 :=
  nodePacked 35 5 false
    [(0x3020, .force 48 26 (.force 33 18 (.fork 32 16 34))),
    (0xffffed97ff9f0800, .fork 13 5 12)]
    [] (by decide +kernel)
    True.intro

public theorem win_200040c21b_10024800200544 : Winning 24 0x200040c21b 0x10024800200544 :=
  nodePacked 44 5 false
    [(0x3020, .force 26 48 (.force 30 18 (.force 46 62 (.fork 45 47 60)))),
    (0xffefed97ff9f0880, .fork 13 5 12)]
    [] (by decide +kernel)
    True.intro

public theorem win_200040c21b_10124000200544 : Winning 24 0x200040c21b 0x10124000200544 :=
  nodePacked 35 5 false
    [(0x3020, .force 48 26 (.force 33 18 (.fork 32 16 34))),
    (0xffefed97ff9f0880, .fork 13 5 12)]
    [] (by decide +kernel)
    True.intro

public theorem win_200041d412_10004084202221 : Winning 24 0x200041d412 0x10004084202221 :=
  nodePacked 42 2 false
    [(0xbfeffb9f7b9e0988, .fork 2 6 62),
    (0x40, .force 32 47 (.force 62 2 (.force 30 46 (.force 60 45 (.force 44 28 (.force 40 36 (.fork 41 3 43)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2802401853_2124000200788,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2802401853_12124000200708,
     True.intro⟩

public theorem win_200041d418_40842023a0 : Winning 24 0x200041d418 0x40842023a0 :=
  nodePacked 1 0 false
    [(0x45, .force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))),
    (0xffffff9f7b9e0800, .fork 2 0 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_200041d418_10004084202320 : Winning 24 0x200041d418 0x10004084202320 :=
  nodePacked 1 0 false
    [(0x45, .force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))),
    (0xffefff9f7b9e0880, .fork 2 0 6)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
