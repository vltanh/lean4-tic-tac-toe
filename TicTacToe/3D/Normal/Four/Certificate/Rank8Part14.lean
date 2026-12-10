module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2206880009_8000008768000 : Winning 25 0x2206880009 0x8000008768000 :=
  nodePacked 39 1 false
    [(0x77775054f1017ff6, .force 43 63 (.force 47 35 (.force 42 32 (.fork 41 40 45)))),
    (0x88808d0900000000, .force 13 49 (.force 41 45 (.force 9 57 (.fork 1 2 5)))),
    (0x220000000000, .force 43 63 (.force 38 36 (.force 47 35 (.force 42 32 (.force 10 58 (.force 14 50 (.fork 2 1 6)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2208619000_100000604002b : Winning 25 0x2208619000 0x100000604002b :=
  nodePacked 2 4 false
    [(0x1198019000900290, .force 13 14 (.force 42 62 (.force 47 32 (.force 63 31 (.force 46 29 (.fork 45 41 44)))))),
    (0xee66fe4df10a4d40, .force 7 52 (.force 23 20 (.fork 39 51 55)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2208619004_100000604202b,
     True.intro⟩

public theorem win_2208619000_100000604002d : Winning 25 0x2208619000 0x100000604002d :=
  nodePacked 1 4 false
    [(0xdffaddd9f19a6fd0, .fork 41 45 61),
    (0x2000220000000000, .force 7 52 (.force 23 20 (.fork 39 51 55)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2208619002_100040604002d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2208619002_500000604002d,
     True.intro⟩

public theorem win_2220409003_1011000002220408 : Winning 25 0x2220409003 0x1011000002220408 :=
  nodePacked 56 2 false
    [(0xcceedddddd9d09f4, .force 45 41 (.fork 13 14 61)),
    (0x2200000000006200, .force 63 46 (.force 31 47 (.force 30 28 (.force 26 18 (.fork 41 11 45))))),
    (0x220000000000, .force 14 13 (.force 46 63 (.force 62 30 (.force 42 2 (.force 32 47 (.fork 34 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2224081009_8004002660010 : Winning 25 0x2224081009 0x8004002660010 :=
  nodePacked 55 1 false
    [(0x7f30b71dd9016726, .force 15 48 (.force 7 11 (.force 23 39 (.fork 63 43 46)))),
    (0x8046488000000880, .force 6 9 (.force 2 1 (.force 10 14 (.fork 15 5 48)))),
    (0x1000000008000, .force 1 2 (.force 45 41 (.force 13 61 (.fork 9 5 6))))]
    [6, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880628200_8000002091059,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880628200_800000209104d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880628200_800000209104b,
     True.intro⟩

public theorem win_2224081009_8004002660040 : Winning 25 0x2224081009 0x8004002660040 :=
  nodePacked 54 1 false
    [(0xfe36dd9dd9016726, .force 41 45 (.force 11 56 (.fork 15 7 48))),
    (0x100220000000880, .force 15 48 (.force 63 46 (.force 23 43 (.fork 31 27 47)))),
    (0x8000, .force 4 8 (.force 63 46 (.force 45 41 (.force 61 13 (.force 62 60 (.force 58 50 (.force 48 53 (.force 32 16 (.fork 42 10 47))))))))),
    (0x81000000000000, .force 4 8 (.force 2 1 (.force 63 46 (.force 23 43 (.force 31 27 (.force 28 30 (.force 45 41 (.force 61 13 (.fork 60 44 62)))))))))]
    [4, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880628100_8000002091059,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880628100_800000209101d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880628100_800000209101b,
     True.intro⟩

public theorem win_2224081009_8004002760000 : Winning 25 0x2224081009 0x8004002760000 :=
  nodePacked 23 1 false
    [(0x77b7b39dd901eea6, .force 4 8 (.fork 63 43 46)),
    (0x88404c0000000100, .force 6 9 (.force 2 1 (.force 10 14 (.fork 15 5 48))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224881009_8004002760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224881009_8004002760040,
     True.intro⟩

public theorem win_2224081009_8004002e60000 : Winning 25 0x2224081009 0x8004002e60000 :=
  nodePacked 20 1 false
    [(0xf7a6fb8dd8016ea6, .force 4 8 (.force 36 52 (.fork 48 15 24))),
    (0x810041001000100, .force 41 45 (.force 11 56 (.fork 15 7 48))),
    (0x41000000008000, .force 6 9 (.force 46 63 (.force 60 40 (.force 44 28 (.fork 45 41 47)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224181009_8004002e60010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224181009_8004002e60040,
     True.intro⟩

public theorem win_2224180009_8000002e61000 : Winning 25 0x2224180009 0x8000002e61000 :=
  nodePacked 38 1 false
    [(0xfef6dd9dd9016776, .force 41 45 (.force 11 56 (.fork 15 7 48))),
    (0x100220000000880, .force 48 15 (.force 32 16 (.force 34 35 (.fork 42 46 47)))),
    (0x8000, .force 60 40 (.force 41 45 (.force 56 11 (.force 52 48 (.fork 36 4 39))))),
    (0x1000000000000, .force 40 60 (.force 41 45 (.force 44 35 (.fork 36 32 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2224180009_8004002e60000 : Winning 25 0x2224180009 0x8004002e60000 :=
  nodePacked 12 1 false
    [(0xf7a6fb8dd8016ea6, .force 4 8 (.force 36 52 (.fork 48 15 24))),
    (0x810041001000100, .force 41 45 (.force 11 56 (.fork 15 7 48))),
    (0x41000000008000, .force 6 9 (.force 46 63 (.force 60 40 (.force 44 28 (.fork 45 41 47)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224181009_8004002e60010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224181009_8004002e60040,
     True.intro⟩

public theorem win_2224880009_8000002761000 : Winning 25 0x2224880009 0x8000002761000 :=
  nodePacked 38 1 false
    [(0xfef6dd9dd9016776, .force 41 45 (.force 11 56 (.fork 15 7 48))),
    (0x100220000000880, .force 15 48 (.force 31 27 (.fork 63 43 47))),
    (0x1000000008000, .force 27 31 (.force 41 45 (.force 11 56 (.fork 43 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2224880009_8004002760000 : Winning 25 0x2224880009 0x8004002760000 :=
  nodePacked 12 1 false
    [(0x77b7b39dd901eea6, .force 4 8 (.fork 63 43 46)),
    (0x88404c0000000100, .force 6 9 (.force 2 1 (.force 10 14 (.fork 15 5 48))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224881009_8004002760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224881009_8004002760040,
     True.intro⟩

public theorem win_22282c0001_d7410000 : Winning 25 0x22282c0001 0xd7410000 :=
  nodePacked 20 1 false
    [(0x6fff50dd00827ffe, .force 41 45 (.force 42 63 (.fork 40 43 60))),
    (0x9000af0000008000, .force 3 48 (.force 2 1 (.force 51 35 (.fork 34 17 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2234405000_1011400002240008 : Winning 25 0x2234405000 0x1011400002240008 :=
  nodePacked 56 0 false
    [(0xeeee9dddc99ba7f7, .fork 41 11 45),
    (0x220000000800, .force 38 50 (.force 6 54 (.force 2 10 (.force 15 13 (.force 31 30 (.force 47 63 (.fork 42 32 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242210801_1020004448088 : Winning 25 0x2242210801 0x1020004448088 :=
  nodePacked 60 1 false
    [(0x2000020022002, .force 20 40 (.force 28 24 (.force 12 44 (.force 8 4 (.fork 42 59 63))))),
    (0xeffcfddd99985774, .force 17 29 (.fork 49 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2243001801_1020004448088 : Winning 25 0x2243001801 0x1020004448088 :=
  nodePacked 60 1 false
    [(0xeefefcddb80b6666, .force 40 20 (.fork 8 4 56)),
    (0x100010000b00110, .force 49 13 (.force 51 38 (.fork 17 1 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2251a00001_8e4d0000 : Winning 25 0x2251a00001 0x8e4d0000 :=
  nodePacked 17 1 false
    [(0x2002220000000002, .force 34 51 (.force 42 63 (.fork 32 35 47))),
    (0xdffddddd2010fffc, .force 1 49 (.fork 41 45 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2282630000_100003404000b : Winning 25 0x2282630000 0x100003404000b :=
  nodePacked 2 4 false
    [(0x11940080001040d0, .force 5 53 (.force 41 45 (.force 42 62 (.force 32 47 (.force 35 34 (.force 40 43 (.fork 44 36 38))))))),
    (0x20004000000020, .force 7 52 (.force 23 20 (.force 27 19 (.force 41 45 (.force 42 62 (.force 59 8 (.fork 43 11 40))))))),
    (0xee4afe0d4908bf00, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x11000800000, .force 5 53 (.force 7 52 (.force 4 6 (.force 42 62 (.force 32 47 (.force 34 35 (.fork 38 46 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2284620001_90401000d0008 : Winning 25 0x2284620001 0x90401000d0008 :=
  nodePacked 35 1 false
    [(0x22002002, .force 20 23 (.force 5 53 (.force 15 10 (.force 45 41 (.fork 60 30 40))))),
    (0xfff4fbd45990dff4, .force 49 1 (.fork 25 13 29))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a84620001_b0401000d0008,
     True.intro⟩

public theorem win_2382420004_10008000d000b : Winning 25 0x2382420004 0x10008000d000b :=
  nodePacked 51 4 false
    [(0xbff67bd47db0fff0, .fork 42 47 62),
    (0x4000840000000000, .force 13 49 (.force 45 41 (.fork 29 21 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2382421000_10000000d010b : Winning 25 0x2382421000 0x10000000d010b :=
  nodePacked 2 4 false
    [(0xbff67b9c7db0eef0, .force 51 38 (.fork 42 47 62)),
    (0x4008844000000000, .force 35 34 (.force 7 52 (.force 21 29 (.force 5 53 (.force 6 4 (.force 14 10 (.fork 13 15 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2382421000_10010000d000b : Winning 25 0x2382421000 0x10010000d000b :=
  nodePacked 2 4 false
    [(0xbff67b8c7db0eff0, .force 51 38 (.fork 42 47 62)),
    (0x8004000000000, .force 35 34 (.fork 42 47 62)),
    (0x4000840000000000, .force 35 34 (.force 41 45 (.fork 38 44 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402609040_8001444020010001 : Winning 25 0x2402609040 0x8001444020010001 :=
  nodePacked 32 1 false
    [(0x7bdcbb9add9e0fbe, .fork 13 14 49),
    (0x402000000006000, .force 53 5 (.force 7 52 (.fork 3 9 11)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2502609040_8021444020010001,
     True.intro⟩

public theorem win_240420010d_8000401024a0002 : Winning 25 0x240420010d 0x8000401024a0002 :=
  nodePacked 28 4 false
    [(0xf7f8fbd8e9917ef0, .force 18 50 (.fork 48 15 33)),
    (0x5000000048000, .force 16 31 (.force 12 4 (.force 20 24 (.fork 60 40 44))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8000403024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8020401024a0002,
     True.intro⟩

public theorem win_240420010d_800040112420002 : Winning 25 0x240420010d 0x800040112420002 :=
  nodePacked 19 4 false
    [(0xf7dcfbd8e9957ad0, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 50 18 (.force 38 14 (.fork 4 12 55)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240428010d_800040312420002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240428010d_802040112420002,
     True.intro⟩

public theorem win_240420010d_800040302420002 : Winning 25 0x240420010d 0x800040302420002 :=
  nodePacked 49 4 false
    [(0xf7dcfbd8e9957ad0, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 50 18 (.force 4 12 (.fork 38 14 55)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280440420b_124000200c54,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280440420b_80124000200c44,
     True.intro⟩

public theorem win_240420010d_8010400024a0002 : Winning 25 0x240420010d 0x8010400024a0002 :=
  nodePacked 28 4 false
    [(0x1000110089901010, .force 5 53 (.force 10 15 (.force 14 6 (.fork 50 18 38)))),
    (0xe7fcead96004eee0, .force 16 31 (.force 12 4 (.force 20 24 (.fork 60 40 44)))),
    (0x10000, .force 18 50 (.force 12 4 (.force 6 9 (.force 10 14 (.fork 5 15 53)))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8010402024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8030400024a0002,
     True.intro⟩

public theorem win_240420010d_801040012420002 : Winning 25 0x240420010d 0x801040012420002 :=
  nodePacked 19 4 false
    [(0x84004000045010, .force 5 53 (.force 15 10 (.force 31 16 (.force 23 27 (.fork 63 43 47))))),
    (0xf778fb99e991aee0, .force 50 18 (.force 38 14 (.fork 4 12 55)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240428010d_801040212420002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240428010d_803040012420002,
     True.intro⟩

public theorem win_240420010d_801040202420002 : Winning 25 0x240420010d 0x801040202420002 :=
  nodePacked 49 4 false
    [(0x1010, .force 5 53 (.force 50 18 (.force 10 15 (.fork 14 6 38)))),
    (0xf778fb99e990aee0, .force 50 18 (.force 38 14 (.fork 4 12 55))),
    (0x84004000054000, .force 5 53 (.force 10 15 (.force 12 4 (.fork 9 6 11))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280440420b_124000208454,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280440420b_80124000208444,
     True.intro⟩

public theorem win_240420010d_802040102420002 : Winning 25 0x240420010d 0x802040102420002 :=
  nodePacked 33 4 false
    [(0xf7fcfbd8e9917ef0, .fork 48 15 18),
    (0x1000000048000, .force 12 4 (.force 9 6 (.force 11 10 (.fork 41 45 56))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260420010d_8020401024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260420010d_802040112420002,
     True.intro⟩

public theorem win_240420010d_803040002420002 : Winning 25 0x240420010d 0x803040002420002 :=
  nodePacked 33 4 false
    [(0x80004000055010, .force 5 53 (.force 10 15 (.force 11 9 (.fork 41 45 56)))),
    (0xf778fb99e990aee0, .force 50 18 (.force 38 14 (.fork 4 12 55)))]
    [19, 28, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260420010d_8030400024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260420010d_803040012420002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260420010d_807040002420002,
     True.intro⟩

public theorem win_2404211041_844180008210 : Winning 25 0x2404211041 0x844180008210 :=
  nodePacked 63 1 false
    [(0x7ff70b9a59dc6dae, .force 29 46 (.fork 17 25 51)),
    (0x8000000020000, .force 53 5 (.force 48 58 (.force 24 36 (.force 20 28 (.force 22 23 (.force 52 7 (.fork 60 40 56))))))),
    (0x700022000000, .force 17 51 (.force 53 5 (.force 18 19 (.force 48 58 (.force 3 33 (.fork 2 1 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2405301001_b0445000000010 : Winning 25 0x2405301001 0xb0445000000010 :=
  nodePacked 54 1 false
    [(0xff0fbb8b6aceefee, .fork 16 28 31),
    (0x90010000, .force 51 17 (.fork 60 40 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406001221_800444008000d00 : Winning 25 0x2406001221 0x800444008000d00 :=
  nodePacked 43 1 false
    [(0x2000000002002, .force 21 53 (.fork 17 29 51)),
    (0xf7fdb39bf1ffc0dc, .fork 13 1 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_2406640004_5044040010009 : Winning 25 0x2406640004 0x5044040010009 :=
  nodePacked 32 1 false
    [(0xdff8db900998dff0, .force 49 13 (.force 17 29 (.fork 33 1 35))),
    (0x20020000, .force 5 53 (.force 7 52 (.force 4 6 (.force 20 23 (.force 33 35 (.force 41 45 (.force 1 61 (.fork 13 9 49)))))))),
    (0x2000200090000000, .force 33 35 (.force 49 13 (.fork 17 1 29))),
    (0x800000000, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [1, 13, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506640004_504404001000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506640004_5044040012009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506640004_5044240010009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506640004_7044040010009,
     True.intro⟩

public theorem win_2406640004_5044040030008 : Winning 25 0x2406640004 0x5044040030008 :=
  nodePacked 51 0 false
    [(0xee62db0aa0086f72, .force 7 52 (.force 27 24 (.force 39 15 (.fork 23 20 55)))),
    (0x90200000000080, .force 5 53 (.force 27 24 (.force 13 49 (.force 15 39 (.force 0 10 (.force 12 14 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))),
    (0x100009019901000, .force 49 13 (.force 53 5 (.force 57 61 (.force 54 60 (.fork 52 7 55))))),
    (0x8000, .force 49 13 (.force 7 52 (.force 23 20 (.force 53 5 (.force 55 39 (.force 57 61 (.force 59 63 (.force 56 58 (.fork 41 9 11))))))))),
    (0x1000000000000000, .force 49 13 (.force 52 7 (.force 53 5 (.force 55 54 (.force 27 24 (.force 15 39 (.force 63 59 (.force 31 47 (.fork 19 23 28)))))))))]
    [0, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002608444_40040004005039,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002608444_40040004005138,
     True.intro⟩

public theorem win_2406640004_5044140010008 : Winning 25 0x2406640004 0x5044140010008 :=
  nodePacked 0 1 false
    [(0xfff0fb9a9998fff2, .fork 17 29 51),
    (0x8000000020000, .force 49 13 (.force 5 53 (.force 7 52 (.force 10 15 (.fork 6 4 14))))),
    (0x2000020000000, .force 51 17 (.force 5 53 (.force 15 10 (.fork 27 24 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406640004_7044040010008 : Winning 25 0x2406640004 0x7044040010008 :=
  nodePacked 51 0 false
    [(0xfff0fb9a9998fff2, .fork 17 0 29),
    (0x20000, .force 7 52 (.force 27 24 (.force 39 15 (.fork 23 20 55)))),
    (0x120000000, .force 0 17 (.force 27 24 (.force 15 39 (.fork 5 10 53))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002608444_40040004007019,
     True.intro⟩

public theorem win_240a208108_80040000210b1 : Winning 25 0x240a208108 0x80040000210b1 :=
  nodePacked 6 1 false
    [(0xfff6ff9bf0dd6e06, .fork 26 24 48),
    (0x1000005000000, .force 59 42 (.force 43 11 (.force 23 63 (.force 19 31 (.fork 22 20 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241420000d_401024a0102 : Winning 25 0x241420000d 0x401024a0102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd8e9917ef0, .force 18 50 (.fork 48 15 33)),
    (0x1000000008000, .force 50 18 (.force 16 31 (.force 38 14 (.force 4 55 (.force 36 39 (.fork 20 24 52)))))),
    (0x4000000040000, .force 16 31 (.force 15 48 (.fork 5 10 53)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048014208088_88200a482800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048014208088_80080200a482800,
     True.intro⟩

public theorem win_241420000d_403024a0002 : Winning 25 0x241420000d 0x403024a0002 :=
  nodePacked 49 4 false
    [(0xf7f0fbd8e9907ef0, .force 48 15 (.fork 50 18 51)),
    (0x5000000048000, .force 16 31 (.force 20 24 (.force 53 5 (.force 60 40 (.force 57 61 (.force 54 51 (.force 55 52 (.force 4 38 (.fork 12 8 44))))))))),
    (0x8000000010000, .force 18 50 (.force 5 53 (.fork 15 10 48)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000418708008_10480000c08a0001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000418708008_12080000c08a0001,
     True.intro⟩

public theorem win_241420000d_10400024a0102 : Winning 25 0x241420000d 0x10400024a0102 :=
  nodePacked 59 4 false
    [(0x7398fb99e9903a90, .force 5 53 (.force 10 15 (.force 14 6 (.fork 50 18 38)))),
    (0x8460000000008460, .force 50 18 (.force 16 31 (.force 38 14 (.force 4 55 (.force 36 39 (.fork 20 24 52)))))),
    (0x14000, .force 18 50 (.force 5 53 (.force 15 10 (.force 11 7 (.force 27 43 (.force 41 56 (.force 33 45 (.force 35 32 (.force 38 44 (.fork 39 36 51)))))))))),
    (0x4004000040000, .force 16 31 (.force 5 53 (.force 10 15 (.force 6 14 (.force 12 9 (.force 60 44 (.fork 20 24 40)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048014208088_800008200a482800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048014208088_880000200a482800,
     True.intro⟩

public theorem win_241420000d_10402024a0002 : Winning 25 0x241420000d 0x10402024a0002 :=
  nodePacked 49 4 false
    [(0x7398fb99e9903a90, .force 5 53 (.force 10 15 (.force 14 6 (.fork 50 18 38)))),
    (0x8460000000008460, .force 50 18 (.force 16 31 (.force 38 14 (.force 20 24 (.force 36 39 (.fork 4 52 55)))))),
    (0x4000000044000, .force 16 31 (.force 20 24 (.force 5 53 (.force 60 40 (.force 12 44 (.force 6 9 (.fork 4 7 8))))))),
    (0x4000010000, .force 18 50 (.force 5 53 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000418708008_10480000848a0001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000418708008_12080000848a0001,
     True.intro⟩

public theorem win_241420000d_20401024a0002 : Winning 25 0x241420000d 0x20401024a0002 :=
  nodePacked 33 4 false
    [(0xf7f8fbd8e991fef0, .fork 18 48 50),
    (0x5000000040000, .force 16 31 (.force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261420000d_20401024a0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261420000d_8020401024a0002,
     True.intro⟩

public theorem win_241420000d_30400024a0002 : Winning 25 0x241420000d 0x30400024a0002 :=
  nodePacked 33 4 false
    [(0xf7f00880e990bef0, .force 35 32 (.force 41 45 (.force 38 44 (.fork 50 14 18)))),
    (0xd15900044000, .force 16 31 (.force 41 45 (.force 11 56 (.force 15 7 (.fork 5 10 53))))),
    (0x8220000000000, .force 50 18 (.force 16 31 (.force 5 53 (.force 10 15 (.fork 14 6 38)))))]
    [8, 16, 50, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261420000d_30400024a0102,
     moveForcesPacked 18 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261424000d_70400024b0002),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261420000d_70400024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261420000d_8030400024a0002,
     True.intro⟩

public theorem win_241420000d_8000401024a0002 : Winning 25 0x241420000d 0x8000401024a0002 :=
  nodePacked 8 4 false
    [(0xf7f8fbd8e9917ef0, .force 18 50 (.fork 48 15 33)),
    (0x5000000048000, .force 16 31 (.force 12 4 (.force 20 24 (.fork 60 40 44))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8000403024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8020401024a0002,
     True.intro⟩

public theorem win_241420000d_8010400024a0002 : Winning 25 0x241420000d 0x8010400024a0002 :=
  nodePacked 8 4 false
    [(0x1000110089901010, .force 5 53 (.force 10 15 (.force 14 6 (.fork 50 18 38)))),
    (0xe7fcead96004eee0, .force 16 31 (.force 12 4 (.force 20 24 (.fork 60 40 44)))),
    (0x10000, .force 18 50 (.force 12 4 (.force 6 9 (.force 10 14 (.fork 5 15 53)))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8010402024a0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241420010d_8030400024a0002,
     True.intro⟩

public theorem win_2416204004_4000444040500040 : Winning 25 0x2416204004 0x4000444040500040 :=
  nodePacked 54 0 false
    [(0xbfbcbb9ba98f0fbb, .force 13 49 (.fork 15 12 48)),
    (0x300000000b000, .force 16 31 (.force 18 50 (.fork 17 19 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2416240008_80008000b1011 : Winning 25 0x2416240008 0x80008000b1011 :=
  nodePacked 8 1 false
    [(0xfff6ffd1e9d06ee6, .fork 48 15 33),
    (0x200008000, .force 2 50 (.force 22 30 (.fork 42 59 62)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2416240108_90008000b1011,
     True.intro⟩

public theorem win_2416240008_80008000b1101 : Winning 25 0x2416240008 0x80008000b1101 :=
  nodePacked 4 1 false
    [(0xfff6ffd1e9d06ee6, .fork 48 15 33),
    (0x200008000, .force 50 2 (.fork 38 14 55))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2416240018_90008000b1101,
     True.intro⟩

public theorem win_2416240008_90008000b1001 : Winning 25 0x2416240008 0x90008000b1001 :=
  nodePacked 32 1 false
    [(0xfff23302e8d0aee2, .force 50 2 (.force 42 47 (.fork 38 14 46))),
    (0x48c8000000004, .force 49 13 (.force 22 30 (.force 53 5 (.force 57 61 (.fork 41 9 60))))),
    (0x405000004000, .force 24 27 (.force 22 30 (.force 42 47 (.fork 2 50 62))))]
    [4, 8, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2516240008_90008000b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2516240008_90008000b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2516240008_90008010b1001,
     True.intro⟩

public theorem win_2422008211_8088444000201000 : Winning 25 0x2422008211 0x8088444000201000 :=
  nodePacked 59 1 false
    [(0x402000004002422, .force 41 57 (.force 45 33 (.force 60 30 (.force 20 40 (.force 52 36 (.fork 22 3 7)))))),
    (0x7375bb9bd9df49cc, .force 5 10 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2422008409_8088444000001020 : Winning 25 0x2422008409 0x8088444000001020 :=
  nodePacked 59 1 false
    [(0x7772bb9059da2bc6, .force 48 26 (.force 32 16 (.fork 33 18 35))),
    (0x5000b84054010, .force 21 17 (.force 7 11 (.force 1 2 (.force 41 61 (.fork 22 52 60)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_100120a402009_800e00404d000,
     True.intro⟩

public theorem win_2422008409_8808444000001020 : Winning 25 0x2422008409 0x8808444000001020 :=
  nodePacked 55 1 false
    [(0x2000200222006, .force 11 7 (.force 9 8 (.force 41 57 (.fork 26 48 56)))),
    (0x7775bb99dddd4bd0, .force 17 21 (.force 49 13 (.fork 1 2 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2422402201_8002464800001000 : Winning 25 0x2422402201 0x8002464800001000 :=
  nodePacked 44 1 false
    [(0x200022, .force 28 19 (.force 30 31 (.force 26 18 (.force 15 48 (.fork 45 60 61))))),
    (0x7fdda091dd9dcddc, .force 5 1 (.fork 21 17 53)),
    (0x20000200020000, .force 28 19 (.force 1 5 (.force 30 31 (.force 18 26 (.fork 2 3 50)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2433404001_8004444004081400,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2433404001_8404444004081000,
     True.intro⟩

public theorem win_2422402201_8002474000001000 : Winning 25 0x2422402201 0x8002474000001000 :=
  nodePacked 43 1 false
    [(0x7ff5a093dd9dcdfe, .fork 17 21 51),
    (0x220000, .force 1 5 (.force 2 3 (.force 18 50 (.force 28 19 (.fork 30 26 31))))),
    (0x8000000000000, .force 5 1 (.fork 21 17 53))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14244204408_10042e2100008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14244204408_1004ae2000008000,
     True.intro⟩

public theorem win_2422402201_80024e4000001000 : Winning 25 0x2422402201 0x80024e4000001000 :=
  nodePacked 40 1 false
    [(0x7ff5a093dd1dcdf6, .fork 17 21 51),
    (0x8000000220000, .force 28 19 (.force 60 20 (.force 30 31 (.fork 45 15 61))))]
    [3, 23, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2433400401_8401444004081000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2433400401_8420444004081000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2433400401_8404444004081000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2433400401_8400444004085000,
     True.intro⟩

public theorem win_2422402201_8002564000001000 : Winning 25 0x2422402201 0x8002564000001000 :=
  nodePacked 35 1 false
    [(0x6ff50093cd9dcdfe, .fork 17 21 51),
    (0x800000220000, .force 45 61 (.force 1 5 (.force 3 2 (.fork 19 28 51)))),
    (0x1008000000000000, .force 28 19 (.force 5 1 (.fork 21 17 53)))]
    [28, 40, 43, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_8002564010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_8002574000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_80025e4000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_8002764000001000,
     True.intro⟩

public theorem win_2422408041_8088444000001020 : Winning 25 0x2422408041 0x8088444000001020 :=
  nodePacked 59 1 false
    [(0x7776bb9301136f86, .force 28 19 (.force 30 31 (.fork 26 18 48))),
    (0x808800018, .force 21 17 (.force 26 48 (.force 31 16 (.fork 30 18 28)))),
    (0x10000d40c0000, .force 7 52 (.force 3 11 (.force 1 2 (.force 21 17 (.fork 41 60 61)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_102c001224008_800220e00b000,
     True.intro⟩

public theorem win_2422408041_8808444000001020 : Winning 25 0x2422408041 0x8808444000001020 :=
  nodePacked 55 1 false
    [(0x7767bb1bdd0d6f1e, .force 21 17 (.force 23 20 (.fork 7 39 52))),
    (0x10008000b20080, .force 26 48 (.force 30 18 (.fork 28 19 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2422808009_808844c000001000 : Winning 25 0x2422808009 0x808844c000001000 :=
  nodePacked 59 1 false
    [(0x7757bb1bdd5d6bd6, .force 21 17 (.fork 5 10 53)),
    (0x20000000020420, .force 2 1 (.force 18 50 (.fork 48 26 33)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_1000242401481_1000222004008a08,
     True.intro⟩

public theorem win_2422808009_880844c000001000 : Winning 25 0x2422808009 0x880844c000001000 :=
  nodePacked 55 1 false
    [(0x7757bb1bdd5d6bd6, .force 21 17 (.fork 5 10 53)),
    (0x20000000220420, .force 2 1 (.force 18 50 (.fork 48 26 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2442010049_4004661010 : Winning 25 0x2442010049 0x4004661010 :=
  nodePacked 55 1 false
    [(0x73523b8018002ea6, .force 32 48 (.force 42 47 (.force 59 8 (.force 51 63 (.fork 35 19 33))))),
    (0x8c00c400a0088100, .force 13 49 (.force 32 48 (.force 33 35 (.force 41 45 (.force 9 57 (.fork 1 2 5)))))),
    (0x21001001000000, .force 1 2 (.force 13 49 (.force 5 9 (.force 15 10 (.force 45 60 (.force 33 41 (.force 35 32 (.force 51 19 (.force 39 27 (.fork 7 11 23)))))))))),
    (0x8000900000000, .force 1 2 (.force 13 49 (.force 9 5 (.force 41 57 (.force 45 33 (.force 60 15 (.force 20 40 (.force 28 24 (.fork 29 31 61))))))))),
    (0x200000000, .force 1 2 (.force 32 48 (.force 13 49 (.force 9 5 (.force 41 57 (.force 42 47 (.force 59 8 (.force 43 40 (.fork 63 23 51)))))))))]
    [14, 20, 23, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000880621480_800a000098029,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000880621480_800200009802b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000880621480_800200009802d,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000880621480_8002008098029,
     True.intro⟩

public theorem win_2442010049_4004665000 : Winning 25 0x2442010049 0x4004665000 :=
  nodePacked 50 1 false
    [(0xff70ff9ab9080fa6, .force 48 32 (.fork 49 13 51)),
    (0x8000, .force 13 49 (.force 32 48 (.force 33 35 (.force 41 45 (.force 9 57 (.fork 1 2 5)))))),
    (0x9000100000000, .force 1 2 (.force 13 49 (.force 5 9 (.force 15 10 (.fork 7 4 11))))),
    (0x2000000000000, .force 1 2 (.force 32 48 (.force 33 35 (.force 41 45 (.force 9 57 (.force 5 13 (.force 15 10 (.fork 7 4 11))))))))]
    [4, 13, 20, 23, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000888621080_800a000098029,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000888621080_800b000098009,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000888621080_800a00009800b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000888621080_800a00009800d,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000888621080_800a000098409,
     True.intro⟩

end TicTacToe.Qubic
