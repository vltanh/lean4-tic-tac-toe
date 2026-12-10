module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_50044100c_d0000000b0001 : Winning 26 0x50044100c 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xbbf0bbfabbb0a9b2, .force 26 30 (.force 6 9 (.force 10 14 (.fork 42 58 62)))),
    (0x240, .force 33 35 (.force 41 60 (.force 37 45 (.fork 42 47 62)))),
    (0x4400440044004400, .force 6 9 (.force 35 33 (.force 41 60 (.fork 38 44 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50048100c_b000000070001 : Winning 26 0x50048100c 0xb000000070001 :=
  nodePacked 50 1 false
    [(0x1000120012000002, .force 33 35 (.force 6 9 (.force 42 62 (.fork 38 46 54)))),
    (0xeff0edf8edb0eff0, .force 60 41 (.fork 28 25 44))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20a8c40008_172b0000,
     True.intro⟩

public theorem win_50048100c_d000000070001 : Winning 26 0x50048100c 0xd000000070001 :=
  nodePacked 49 1 false
    [(0xeff0edfaedb0eff2, .force 60 41 (.fork 28 25 44)),
    (0x1000120012000000, .force 6 9 (.force 42 62 (.fork 38 46 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_502083008_b000000070001 : Winning 26 0x502083008 0xb000000070001 :=
  nodePacked 50 1 false
    [(0x242, .force 33 35 (.force 15 14 (.force 7 11 (.force 22 28 (.force 37 52 (.fork 41 45 60)))))),
    (0xedf0fdf8eca0cdb4, .force 9 6 (.force 22 28 (.fork 41 57 60))),
    (0x11500000, .force 9 6 (.force 41 57 (.force 33 35 (.force 1 5 (.force 45 37 (.fork 61 21 29)))))),
    (0x1200020000000000, .force 14 15 (.force 6 9 (.force 22 28 (.fork 38 26 54))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_50282c1000_d7410000,
     True.intro⟩

public theorem win_503041008_d0000000b0001 : Winning 26 0x503041008 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xedf0fd7a30306db6, .force 26 27 (.force 9 6 (.force 22 30 (.fork 41 57 60)))),
    (0x12000080ccc08240, .force 35 33 (.force 37 13 (.force 42 47 (.force 8 59 (.force 38 46 (.force 44 41 (.fork 40 36 56))))))),
    (0x20000000000, .force 35 33 (.force 37 13 (.force 42 47 (.force 8 59 (.force 38 46 (.force 40 56 (.fork 36 39 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_503041200_d0000000b0001 : Winning 26 0x503041200 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xedb0ddd0fcf0cdf6, .force 37 13 (.force 41 57 (.fork 33 35 45))),
    (0x1200020000000008, .force 35 33 (.force 37 13 (.force 42 47 (.force 8 59 (.force 10 11 (.fork 26 27 58)))))),
    (0x40202a00002000, .force 3 6 (.force 26 27 (.force 22 30 (.fork 41 57 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_514041008_d0000000b0001 : Winning 26 0x514041008 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xeff0edfaabb0eff6, .force 60 44 (.fork 22 30 41)),
    (0x40400000, .force 35 33 (.force 44 60 (.force 38 41 (.force 42 46 (.force 37 47 (.fork 36 39 40)))))),
    (0x120000000000, .force 30 22 (.force 29 31 (.force 46 63 (.force 42 38 (.force 14 62 (.force 6 9 (.fork 10 2 58))))))),
    (0x1000000000000000, .force 35 33 (.force 30 22 (.force 29 31 (.force 46 63 (.force 42 38 (.force 47 37 (.force 45 44 (.force 14 62 (.force 61 13 (.force 6 9 (.fork 10 2 58)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_584001009_8021842000008000 : Winning 26 0x584001009 0x8021842000008000 :=
  nodePacked 58 1 false
    [(0x7bd659d07bd46ff6, .force 21 16 (.force 35 33 (.fork 51 17 19))),
    (0x8220a000b0000, .force 2 1 (.force 50 18 (.force 6 9 (.fork 14 10 38))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_14004c00083_b0000e0000200008,
     True.intro⟩

public theorem win_584001009_8401842000008000 : Winning 26 0x584001009 0x8401842000008000 :=
  nodePacked 53 1 false
    [(0x7bd67bd07bf56ff6, .force 51 17 (.fork 35 19 33)),
    (0x8000a000a0000, .force 2 1 (.force 50 18 (.force 14 38 (.fork 6 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200401a_84004004210004 : Winning 26 0x60200401a 0x84004004210004 :=
  nodePacked 31 0 false
    [(0x9000900000001, .force 49 17 (.force 13 37 (.force 15 12 (.force 5 9 (.fork 7 6 11))))),
    (0xff70ffb079d4bfe0, .force 17 49 (.force 35 32 (.fork 51 0 19))),
    (0x2000000020000, .force 35 32 (.force 19 51 (.force 48 18 (.force 23 27 (.force 63 43 (.force 15 47 (.force 13 12 (.force 5 9 (.fork 7 6 11))))))))),
    (0x80000, .force 48 18 (.force 17 49 (.force 0 51 (.force 12 8 (.force 9 6 (.fork 13 5 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200401a_84004084200004 : Winning 26 0x60200401a 0x84004084200004 :=
  nodePacked 16 0 false
    [(0x1000940440001, .force 49 17 (.force 13 37 (.force 15 12 (.force 5 9 (.fork 7 6 11))))),
    (0xff7affb0399abfe0, .force 48 18 (.fork 32 0 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_60240000b_4020004240804 : Winning 26 0x60240000b 0x4020004240804 :=
  nodePacked 56 4 false
    [(0xfef1fdb97998b7f0, .fork 17 49 51),
    (0x2000000020000, .force 19 28 (.fork 35 32 51)),
    (0x8000000000000, .force 49 17 (.force 37 13 (.force 52 7 (.force 48 60 (.fork 32 16 35)))))]
    [14, 16, 31, 38] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d600_2000004084202022,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d600_4084202032,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d600_80004084202022,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d600_24084202022,
     True.intro⟩

public theorem win_60240000b_4020004244004 : Winning 26 0x60240000b 0x4020004244004 :=
  nodePacked 38 4 false
    [(0xfef1fdb97998b3b0, .fork 17 49 51),
    (0xa000000020400, .force 6 54 (.force 42 46 (.force 8 59 (.fork 12 4 9))))]
    [6, 11, 16, 31, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440060b_4024000244044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440060b_4024800204044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440060b_4024000204054,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440060b_84024000204044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440060b_4124000204044,
     True.intro⟩

public theorem win_60240000b_4020004250004 : Winning 26 0x60240000b 0x4020004250004 :=
  nodePacked 31 4 false
    [(0xfef1fdb97998b7f0, .fork 17 49 51),
    (0xa000000020000, .force 19 28 (.force 23 27 (.force 63 43 (.force 15 47 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))))))]
    [11, 14, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420000d_20400024a0102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420000d_20400024a2002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420000d_20420024a0002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61420000d_8020400024a0002,
     True.intro⟩

public theorem win_60240000b_4020084240004 : Winning 26 0x60240000b 0x4020084240004 :=
  nodePacked 16 4 false
    [(0xfefafdb0799ab7f0, .fork 32 35 48),
    (0x1000900000000, .fork 17 49 51)]
    [11, 14, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020084240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020084244004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4024084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_104020084240004,
     True.intro⟩

public theorem win_60240000b_4024004240004 : Winning 26 0x60240000b 0x4024004240004 :=
  nodePacked 14 4 false
    [(0xfe71edb17998b7e0, .fork 17 49 51),
    (0x2100000020000, .force 35 32 (.fork 19 28 51)),
    (0x8000000000000, .force 49 17 (.force 13 37 (.force 5 9 (.fork 15 10 12))))]
    [4, 11, 16, 31, 35, 55, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_4024004240014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_4024004240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_4024004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_4024084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_4024804240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_84024004240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240400b_104024004240004,
     True.intro⟩

public theorem win_60240000b_104020004240004 : Winning 26 0x60240000b 0x104020004240004 :=
  nodePacked 11 4 false
    [(0xfef3fdb06992b7f0, .force 19 28 (.fork 35 32 51)),
    (0x8000910080000, .force 7 15 (.force 37 52 (.fork 49 13 17)))]
    [14, 16, 31, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104020004244004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104020004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104020084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240080b_104024004240004,
     True.intro⟩

public theorem win_614002005_2002002480082 : Winning 26 0x614002005 0x2002002480082 :=
  nodePacked 52 3 false
    [(0x9000800000008, .force 50 18 (.force 38 14 (.force 42 46 (.force 58 10 (.force 21 63 (.force 55 4 (.fork 54 53 62))))))),
    (0xffe0ffd0e9b2df70, .force 32 35 (.force 48 16 (.fork 18 3 50))),
    (0x100010000, .force 18 50 (.force 48 3 (.force 60 56 (.force 12 44 (.force 36 24 (.fork 4 8 20)))))),
    (0x4000000040000, .force 32 35 (.force 51 17 (.force 16 48 (.force 20 24 (.force 4 36 (.force 12 8 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614002005_12002002480002 : Winning 26 0x614002005 0x12002002480002 :=
  nodePacked 7 3 false
    [(0x9000900000008, .force 50 18 (.force 14 38 (.force 12 15 (.force 6 10 (.fork 4 5 8))))),
    (0xffe0ffd0e9b2df70, .force 18 50 (.force 32 35 (.fork 48 3 16))),
    (0x10000, .force 51 17 (.force 18 50 (.force 3 48 (.force 15 11 (.force 10 5 (.fork 14 6 12)))))),
    (0x4000000040000, .force 32 35 (.force 16 48 (.force 51 17 (.force 20 24 (.force 60 40 (.force 12 44 (.force 14 15 (.force 6 10 (.fork 4 5 8)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120040c041_1000007041008 : Winning 26 0x120040c041 0x1000007041008 :=
  nodePacked 27 1 false
    [(0xffbeffadf0bb2b92, .force 38 54 (.fork 10 2 5)),
    (0x424, .force 38 54 (.fork 39 37 51)),
    (0x40004000000000, .force 51 39 (.fork 10 2 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_120040c041_100000d041008 : Winning 26 0x120040c041 0x100000d041008 :=
  nodePacked 25 1 false
    [(0xfffeffedf0bb2b92, .fork 10 2 5),
    (0x424, .force 28 19 (.force 38 54 (.force 37 39 (.force 13 49 (.force 45 41 (.force 29 61 (.fork 30 31 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1200609001_1011004000040018 : Winning 26 0x1200609001 0x1011004000040018 :=
  nodePacked 56 1 false
    [(0x20000000006666, .force 23 20 (.force 63 42 (.force 31 47 (.force 19 27 (.force 25 28 (.fork 29 17 46)))))),
    (0xe4000c0000800080, .force 13 14 (.force 5 10 (.force 1 9 (.force 49 17 (.fork 37 25 53))))),
    (0xacef3adff1b0900, .force 14 13 (.force 10 5 (.force 42 63 (.fork 2 6 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1200609001_1101004000040018 : Winning 26 0x1200609001 0x1101004000040018 :=
  nodePacked 52 1 false
    [(0xeeceff8dff9b6b46, .force 37 7 (.fork 5 10 53)),
    (0x200000000004a0, .force 23 20 (.force 63 42 (.force 31 47 (.force 19 27 (.force 28 25 (.fork 29 30 46)))))),
    (0x2000000000, .force 14 13 (.force 42 63 (.force 10 5 (.fork 2 6 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1208208009_9000007021000 : Winning 26 0x1208208009 0x9000007021000 :=
  nodePacked 38 1 false
    [(0xffd0ff0df0dd6bd6, .force 37 39 (.fork 5 10 53)),
    (0x2000a000000420, .force 11 7 (.force 43 59 (.fork 63 23 42)))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2422808009_808844c000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2422808009_880844c000001000,
     True.intro⟩

public theorem win_120e208000_1040001041048 : Winning 26 0x120e208000 0x1040001041048 :=
  nodePacked 9 0 false
    [(0xfdf6d90df0db6db7, .force 41 57 (.force 37 45 (.fork 39 38 51))),
    (0x20822e000000000, .force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120e208000_1040001041208 : Winning 26 0x120e208000 0x1040001041208 :=
  nodePacked 6 0 false
    [(0x8000000020020001, .force 39 51 (.force 38 37 (.force 22 54 (.force 23 20 (.fork 31 16 19))))),
    (0x7ffef3ec00006db6, .force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30)))),
    (0x801d0d90000, .force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.fork 39 38 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404001029_446101000400 : Winning 26 0x1404001029 0x446101000400 :=
  nodePacked 47 1 false
    [(0xffff3b8afaffe006, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 2 1 (.force 18 50 (.force 22 30 (.force 17 51 (.force 19 16 (.force 60 41 (.fork 28 25 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404001029_c46001000400 : Winning 26 0x1404001029 0xc46001000400 :=
  nodePacked 32 1 false
    [(0xfff70b80faf5ebd6, .force 51 17 (.fork 35 19 33)),
    (0x8200a000a0000, .force 44 40 (.force 6 9 (.fork 4 7 8)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504001029_d46001000400,
     True.intro⟩

public theorem win_1404209001_1044000124010 : Winning 26 0x1404209001 0x1044000124010 :=
  nodePacked 41 1 false
    [(0x6000000000400006, .force 10 5 (.force 11 56 (.force 9 8 (.fork 3 6 7)))),
    (0x100000000000cc8, .force 31 16 (.force 61 1 (.force 63 47 (.force 29 46 (.force 45 13 (.fork 30 28 60)))))),
    (0x9efef9abfb8d2320, .force 1 61 (.force 3 2 (.fork 11 7 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404210011_446180000400 : Winning 26 0x1404210011 0x446180000400 :=
  nodePacked 47 1 false
    [(0xf7ee3b8a68cee0ee, .force 12 8 (.force 24 48 (.fork 20 28 52))),
    (0x801000003001b00, .force 20 52 (.force 22 23 (.force 18 30 (.fork 17 19 51)))),
    (0x10000010100000, .force 17 51 (.force 12 8 (.force 24 48 (.fork 25 27 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404409001_1001444002004000 : Winning 26 0x1404409001 0x1001444002004000 :=
  nodePacked 52 1 false
    [(0xa7eebbabb9af2eee, .fork 4 8 20),
    (0x100010, .force 7 37 (.force 3 11 (.force 2 1 (.fork 18 30 50)))),
    (0x800000000000000, .force 8 4 (.force 10 5 (.force 7 37 (.fork 11 3 9)))),
    (0x4000000000000000, .force 30 18 (.fork 4 8 20))]
    [8, 30] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2001619004_800000000680002b,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2001619004_800000000600202b,
     True.intro⟩

public theorem win_1404409001_1001444040004000 : Winning 26 0x1404409001 0x1001444040004000 :=
  nodePacked 62 1 false
    [(0xa6ee3b8ab9af2a0e, .force 4 8 (.force 52 20 (.force 7 37 (.fork 5 6 10)))),
    (0x800000000000530, .force 51 17 (.force 27 39 (.force 25 24 (.force 19 28 (.force 3 35 (.force 2 1 (.force 9 6 (.force 41 57 (.fork 11 7 56))))))))),
    (0x8021001000c0, .force 8 4 (.force 51 17 (.force 27 39 (.force 24 25 (.force 56 40 (.force 11 41 (.force 43 59 (.fork 10 5 9))))))))]
    [25, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2000619204_800000000600202b,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2000619204_700202b,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2000619204_e00202b,
     True.intro⟩

public theorem win_1404409001_1011444000004000 : Winning 26 0x1404409001 0x1011444000004000 :=
  nodePacked 56 1 false
    [(0xaeeea0a3bbbf20ce, .force 10 5 (.force 11 41 (.fork 8 4 9))),
    (0x4000010000000110, .force 30 18 (.force 51 17 (.force 27 39 (.force 25 24 (.force 19 28 (.force 3 35 (.fork 11 7 41))))))),
    (0x1a0800000e20, .force 51 17 (.force 27 39 (.force 8 4 (.fork 24 25 40))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2008619004_700202b,
     True.intro⟩

public theorem win_1404409001_1101444000004000 : Winning 26 0x1404409001 0x1101444000004000 :=
  nodePacked 52 1 false
    [(0xaeeebbabbbaf2eee, .fork 4 8 20),
    (0x4000000000100110, .force 30 18 (.force 7 37 (.force 3 11 (.force 51 17 (.force 19 35 (.force 27 39 (.fork 25 24 28)))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_2001619004_e00202b,
     True.intro⟩

public theorem win_1406001021_400446100000100 : Winning 26 0x1406001021 0x400446100000100 :=
  nodePacked 47 1 false
    [(0xfbfe3b8af0ffeede, .fork 24 27 48),
    (0x1000009000000, .force 17 51 (.force 21 29 (.force 31 16 (.fork 15 10 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1406001021_400c46000000100 : Winning 26 0x1406001021 0x400c46000000100 :=
  nodePacked 32 1 false
    [(0xfbfe0b8af8feeede, .fork 48 16 24),
    (0x200000010000, .force 44 40 (.fork 24 27 48)),
    (0x1000001000000, .force 15 10 (.force 13 14 (.force 17 51 (.force 33 35 (.fork 1 9 49)))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1506001021_400d46000000100,
     True.intro⟩

public theorem win_1406200011_446100100100 : Winning 26 0x1406200011 0x446100100100 :=
  nodePacked 47 1 false
    [(0xfff73b8ad9cdfeee, .fork 17 29 51),
    (0x8000020020000, .force 24 27 (.force 12 48 (.force 31 16 (.force 15 63 (.force 5 10 (.force 13 14 (.force 9 1 (.fork 6 3 7))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1406200011_c46000100100 : Winning 26 0x1406200011 0xc46000100100 :=
  nodePacked 32 1 false
    [(0xfffe0b8a79cefeee, .fork 16 31 48),
    (0x1200080010000, .force 44 40 (.fork 17 29 51))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1506200011_d46000100100,
     True.intro⟩

public theorem win_1407200001_446108100000 : Winning 26 0x1407200001 0x446108100000 :=
  nodePacked 47 1 false
    [(0xfff73b8ad0cdfffe, .fork 17 29 51),
    (0x8000020020000, .force 12 48 (.force 8 4 (.force 56 40 (.force 41 11 (.force 1 61 (.force 9 57 (.fork 3 2 6)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1407200001_c46008100000 : Winning 26 0x1407200001 0xc46008100000 :=
  nodePacked 32 1 false
    [(0xfffe0b8af0ceeffe, .fork 48 12 16),
    (0x1200000011000, .force 44 40 (.fork 17 29 51))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1507200001_d46008100000,
     True.intro⟩

public theorem win_180040d001_124001002018 : Winning 26 0x180040d001 0x124001002018 :=
  nodePacked 21 1 false
    [(0xfffe1a7fe1f0b82, .force 42 63 (.force 2 62 (.fork 10 5 6))),
    (0x7000000000800464, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 29 28 46))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 46 29 (.fork 30 18 62))))))),
    (0x80000000000, .force 23 20 (.force 42 63 (.force 2 62 (.fork 10 5 6)))),
    (0x8000000000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 34 33 (.force 42 47 (.force 2 62 (.force 50 18 (.fork 51 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800449001_1126200000008 : Winning 26 0x1800449001 0x1126200000008 :=
  nodePacked 45 1 false
    [(0xeffecd85bbbb6ff6, .fork 30 26 60),
    (0x1000000044000000, .force 10 5 (.force 14 13 (.force 2 6 (.force 34 50 (.force 42 62 (.force 51 17 (.force 39 27 (.force 47 43 (.fork 63 21 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800449001_1324200000008 : Winning 26 0x1800449001 0x1324200000008 :=
  nodePacked 37 1 false
    [(0xffee0d85ffab6e66, .force 4 8 (.fork 52 7 20)),
    (0x10000000100190, .force 5 10 (.force 21 53 (.force 26 30 (.force 31 16 (.fork 63 42 47)))))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3800449001_1724200000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3800449001_1b24200000008,
     True.intro⟩

public theorem win_1800609001_1124000040018 : Winning 26 0x1800609001 0x1124000040018 :=
  nodePacked 33 1 false
    [(0x7bda6980ff9b6bc2, .force 5 10 (.force 37 53 (.force 32 34 (.fork 42 47 63)))),
    (0x8420040000000424, .force 34 32 (.force 17 51 (.force 25 29 (.force 49 1 (.fork 13 14 37))))),
    (0x4802500000000, .force 14 13 (.force 42 63 (.force 2 62 (.fork 10 5 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800609001_1124200000018 : Winning 26 0x1800609001 0x1124200000018 :=
  nodePacked 18 1 false
    [(0x7ffe49853b9a6fe6, .force 26 30 (.force 31 16 (.fork 63 42 47))),
    (0x8000c4010000, .force 14 13 (.force 42 63 (.force 2 62 (.fork 10 5 6)))),
    (0x8000040000000000, .force 26 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1800649001_1126200000018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1800649001_1324200000018,
     True.intro⟩

public theorem win_1802009401_124001002220 : Winning 26 0x1802009401 0x124001002220 :=
  nodePacked 1 2 false
    [(0x1801001059080c, .force 8 4 (.force 42 59 (.force 26 58 (.force 37 48 (.force 47 32 (.fork 63 21 31)))))),
    (0x100002004000190, .force 3 2 (.force 51 19 (.force 17 34 (.force 21 29 (.force 39 27 (.force 43 47 (.fork 63 23 42))))))),
    (0xfee7ec87e8a64040, .force 4 8 (.force 52 20 (.force 3 2 (.force 7 11 (.force 19 51 (.fork 22 28 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802114001_4124104000800 : Winning 26 0x1802114001 0x4124104000800 :=
  nodePacked 56 1 false
    [(0xeefbeca6e8eea6fe, .force 24 28 (.fork 40 8 60)),
    (0x11001100, .force 60 40 (.fork 52 4 48)),
    (0x1000010000000000, .force 4 52 (.force 24 28 (.fork 12 8 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802114001_104124104000000 : Winning 26 0x1802114001 0x104124104000000 :=
  nodePacked 11 1 false
    [(0xeeeaeda6e8eea6ee, .force 4 52 (.force 12 8 (.fork 24 28 48))),
    (0x110, .force 24 28 (.force 12 48 (.force 15 13 (.force 3 7 (.force 6 9 (.fork 2 1 10)))))),
    (0x1011000000001000, .force 28 24 (.force 22 19 (.force 21 23 (.force 29 17 (.force 42 63 (.force 62 2 (.fork 30 31 46))))))),
    (0x11000000, .force 4 52 (.force 60 40 (.force 8 12 (.force 10 9 (.force 2 6 (.force 3 1 (.fork 15 5 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802c08008_802e200001000 : Winning 26 0x1802c08008 0x802e200001000 :=
  nodePacked 45 0 false
    [(0x7ff7500465376ff7, .force 63 43 (.force 31 47 (.fork 19 27 28))),
    (0x90080000, .force 21 20 (.force 29 17 (.force 63 43 (.force 61 13 (.fork 60 30 62))))),
    (0x80008d0108000000, .force 28 19 (.force 30 60 (.force 29 31 (.fork 21 17 20))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802c08008_822e000001000 : Winning 26 0x1802c08008 0x822e000001000 :=
  nodePacked 33 0 false
    [(0x6ff7450565376ff7, .force 19 28 (.force 31 27 (.fork 63 43 47))),
    (0x9000980098080000, .force 7 11 (.force 20 21 (.force 4 52 (.force 5 6 (.force 0 10 (.force 32 34 (.fork 48 16 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1804009801_7124000004000 : Winning 26 0x1804009801 0x7124000004000 :=
  nodePacked 51 1 false
    [(0xfff0eda7fbf72776, .fork 3 7 19),
    (0x80088, .force 10 5 (.fork 8 4 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_1804009801_d124000004000 : Winning 26 0x1804009801 0xd124000004000 :=
  nodePacked 49 1 false
    [(0xfff0eda7fbff2016, .force 10 5 (.force 9 8 (.fork 3 6 7))),
    (0x108, .force 10 5 (.force 42 58 (.force 63 21 (.force 46 29 (.force 47 31 (.force 43 39 (.force 37 32 (.force 27 59 (.fork 25 13 24))))))))),
    (0x6e0, .force 4 8 (.force 20 52 (.force 60 40 (.force 30 45 (.force 22 18 (.force 21 23 (.force 31 16 (.fork 63 42 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a00c08008_822e000001000 : Winning 26 0x1a00c08008 0x822e000001000 :=
  nodePacked 25 0 false
    [(0x6ff7450565376ff7, .force 19 28 (.force 31 27 (.fork 63 43 47))),
    (0x9000980098080000, .force 7 11 (.force 20 21 (.force 4 52 (.force 5 6 (.force 0 10 (.force 32 34 (.fork 48 16 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c00209001_1164000020010 : Winning 26 0x1c00209001 0x1164000020010 :=
  nodePacked 3 1 false
    [(0x2000200006666, .force 7 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0xfffce0a1ffdd0980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c00209009_1174000020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c00209009_11e4000020010,
     True.intro⟩

public theorem win_1c00209001_1174000000010 : Winning 26 0x1c00209001 0x1174000000010 :=
  nodePacked 43 1 false
    [(0xfff66023f7dd6fee, .force 51 17 (.fork 39 27 47)),
    (0x8000000020000, .force 13 14 (.force 5 10 (.force 9 1 (.force 47 39 (.force 37 53 (.force 63 31 (.fork 3 6 23))))))),
    (0x808008000000, .force 14 13 (.force 10 5 (.force 6 2 (.force 51 17 (.fork 3 9 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c00209001_11e4000000010 : Winning 26 0x1c00209001 0x11e4000000010 :=
  nodePacked 40 1 false
    [(0xeff6e02177016fe6, .force 51 17 (.force 27 39 (.force 19 3 (.force 23 31 (.fork 20 22 60))))),
    (0x1008008088dc0008, .force 13 14 (.force 5 10 (.force 1 9 (.force 37 53 (.force 33 32 (.fork 49 17 25)))))),
    (0x200020000, .force 13 14 (.force 5 10 (.force 1 9 (.force 37 53 (.force 20 60 (.force 22 23 (.force 25 49 (.force 19 28 (.fork 3 2 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000201429_20044004008012 : Winning 26 0x2000201429 0x20044004008012 :=
  nodePacked 60 2 false
    [(0xefdbb09bfb0f2bc4, .force 20 40 (.fork 22 23 41)),
    (0x10000100000, .force 44 28 (.force 6 9 (.force 41 22 (.force 45 33 (.force 46 47 (.force 63 29 (.force 14 2 (.fork 62 30 61)))))))),
    (0x80000c00000, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 9 6 11)))))),
    (0x20000000000, .force 44 28 (.force 9 6 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 11 56))))))]
    [14, 34, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000402228009_8064820010002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000402228009_8074020010002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000402228009_80e4020010002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000402228009_8164020010002,
     True.intro⟩

public theorem win_2000209049_8000d00284 : Winning 26 0x2000209049 0x8000d00284 :=
  nodePacked 55 1 false
    [(0xbf5ffb5fff0f6912, .fork 5 10 53),
    (0x4020000000000420, .force 42 63 (.fork 4 8 38))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_6000601281_1800800000e022,
     True.intro⟩

public theorem win_2000209049_d004004210 : Winning 26 0x2000209049 0xd004004210 :=
  nodePacked 50 1 false
    [(0xffcbff0ffbcf2986, .fork 5 10 53),
    (0x20000000000420, .force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6001608018_81001000007044,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6001608018_81001000007440,
     True.intro⟩

public theorem win_2000209049_1000d000004210 : Winning 26 0x2000209049 0x1000d000004210 :=
  nodePacked 20 1 false
    [(0xffcbff0ffbcf2986, .fork 5 10 53),
    (0x24000000000420, .force 26 48 (.force 60 40 (.fork 22 23 41)))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2000229209_2220204000842,
     True.intro⟩

public theorem win_2000229009_800d00e000000 : Winning 26 0x2000229009 0x800d00e000000 :=
  nodePacked 24 1 false
    [(0xffd3ff0ff0dd2bd6, .fork 5 10 53),
    (0x24000000000420, .force 14 13 (.force 1 2 (.force 41 61 (.fork 33 45 49))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2000349009_1000220244400800,
     True.intro⟩

public theorem win_2000243808_1100020044408000 : Winning 26 0x2000243808 0x1100020044408000 :=
  nodePacked 45 0 false
    [(0xceecdddf999947f7, .force 25 49 (.fork 29 17 61)),
    (0x2012000022020000, .force 48 33 (.force 5 53 (.fork 9 1 6)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_500840a011_b002007001000,
     True.intro⟩

public theorem win_2000243808_1101020044400000 : Winning 26 0x2000243808 0x1101020044400000 :=
  nodePacked 52 0 false
    [(0xeeeefddfbb9b0777, .fork 15 7 14),
    (0x4080, .force 9 6 (.fork 5 1 53))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000243400081_1000222004008808,
     True.intro⟩

public theorem win_2000248019_1000220044400800 : Winning 26 0x2000248019 0x1000220044400800 :=
  nodePacked 56 1 false
    [(0xeedfdddfbb9b73c6, .fork 5 10 53),
    (0x20000000000420, .force 48 33 (.force 32 16 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
