module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_260428010d_802040002462022 : Winning 23 0x260428010d 0x802040002462022 :=
  nodePacked 9 4 false
    [(0xf7f5fbd0f991dcd0, .fork 35 32 51),
    (0x8000900000000, .fork 12 4 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_260428010d_802040012422022 : Winning 23 0x260428010d 0x802040012422022 :=
  nodePacked 9 4 false
    [(0xf7f5fbd0e995dcd0, .fork 35 32 51),
    (0x8000900000000, .fork 12 4 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_260428010d_802040082422022 : Winning 23 0x260428010d 0x802040082422022 :=
  nodePacked 9 4 false
    [(0x1050, .fork 48 15 18),
    (0xf7fdfbd97995cc80, .fork 12 4 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_260428100d_2040802462102 : Winning 23 0x260428100d 0x2040802462102 :=
  nodePacked 59 4 false
    [(0xd5dcfbd1f9914ad0, .force 5 53 (.fork 15 10 48)),
    (0x1000000008020, .force 9 6 (.force 41 45 (.force 11 56 (.force 27 43 (.fork 31 16 23))))),
    (0x2220000000000400, .force 16 31 (.fork 48 15 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2608619002_500000604402d : Winning 23 0x2608619002 0x500000604402d :=
  nodePacked 38 4 false
    [(0xdff2dd19f19a2b90, .force 51 39 (.fork 41 45 61)),
    (0x2000220000000400, .force 6 54 (.fork 39 36 51)),
    (0x8008000000000, .force 49 17 (.fork 41 45 61))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6601689004_a00000602206b,
     True.intro⟩

public theorem win_261420010d_8020400024a2022 : Winning 23 0x261420010d 0x8020400024a2022 :=
  nodePacked 9 4 false
    [(0xf7f8fbd9e991dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 31 (.fork 12 4 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_261420010d_8070400024a0002 : Winning 23 0x261420010d 0x8070400024a0002 :=
  nodePacked 51 4 false
    [(0x1000110089901010, .force 5 53 (.force 10 15 (.force 11 9 (.fork 41 45 56)))),
    (0xe7f0ead96004eee0, .force 16 31 (.force 12 4 (.force 20 24 (.fork 60 40 44))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100468240080b_10e0200042d0004,
     True.intro⟩

public theorem win_261420020d_20400024a2122 : Winning 23 0x261420020d 0x20400024a2122 :=
  nodePacked 59 4 false
    [(0xf7f8fbd9e991dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 31 (.force 20 24 (.force 12 6 (.fork 60 40 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_261420020d_8020400024a2022 : Winning 23 0x261420020d 0x8020400024a2022 :=
  nodePacked 8 4 false
    [(0xf7f8fbd9e991dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 31 (.fork 12 4 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_261424000d_50400024b0102 : Winning 23 0x261424000d 0x50400024b0102 :=
  nodePacked 59 4 false
    [(0x72d0d9d9e9907250, .force 41 45 (.force 5 53 (.force 15 10 (.fork 11 7 56)))),
    (0x84200000000084a0, .force 35 32 (.force 41 45 (.force 11 56 (.force 43 27 (.force 38 44 (.fork 39 36 47)))))),
    (0x800, .force 35 32 (.force 5 53 (.force 10 15 (.force 6 14 (.force 12 9 (.force 41 45 (.fork 44 38 60))))))),
    (0x100220000000000, .force 35 32 (.force 5 53 (.force 15 10 (.force 11 7 (.force 43 27 (.force 47 39 (.fork 63 23 31)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20600102084e8_2002482b13,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20600102084e8_2002483a13,
     True.intro⟩

public theorem win_261424000d_70400024b0002 : Winning 23 0x261424000d 0x70400024b0002 :=
  nodePacked 51 4 false
    [(0x72d0, .force 35 32 (.force 5 53 (.force 15 10 (.force 39 27 (.force 41 45 (.fork 38 36 44)))))),
    (0xa620000000008420, .force 35 32 (.force 41 45 (.force 38 44 (.force 4 55 (.force 36 39 (.force 8 12 (.force 56 11 (.force 40 24 (.fork 20 52 60))))))))),
    (0x51d0fbd9e9900800, .force 5 53 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000492718008_104800000d8e0001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000492718008_120800000d8e0001,
     True.intro⟩

public theorem win_261424000d_d0400024b0002 : Winning 23 0x261424000d 0xd0400024b0002 :=
  nodePacked 49 4 false
    [(0x8000000090, .force 5 53 (.force 15 10 (.force 32 35 (.force 45 41 (.force 60 30 (.force 40 20 (.fork 44 12 36))))))),
    (0x8420000008006660, .force 35 32 (.force 41 45 (.force 38 44 (.force 55 4 (.force 11 56 (.force 7 15 (.fork 39 23 36))))))),
    (0x73d0fb19e1900800, .force 5 53 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9))))),
    (0x8000, .force 5 53 (.force 35 32 (.force 41 45 (.force 38 44 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))]
    [8, 12, 38, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000498718008_10480000078e0001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000498718008_10080040078e0001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000498718008_10080000078e1001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000498718008_12080000078e0001,
     True.intro⟩

public theorem win_261424000d_8050400024b0002 : Winning 23 0x261424000d 0x8050400024b0002 :=
  nodePacked 8 4 false
    [(0x1000324900000010, .force 5 53 (.force 10 15 (.force 6 14 (.fork 9 11 12)))),
    (0xe7f0c990e990eee0, .force 35 32 (.force 12 4 (.force 41 45 (.fork 44 38 60)))),
    (0x1000, .force 5 53 (.force 10 15 (.force 11 9 (.fork 41 45 56))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424010d_8070400024b0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424010d_80d0400024b0002,
     True.intro⟩

public theorem win_261430000d_20400824a2022 : Winning 23 0x261430000d 0x20400824a2022 :=
  nodePacked 9 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.fork 12 6 44)))]
    [8, 23, 27, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430020d_20400824a2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430020d_2040082ca2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430020d_204008a4a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430020d_8020400824a2022,
     True.intro⟩

public theorem win_261430000d_20400824a2102 : Winning 23 0x261430000d 0x20400824a2102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5, 23, 27] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20602102084c8_2800082002482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20602102084c8_2800202002482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20602102084c8_2800002022482b00,
     True.intro⟩

public theorem win_261430000d_2040082ca2002 : Winning 23 0x261430000d 0x2040082ca2002 :=
  nodePacked 27 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30000d_2040082ca2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30000d_2040082ca2102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30000d_802040082ca2002,
     True.intro⟩

public theorem win_261430000d_204008a4a2002 : Winning 23 0x261430000d 0x204008a4a2002 :=
  nodePacked 23 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0000d_204008a4a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0000d_204008a4a2102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0000d_80204008a4a2002,
     True.intro⟩

public theorem win_261430000d_8020400824a2002 : Winning 23 0x261430000d 0x8020400824a2002 :=
  nodePacked 8 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [5, 23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430010d_8020400824a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430010d_802040082ca2002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430010d_80204008a4a2002,
     True.intro⟩

public theorem win_2682c88004_e00001c02000b : Winning 23 0x2682c88004 0xe00001c02000b :=
  nodePacked 48 4 false
    [(0x7ff07b9061353ff0, .force 32 35 (.fork 47 42 63)),
    (0x8000840900000000, .force 52 7 (.force 60 56 (.fork 45 30 41)))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002682c88004_e00001c02400b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002682c88004_e00401c02000b,
     True.intro⟩

public theorem win_280220ce01_4124014003120 : Winning 23 0x280220ce01 0x4124014003120 :=
  nodePacked 60 1 false
    [(0xde, .force 63 42 (.force 62 61 (.fork 30 45 46))),
    (0xeffbed97e9df0000, .force 3 7 (.fork 2 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_280220ce01_1004124004003120 : Winning 23 0x280220ce01 0x1004124004003120 :=
  nodePacked 28 1 false
    [(0xde, .force 22 19 (.force 29 17 (.force 31 30 (.fork 63 42 47)))),
    (0xeffbed97e9df0000, .force 3 7 (.fork 2 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802401057_124000202728 : Winning 23 0x2802401057 0x124000202728 :=
  nodePacked 11 7 false
    [(0x11001001100080, .force 19 28 (.force 42 62 (.force 32 47 (.force 34 33 (.force 18 50 (.fork 17 16 51)))))),
    (0xbfee0986fc8ec000, .force 42 62 (.force 32 47 (.force 52 7 (.force 36 20 (.fork 48 16 24))))),
    (0x600000010000, .force 42 62 (.force 52 7 (.force 36 20 (.force 47 32 (.force 43 39 (.force 27 59 (.fork 24 26 48))))))),
    (0x4000840100000000, .force 19 28 (.force 52 7 (.force 36 20 (.force 24 48 (.force 26 27 (.force 18 30 (.force 17 16 (.fork 34 50 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28024010d3_10124000202328 : Winning 23 0x28024010d3 0x10124000202328 :=
  nodePacked 26 2 false
    [(0xffeeed87f09f4004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 33 49 (.fork 34 32 51))))),
    (0x1009000000, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064010d3_10124000202728,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064010d3_10124000202b28,
     True.intro⟩

public theorem win_2802401853_2124000200788 : Winning 23 0x2802401853 0x2124000200788 :=
  nodePacked 48 2 false
    [(0xfffced87f09f6024, .force 26 15 (.fork 24 27 36)),
    (0xc008000, .force 16 32 (.force 28 19 (.fork 24 20 36))),
    (0x1001000000, .force 19 28 (.force 26 15 (.force 18 30 (.fork 16 17 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802401853_12124000200708 : Winning 23 0x2802401853 0x12124000200708 :=
  nodePacked 48 2 false
    [(0xffeced87f09f60a4, .force 26 15 (.fork 24 27 36)),
    (0xc008000, .force 16 32 (.force 28 19 (.fork 24 20 36))),
    (0x1001000000, .force 19 28 (.force 26 15 (.force 18 30 (.fork 16 17 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280440160b_12400020e054 : Winning 23 0x280440160b 0x12400020e054 :=
  nodePacked 55 5 false
    [(0x7767e507fb070920, .force 7 52 (.force 51 19 (.force 23 39 (.fork 63 43 59)))),
    (0x8818089000980000, .force 18 30 (.force 33 48 (.force 32 34 (.fork 42 47 58))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100468240080b_10e0200042d0004,
     True.intro⟩

public theorem win_2806001453_100124001200b20 : Winning 23 0x2806001453 0x100124001200b20 :=
  nodePacked 40 2 false
    [(0x400c, .force 42 58 (.force 32 47 (.fork 48 15 16))),
    (0xfeffec97f8dfa080, .fork 2 3 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001453_100124001202b00 : Winning 23 0x2806001453 0x100124001202b00 :=
  nodePacked 40 2 false
    [(0xfefeec97f8df408c, .fork 15 5 48),
    (0x1000000008020, .fork 2 3 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001453_102124001200b00 : Winning 23 0x2806001453 0x102124001200b00 :=
  nodePacked 40 2 false
    [(0x400c, .fork 15 5 48),
    (0xfefdec97f8dfa0a0, .fork 2 3 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001453_2100124001200b00 : Winning 23 0x2806001453 0x2100124001200b00 :=
  nodePacked 40 2 false
    [(0x400c, .fork 5 7 15),
    (0xdeffec97f8dfa0a0, .fork 2 3 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001459_124000208b82 : Winning 23 0x2806001459 0x124000208b82 :=
  nodePacked 61 2 false
    [(0x4008008018484004, .force 42 58 (.force 32 47 (.force 33 34 (.fork 48 16 18)))),
    (0x400040000000020, .force 13 49 (.force 24 27 (.force 48 36 (.force 33 18 (.fork 32 16 34))))),
    (0x9bf7e917e1970000, .force 2 14 (.force 42 58 (.force 19 51 (.fork 22 28 62))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_20600102094c8_2002482b13,
     True.intro⟩

public theorem win_2806683001_b124010014010 : Winning 23 0x2806683001 0xb124010014010 :=
  nodePacked 50 1 false
    [(0x8000000001000002, .force 20 23 (.force 60 40 (.force 30 18 (.force 15 45 (.fork 5 10 53))))),
    (0x7ff0a995c8848fec, .force 29 17 (.fork 63 42 46)),
    (0x440220120000, .force 24 27 (.force 5 53 (.force 1 9 (.force 2 3 (.fork 18 30 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812208e01_1000124004007120 : Winning 23 0x2812208e01 0x1000124004007120 :=
  nodePacked 50 1 false
    [(0xefebed97e9970056, .force 7 3 (.fork 22 19 52)),
    (0x10000000000088, .force 22 19 (.force 29 17 (.force 31 30 (.fork 63 42 47)))),
    (0x480000, .force 3 7 (.force 2 1 (.force 18 34 (.force 17 29 (.force 48 33 (.force 32 16 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812208e01_1004124004003120 : Winning 23 0x2812208e01 0x1004124004003120 :=
  nodePacked 14 1 false
    [(0xde, .force 22 19 (.force 29 17 (.force 31 30 (.fork 63 42 47)))),
    (0xeffbed97e9df0000, .force 3 7 (.fork 2 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_2813640041_10480000040b1208 : Winning 23 0x2813640041 0x10480000040b1208 :=
  nodePacked 57 1 false
    [(0xed07ffd7e890ed06, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 42 63 (.force 59 8 (.force 32 47 (.force 34 33 (.fork 2 50 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2813640201_12080000040b1048 : Winning 23 0x2813640201 0x12080000040b1048 :=
  nodePacked 54 1 false
    [(0x2022000000002022, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.fork 42 32 63))))),
    (0xcd95ffd7e890cd94, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816600089_111124000090802 : Winning 23 0x2816600089 0x111124000090802 :=
  nodePacked 60 2 false
    [(0xeeeeec97a902f774, .force 18 30 (.fork 20 23 40)),
    (0x10040940000, .force 17 29 (.force 5 53 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816600089_1011124000090802 : Winning 23 0x2816600089 0x1011124000090802 :=
  nodePacked 56 2 false
    [(0x6eee8093a9027774, .force 18 30 (.force 63 42 (.fork 23 20 43))),
    (0x6c0440908000, .force 5 53 (.force 4 6 (.force 8 12 (.fork 24 27 40)))),
    (0x8000010000040000, .force 17 29 (.force 51 34 (.force 23 20 (.force 39 55 (.fork 27 15 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816e40040_90000c1181208 : Winning 23 0x2816e40040 0x90000c1181208 :=
  nodePacked 36 0 false
    [(0xffb0ff072803edb7, .fork 38 39 54),
    (0x4400c000000000, .force 49 13 (.force 5 53 (.fork 7 4 52)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3816e40040_b0000c1181208,
     True.intro⟩

public theorem win_2816e40200_90000c1181048 : Winning 23 0x2816e40200 0x90000c1181048 :=
  nodePacked 36 0 false
    [(0xff60ff072803ed37, .force 39 38 (.fork 7 52 55)),
    (0x9400c000000080, .force 49 13 (.force 57 41 (.fork 53 5 61)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3816e40200_b0000c1181048,
     True.intro⟩

public theorem win_281c641002_80040c10a000d : Winning 23 0x281c641002 0x80040c10a000d :=
  nodePacked 34 4 false
    [(0xdff7dd902291eff0, .force 41 61 (.fork 33 32 45)),
    (0x2000220300000000, .force 5 53 (.force 13 9 (.fork 15 14 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281c641002_80044c108000d : Winning 23 0x281c641002 0x80044c108000d :=
  nodePacked 17 4 false
    [(0xdff599912291eff0, .force 41 61 (.fork 33 45 49)),
    (0x2002220200000000, .force 5 53 (.force 13 9 (.fork 15 14 48)))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661002_80444c108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661002_84044c108000d,
     True.intro⟩

public theorem win_281c641004_80044c108000b : Winning 23 0x281c641004 0x80044c108000b :=
  nodePacked 17 4 false
    [(0xfff0bb9300910ff0, .force 25 29 (.force 13 49 (.fork 15 14 48))),
    (0x700002200e000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.fork 42 32 62)))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661004_80444c108000b,
     moveForcesPacked 42 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668002_200120223801000d),
     True.intro⟩

public theorem win_281c661000_80044c108000b : Winning 23 0x281c661000 0x80044c108000b :=
  nodePacked 2 4 false
    [(0xfff0bb9300910ff0, .force 25 29 (.force 13 49 (.fork 15 14 48))),
    (0x700002200e000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.fork 42 32 62)))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661004_80444c108000b,
     moveForcesPacked 42 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668002_200120223801000d),
     True.intro⟩

public theorem win_281c661000_80044c108000d : Winning 23 0x281c661000 0x80044c108000d :=
  nodePacked 1 4 false
    [(0xdff599912291eff0, .force 41 61 (.fork 33 45 49)),
    (0x2002220200000000, .force 5 53 (.force 13 9 (.fork 15 14 48)))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661002_80444c108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661002_84044c108000d,
     True.intro⟩

public theorem win_281c661000_80444c1080009 : Winning 23 0x281c661000 0x80444c1080009 :=
  nodePacked 46 1 false
    [(0x7ff7bb930091eff0, .fork 29 25 63),
    (0x8000000022000000, .force 52 7 (.force 60 44 (.fork 48 15 56)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28183748000_1007040891101,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28183748000_1007040891011,
     True.intro⟩

public theorem win_281c661000_84044c1080009 : Winning 23 0x281c661000 0x84044c1080009 :=
  nodePacked 42 1 false
    [(0xbff0bb9300910ff0, .force 25 29 (.force 13 49 (.fork 15 14 48))),
    (0x700002200a000, .force 7 52 (.force 23 20 (.force 39 55 (.fork 47 32 43))))]
    [1, 2, 14, 62] (by decide +kernel)
    ⟨moveForcesPacked 2 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668002_200120223801000d),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668000_120223801000b,
     moveForcesPacked 62 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_12ec182400100_890891020d008000),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668000_2001202238010009,
     True.intro⟩

public theorem win_281e640040_90040c1081208 : Winning 23 0x281e640040 0x90040c1081208 :=
  nodePacked 36 0 false
    [(0xffe0ff8720036527, .force 52 7 (.fork 20 4 23)),
    (0x14000000900090, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x8800, .force 20 23 (.fork 52 4 7))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381e640040_b0040c1081208,
     True.intro⟩

public theorem win_281e640200_90040c1081048 : Winning 23 0x281e640200 0x90040c1081048 :=
  nodePacked 36 0 false
    [(0x7fe0f7872003ed27, .force 20 23 (.fork 52 4 7)),
    (0x8014080000900090, .force 49 13 (.force 57 41 (.fork 53 5 61)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381e640200_b0040c1081048,
     True.intro⟩

public theorem win_2880c29401_80402042d0028 : Winning 23 0x2880c29401 0x80402042d0028 :=
  nodePacked 48 1 false
    [(0x776673557b106b56, .force 7 52 (.force 47 63 (.fork 39 43 55))),
    (0x810000000000080, .force 36 24 (.force 39 38 (.fork 47 43 63))),
    (0x8080888000000000, .force 4 8 (.force 52 7 (.fork 36 20 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2880c29401_90400042d0028 : Winning 23 0x2880c29401 0x90400042d0028 :=
  nodePacked 33 1 false
    [(0x2000020002006002, .force 7 52 (.force 47 63 (.fork 39 43 55))),
    (0xdff4f9d579100bd4, .force 49 1 (.fork 13 14 25))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a80c29401_b0400042d0028,
     True.intro⟩

public theorem win_2880c49401_80400062b0028 : Winning 23 0x2880c49401 0x80400062b0028 :=
  nodePacked 29 1 false
    [(0x77f73bd750106ad6, .fork 63 46 47),
    (0x8800c00000000000, .force 8 4 (.force 13 14 (.force 30 28 (.fork 45 60 61))))]
    [8, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a0c49401_80400062b0128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a0c49401_80400072b0028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a0c49401_804000e2b0028,
     True.intro⟩

public theorem win_2880c49401_80400242b0028 : Winning 23 0x2880c49401 0x80400242b0028 :=
  nodePacked 25 1 false
    [(0xfff5fbd759100bd6, .fork 13 14 49),
    (0x2000000006000, .force 47 63 (.force 7 52 (.fork 39 43 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2882c010b0_801088c008008048 : Winning 23 0x2882c010b0 0x801088c008008048 :=
  nodePacked 51 0 false
    [(0x77c77717750f6707, .fork 21 20 53),
    (0x20000000300000, .force 0 8 (.force 49 13 (.force 34 17 (.force 32 33 (.fork 48 16 50)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100244400107c_404444400040c280,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100244400107c_440444400040c280,
     True.intro⟩

public theorem win_2887620800_8000038198088 : Winning 23 0x2887620800 0x8000038198088 :=
  nodePacked 39 0 false
    [(0xfef7ed0740847777, .force 41 56 (.fork 38 36 44)),
    (0x100125000000000, .force 47 43 (.force 42 32 (.force 10 58 (.fork 8 9 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2912660002_b00022009000d : Winning 23 0x2912660002 0xb00022009000d :=
  nodePacked 50 4 false
    [(0x59d0ddd4cd90ddd0, .force 5 53 (.force 9 13 (.fork 41 57 61))),
    (0xa620220000002220, .force 26 30 (.force 47 42 (.force 38 14 (.fork 39 36 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a22602201_8002524010021002 : Winning 23 0x2a22602201 0x8002524010021002 :=
  nodePacked 60 2 false
    [(0x6ffd0c80cd0dcdfc, .force 34 32 (.fork 20 23 40)),
    (0x811100900000, .force 45 61 (.force 15 30 (.fork 5 10 53)))]
    [34, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008004203389_88804000b008070,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008004203389_80804000b008870,
     True.intro⟩

public theorem win_2a22602201_8002524400021002 : Winning 23 0x2a22602201 0x8002524400021002 :=
  nodePacked 42 2 false
    [(0x6f6d2000cd0dcd6c, .force 47 32 (.force 7 52 (.force 23 20 (.fork 39 43 55)))),
    (0x1090099000900090, .force 28 19 (.force 31 30 (.force 16 26 (.fork 32 47 48)))),
    (0x800100000000, .force 45 61 (.force 8 59 (.force 10 11 (.fork 5 15 53))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24544604408_1004a42280048004,
     True.intro⟩

public theorem win_2a22602201_8002724000021002 : Winning 23 0x2a22602201 0x8002724000021002 :=
  nodePacked 47 2 false
    [(0x7ffd0990cd90cdfc, .force 28 19 (.fork 32 34 42)),
    (0x1000d0000, .force 7 52 (.force 39 43 (.fork 23 20 55))),
    (0x400000000, .force 42 32 (.force 7 52 (.force 39 43 (.fork 23 20 55)))),
    (0x40000000000, .force 34 32 (.force 7 52 (.force 23 20 (.fork 39 43 55))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26230218202_20012008024e2008,
     True.intro⟩

public theorem win_2a46e10000_b0000b01c0008 : Winning 23 0x2a46e10000 0xb0000b01c0008 :=
  nodePacked 50 0 false
    [(0xfff0cd950902bff7, .force 38 14 (.fork 41 44 45)),
    (0x324000004000, .force 32 34 (.force 42 47 (.force 58 10 (.fork 62 2 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c0060d00a_8824004022821 : Winning 23 0x2c0060d00a 0x8824004022821 :=
  nodePacked 56 2 false
    [(0xeee67d90fb990704, .force 52 7 (.force 33 32 (.fork 48 18 60))),
    (0x10, .force 33 32 (.force 20 23 (.force 48 18 (.force 36 24 (.fork 52 7 60))))),
    (0x1000000000000040, .force 33 32 (.force 20 23 (.force 48 18 (.force 36 24 (.fork 52 4 7))))),
    (0x80, .force 33 32 (.force 20 23 (.force 48 18 (.force 36 24 (.fork 52 4 60))))),
    (0x11000300040000, .force 6 9 (.force 23 20 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 2 10 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c1c641000_80040c10a000d : Winning 23 0x2c1c641000 0x80040c10a000d :=
  nodePacked 1 4 false
    [(0xdff7dd902291eff0, .force 41 61 (.fork 33 32 45)),
    (0x2000220300000000, .force 5 53 (.force 13 9 (.fork 15 14 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3406008249_1444001401484 : Winning 23 0x3406008249 0x1444001401484 :=
  nodePacked 62 1 false
    [(0x3df69980d8b06932, .force 51 17 (.force 41 57 (.force 35 19 (.fork 33 32 45)))),
    (0x2209000d0000, .force 13 49 (.force 5 1 (.force 21 53 (.fork 17 29 51)))),
    (0x20000, .force 13 49 (.force 1 5 (.force 41 57 (.force 45 33 (.fork 61 21 29))))),
    (0x200000000, .force 49 13 (.force 51 17 (.force 57 41 (.force 60 54 (.fork 61 53 63))))),
    (0x8000000000000, .force 41 57 (.force 11 56 (.force 45 33 (.force 60 30 (.force 61 63 (.force 29 13 (.fork 21 1 17))))))),
    (0x200000000000000, .force 13 49 (.force 51 17 (.force 35 19 (.force 33 32 (.force 45 41 (.force 60 30 (.fork 61 29 63)))))))]
    [29, 63] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2060020509428_1000012402222281,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2060020509428_1008012002222281,
     True.intro⟩

public theorem win_3406008249_1444021401480 : Winning 23 0x3406008249 0x1444021401480 :=
  nodePacked 63 1 false
    [(0x8000000000002, .force 47 31 (.force 43 23 (.force 41 57 (.force 33 45 (.fork 35 32 39))))),
    (0x3ff0bb8bd8bf4910, .force 13 49 (.fork 1 2 5)),
    (0x4006000000002020, .force 2 1 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 51 17 27)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1044028208249_8000421007001c02,
     True.intro⟩

end TicTacToe.Qubic
