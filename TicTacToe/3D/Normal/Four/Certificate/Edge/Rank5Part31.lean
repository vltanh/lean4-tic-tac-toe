module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100809001_40000700080 : Winning 28 0x100809001 0x40000700080 :=
  nodePacked 37 1 false
    [(0xbffefbdefb0e6f7a, .fork 48 16 26),
    (0x10000, .force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.fork 48 24 26))))),
    (0x4000000, .force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.fork 48 16 24))))),
    (0x1000000000000, .force 13 14 (.force 25 49 (.force 51 38 (.force 34 17 (.force 27 39 (.force 19 31 (.fork 35 3 33)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_280209001_222004000802,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_280209001_100222004000002,
     True.intro⟩

public theorem win_100809001_4000040000700000 : Winning 28 0x100809001 0x4000040000700000 :=
  nodePacked 2 1 false
    [(0xbffffbfeff0f0b9a, .force 14 13 (.fork 10 5 6)),
    (0x6460, .force 3 1 (.force 4 8 (.force 63 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100888008_e90000000 : Winning 28 0x100888008 0xe90000000 :=
  nodePacked 60 0 false
    [(0xeeeecd902b337777, .force 30 45 (.force 7 11 (.force 22 41 (.force 37 52 (.fork 26 18 48))))),
    (0x2000000880, .force 30 45 (.force 41 22 (.force 43 63 (.force 40 42 (.force 36 44 (.force 0 20 (.force 48 16 (.force 24 12 (.fork 56 8 52))))))))),
    (0x10304000040000, .force 43 63 (.force 41 22 (.force 42 40 (.force 37 47 (.force 11 7 (.fork 26 48 56)))))),
    (0x101000004400000, .force 63 43 (.force 7 11 (.force 61 62 (.force 45 30 (.force 29 13 (.force 46 12 (.force 47 44 (.force 42 37 (.force 55 39 (.force 59 51 (.force 25 8 (.fork 21 0 17)))))))))))),
    (0x20000000000, .force 63 43 (.force 7 11 (.force 39 55 (.force 61 62 (.force 45 30 (.force 29 13 (.force 46 12 (.force 44 47 (.force 40 36 (.force 0 20 (.force 21 42 (.force 17 25 (.fork 16 18 48)))))))))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym156 (by decide +kernel) (by decide +kernel) win_24c6000000_4200020042004,
     True.intro⟩

public theorem win_100c08008_9000000030001 : Winning 28 0x100c08008 0x9000000030001 :=
  nodePacked 34 1 false
    [(0xeee0ddd0ff307776, .force 7 11 (.force 37 52 (.force 33 35 (.fork 41 45 60)))),
    (0xa00000880, .force 63 43 (.force 47 31 (.force 42 37 (.force 62 2 (.fork 60 41 61))))),
    (0x1110222000000000, .force 35 33 (.force 7 11 (.force 39 55 (.fork 43 47 63))))]
    [18, 19, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216001002_2000222000202000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216001002_2000222020200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216001002_2020222000200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216001002_2000222000200020,
     True.intro⟩

public theorem win_100c08008_9000400010001 : Winning 28 0x100c08008 0x9000400010001 :=
  nodePacked 17 1 false
    [(0x77e073da731c7776, .force 7 11 (.force 63 43 (.force 47 31 (.fork 37 42 52)))),
    (0x810042000000880, .force 21 20 (.force 25 29 (.force 63 43 (.force 31 47 (.fork 19 27 28))))),
    (0x4200000, .force 7 11 (.force 37 52 (.force 63 43 (.fork 47 31 42)))),
    (0x8000880088000000, .force 7 11 (.force 52 37 (.force 21 20 (.force 25 29 (.force 55 39 (.force 38 4 (.fork 54 6 53)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c28008_b000400010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c28008_d000400010001,
     True.intro⟩

public theorem win_100c08008_b000000010001 : Winning 28 0x100c08008 0xb000000010001 :=
  nodePacked 50 1 false
    [(0x6ee073da7f3c7776, .force 7 11 (.force 37 52 (.force 47 42 (.fork 63 31 43)))),
    (0x10002000000880, .force 63 43 (.force 47 31 (.force 60 41 (.force 45 30 (.force 46 44 (.force 61 62 (.fork 29 12 13))))))),
    (0x91008c0080000000, .force 7 11 (.force 55 39 (.force 52 37 (.force 54 53 (.force 58 62 (.force 38 6 (.fork 21 4 20)))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216001020_2020222000200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216001020_20222000200002,
     True.intro⟩

public theorem win_100c08008_d000000010001 : Winning 28 0x100c08008 0xd000000010001 :=
  nodePacked 49 1 false
    [(0x77e073da731c7776, .force 7 11 (.force 63 43 (.force 47 31 (.fork 37 42 52)))),
    (0x810000008000880, .force 63 43 (.force 47 31 (.force 42 37 (.force 62 2 (.fork 60 41 61))))),
    (0x2000200000, .force 63 43 (.force 31 47 (.force 19 27 (.force 28 25 (.force 60 41 (.fork 30 29 45)))))),
    (0x80008c0084000000, .force 7 11 (.force 55 39 (.force 52 37 (.force 21 20 (.force 38 4 (.fork 54 6 53))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2048200003_74c0000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2048200003_17440000,
     True.intro⟩

public theorem win_102281000_9000000010011 : Winning 28 0x102281000 0x9000000010011 :=
  nodePacked 49 1 false
    [(0x22002020000002a, .force 13 37 (.force 28 22 (.force 60 44 (.force 15 14 (.force 45 30 (.fork 29 17 61)))))),
    (0xddd4fddcddd0cfc4, .force 17 29 (.force 1 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2000, .force 17 29 (.force 33 1 (.force 28 22 (.force 44 60 (.force 40 36 (.force 35 34 (.force 41 38 (.force 42 43 (.fork 37 45 47))))))))),
    (0x2000000000040000, .force 17 29 (.force 33 1 (.force 28 22 (.force 44 60 (.force 40 36 (.force 35 34 (.force 41 38 (.force 42 43 (.fork 37 13 45))))))))),
    (0x20000000, .force 37 13 (.force 5 53 (.force 28 22 (.force 44 60 (.force 40 36 (.force 42 47 (.force 41 43 (.force 35 38 (.fork 33 34 45))))))))),
    (0x2000000000, .force 22 28 (.force 17 29 (.force 1 33 (.force 41 61 (.force 9 57 (.fork 3 6 60))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220400209_20002320002,
     True.intro⟩

public theorem win_102600004_1006000010001 : Winning 28 0x102600004 0x1006000010001 :=
  nodePacked 41 1 false
    [(0xb00000020004000a, .force 42 62 (.force 40 43 (.force 8 59 (.force 56 24 (.force 9 57 (.fork 11 10 26)))))),
    (0xffef90cf99a7ff0, .force 60 3 (.force 61 1 (.fork 62 42 63))),
    (0x40000000000, .force 20 23 (.force 28 19 (.force 60 3 (.force 12 44 (.force 61 1 (.force 63 62 (.fork 29 17 46))))))),
    (0x4000000000000000, .force 20 23 (.force 1 61 (.force 17 29 (.force 33 49 (.force 19 28 (.force 35 34 (.fork 3 51 60)))))))]
    [15, 26, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_8020002001011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_24002001011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_20002001211,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_200020002001011,
     True.intro⟩

public theorem win_102600004_1044000010001 : Winning 28 0x102600004 0x1044000010001 :=
  nodePacked 41 1 false
    [(0xdddcb998dd9c59d8, .force 1 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x22200200000a620, .force 20 23 (.force 28 19 (.force 60 3 (.force 12 44 (.force 61 1 (.force 63 62 (.fork 29 17 46))))))),
    (0x220020000, .force 20 23 (.force 1 61 (.force 9 57 (.force 13 5 (.force 3 60 (.force 12 6 (.force 15 14 (.force 7 11 (.fork 37 49 52)))))))))]
    [1, 34, 46, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_60000011011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_70000001011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_e0000001011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2104600100_60080001011,
     True.intro⟩

public theorem win_102600004_1804000010001 : Winning 28 0x102600004 0x1804000010001 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 28 19 (.force 60 3 (.force 44 12 (.force 42 62 (.fork 40 36 43))))),
    (0xd000440400000008, .force 1 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0xffe39bafd9efff0, .force 61 1 (.force 62 42 (.fork 60 3 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600004_4001004000010001 : Winning 28 0x102600004 0x4001004000010001 :=
  nodePacked 37 1 false
    [(0x2002000000002202, .force 17 29 (.force 7 52 (.force 23 20 (.force 39 55 (.force 47 42 (.force 43 35 (.force 63 3 (.force 31 15 (.fork 19 27 28))))))))),
    (0x9ddcdd9cdd9c59d8, .force 17 29 (.force 49 13 (.force 53 5 (.force 61 57 (.fork 1 33 41))))),
    (0x20, .force 17 29 (.force 49 13 (.force 7 52 (.force 23 20 (.force 39 55 (.force 28 19 (.force 47 42 (.force 35 43 (.fork 33 1 34))))))))),
    (0x220000000008400, .force 17 29 (.force 49 13 (.force 33 1 (.force 19 28 (.force 35 34 (.force 3 51 (.fork 41 45 60))))))),
    (0x220220020000, .force 5 53 (.force 7 52 (.force 6 4 (.force 13 49 (.force 14 10 (.force 12 15 (.fork 9 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102610000_842004000400 : Winning 28 0x102610000 0x842004000400 :=
  nodePacked 58 0 false
    [(0x88ee08cea80608ef, .force 20 23 (.fork 28 19 24)),
    (0x7310731041907310, .force 17 29 (.fork 19 28 18)),
    (0x80000, .force 48 0 (.force 63 53 (.force 29 17 (.force 12 46 (.force 36 24 (.force 44 40 (.force 60 28 (.force 61 62 (.fork 41 1 3))))))))),
    (0x10000000, .force 48 0 (.force 63 53 (.force 23 20 (.force 3 43 (.force 33 18 (.force 35 34 (.force 51 19 (.force 55 59 (.fork 38 4 12)))))))))]
    [15, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106410021_8021842000200000),
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106410020_20842000200001,
     True.intro⟩

public theorem win_102610000_842080008000 : Winning 28 0x102610000 0x842080008000 :=
  nodePacked 63 0 false
    [(0xcee08ce60060cef, .force 20 23 (.fork 28 19 24)),
    (0x7310731009907310, .force 17 29 (.fork 19 28 18)),
    (0x4080000, .force 48 0 (.force 58 53 (.force 29 17 (.force 12 46 (.force 36 24 (.force 44 40 (.force 60 28 (.force 61 62 (.fork 41 1 3))))))))),
    (0x10000000, .force 48 0 (.force 58 53 (.force 23 20 (.force 3 43 (.force 33 18 (.force 35 34 (.force 51 19 (.force 55 59 (.fork 38 4 12)))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_106418000_8000842080000001,
     True.intro⟩

public theorem win_102610000_1842004000000 : Winning 28 0x102610000 0x1842004000000 :=
  nodePacked 15 0 false
    [(0x88ee08cea80608ef, .force 20 23 (.fork 28 19 24)),
    (0x7310731041907310, .force 17 29 (.fork 19 28 18))]
    [10, 19, 28, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618000_1842004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618000_1842004080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102618000_1842004080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618000_401842004000000,
     True.intro⟩

public theorem win_102610000_400842004000000 : Winning 28 0x102610000 0x400842004000000 :=
  nodePacked 10 0 false
    [(0x88ee08cea80608ef, .force 20 23 (.fork 28 19 24)),
    (0x7310731041907310, .force 17 29 (.fork 19 28 18)),
    (0x8000, .force 48 0 (.force 17 29 (.fork 19 18 28))),
    (0x80000, .force 0 48 (.force 15 5 (.force 20 23 (.force 29 17 (.force 60 40 (.force 30 45 (.fork 28 24 31))))))),
    (0x10000000, .force 0 48 (.force 15 5 (.force 17 29 (.force 23 20 (.force 51 34 (.force 27 39 (.fork 19 18 31)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102610400_401842004000000,
     True.intro⟩

public theorem win_102610000_8000842080000000 : Winning 28 0x102610000 0x8000842080000000 :=
  nodePacked 15 0 false
    [(0xcef08ce64060cef, .force 28 19 (.fork 20 23 24)),
    (0x7310731009907310, .force 19 28 (.fork 17 29 18)),
    (0x80000, .force 0 48 (.force 17 29 (.force 51 34 (.force 27 39 (.force 24 26 (.fork 20 23 28)))))),
    (0x10000000, .force 0 48 (.force 20 23 (.force 60 40 (.force 30 45 (.force 18 26 (.fork 17 29 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a00008_1000000018021 : Winning 28 0x102a00008 0x1000000018021 :=
  nodePacked 10 1 false
    [(0x6ffea096c9006bd6, .force 22 20 (.force 28 19 (.force 60 41 (.force 12 44 (.force 63 43 (.fork 29 17 46)))))),
    (0x1000, .force 17 29 (.force 22 20 (.force 60 41 (.force 63 43 (.force 62 61 (.force 42 2 (.force 26 58 (.force 19 28 (.force 24 27 (.force 51 35 (.fork 59 8 55))))))))))),
    (0x40000e0000, .force 22 20 (.force 43 63 (.force 41 60 (.force 40 42 (.force 9 57 (.force 11 8 (.force 27 59 (.fork 26 24 56)))))))),
    (0x1000000010500000, .force 29 17 (.force 63 43 (.force 12 46 (.force 9 6 (.force 8 11 (.force 59 42 (.fork 51 38 55))))))),
    (0x80004d0820000000, .force 22 20 (.force 60 41 (.force 28 19 (.force 12 44 (.force 38 51 (.fork 6 9 54)))))),
    (0x120000000000, .force 29 17 (.force 22 20 (.force 63 43 (.force 12 46 (.force 51 38 (.fork 19 28 35))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a00408_1000004018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a00408_1002000018021,
     True.intro⟩

public theorem win_102a00008_1000000018401 : Winning 28 0x102a00008 0x1000000018401 :=
  nodePacked 5 1 false
    [(0x220e220020022b02, .force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x59d0dddedd5c50d4, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x8420000000000000, .force 22 20 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.fork 38 51 54))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a00028_1002000018401,
     True.intro⟩

public theorem win_102a00008_1000004018001 : Winning 28 0x102a00008 0x1000004018001 :=
  nodePacked 37 1 false
    [(0x2202220220027c02, .force 5 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xdcdcdddcd95c03d4, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x120000000000000, .force 63 43 (.force 42 47 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_280209008_1000222000400080,
     True.intro⟩

public theorem win_102a00008_1002000018001 : Winning 28 0x102a00008 0x1002000018001 :=
  nodePacked 26 1 false
    [(0x7ffe7fce60066bd6, .force 27 24 (.force 19 31 (.fork 22 20 28))),
    (0x1000081000, .force 24 27 (.force 43 63 (.force 22 20 (.force 41 60 (.force 40 42 (.fork 56 8 11)))))),
    (0x10500000, .force 29 17 (.force 63 43 (.force 12 46 (.force 51 38 (.force 19 35 (.fork 27 24 31)))))),
    (0x8000800089000000, .force 17 29 (.force 22 20 (.force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106a00008_1002000018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106a00008_1002000018401,
     True.intro⟩

public theorem win_102c00008_9000000030001 : Winning 28 0x102c00008 0x9000000030001 :=
  nodePacked 34 1 false
    [(0x6ca000d0bd207ff6, .force 33 35 (.force 41 60 (.force 37 45 (.force 42 47 (.fork 43 40 63))))),
    (0x1000030000048000, .force 19 28 (.force 27 31 (.force 35 33 (.force 43 63 (.force 47 39 (.force 59 11 (.fork 42 8 37))))))),
    (0x350700040100000, .force 35 33 (.force 43 63 (.force 47 39 (.force 42 37 (.fork 41 40 60))))),
    (0x802a00000000, .force 19 28 (.force 20 21 (.force 41 60 (.force 43 63 (.force 42 40 (.force 59 8 (.fork 27 11 31))))))),
    (0xc0000000000, .force 33 35 (.force 41 60 (.force 37 45 (.force 49 13 (.force 57 9 (.force 61 53 (.fork 21 1 20))))))),
    (0x8000000000000000, .force 35 33 (.force 41 60 (.force 38 44 (.force 20 21 (.force 42 46 (.force 43 40 (.fork 47 37 39)))))))]
    [19, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_502c00008_90000000b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_502c00008_b000000030001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_502c00008_d000000030001,
     True.intro⟩

public theorem win_102c00008_9000400010001 : Winning 28 0x102c00008 0x9000400010001 :=
  nodePacked 17 1 false
    [(0xfff0fffadd0cfff6, .fork 21 20 29),
    (0x20100000, .force 28 19 (.force 60 41 (.force 44 12 (.force 63 43 (.force 62 61 (.force 42 2 (.force 47 37 (.force 15 31 (.fork 45 30 46))))))))),
    (0x200000, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 63 43 (.force 29 46 (.force 61 62 (.force 45 13 (.fork 30 15 31)))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c20008_b000400010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c20008_d000400010001,
     True.intro⟩

public theorem win_102c00008_b000000010001 : Winning 28 0x102c00008 0xb000000010001 :=
  nodePacked 50 1 false
    [(0x6ff0a0b2cd00eff6, .force 21 20 (.force 28 19 (.force 60 41 (.force 12 44 (.force 63 43 (.fork 29 17 46)))))),
    (0x4030081000, .force 20 21 (.force 41 60 (.force 43 63 (.force 42 40 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 2 18 62)))))))),
    (0x550800040000, .force 19 28 (.force 20 21 (.force 63 43 (.force 27 31 (.force 26 24 (.force 38 14 (.force 54 6 (.force 62 58 (.fork 60 41 61))))))))),
    (0x300000, .force 63 43 (.force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 38 54 (.force 26 14 (.force 29 46 (.fork 30 18 31))))))))),
    (0x10000a0000000000, .force 19 28 (.force 20 21 (.force 27 31 (.force 26 24 (.force 14 38 (.force 30 18 (.force 62 46 (.force 42 2 (.fork 58 10 54))))))))),
    (0x8000000000000000, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 38 54 (.force 14 26 (.force 2 10 (.force 42 62 (.fork 34 18 46)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000c04108_b031,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000c04108_b411,
     True.intro⟩

public theorem win_102c00008_d000000010001 : Winning 28 0x102c00008 0xd000000010001 :=
  nodePacked 49 1 false
    [(0x2000000231300002, .force 37 13 (.force 42 47 (.force 43 63 (.fork 41 40 60)))),
    (0xcff0fcf8cc0cfff4, .force 21 20 (.force 17 29 (.force 1 33 (.fork 41 60 61)))),
    (0x1000030000000000, .force 19 28 (.force 37 13 (.force 31 27 (.force 47 42 (.fork 63 15 43)))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000c02108_d031,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000c02108_d411,
     True.intro⟩

public theorem win_104001009_40080210020 : Winning 28 0x104001009 0x40080210020 :=
  nodePacked 51 1 false
    [(0xffd7fbd07350efd6, .force 35 19 (.fork 34 17 33)),
    (0x20000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0xe088c0000, .force 6 9 (.force 38 25 (.force 14 50 (.fork 2 1 10))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2004621000_8088400020000001,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2004621000_8880400020000001,
     True.intro⟩

public theorem win_104001009_40080210040 : Winning 28 0x104001009 0x40080210040 :=
  nodePacked 48 1 false
    [(0xefeeeaee6aceeea6, .force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52)))),
    (0x1010111011100110, .force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_40080210400 : Winning 28 0x104001009 0x40080210400 :=
  nodePacked 38 1 false
    [(0xf7f7fbb04110eaf6, .force 51 25 (.force 35 19 (.fork 34 17 33))),
    (0x808000e3ace0100, .force 14 50 (.force 9 6 (.force 13 15 (.fork 1 2 5))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040000018004 : Winning 28 0x104001009 0x1040000018004 :=
  nodePacked 22 1 false
    [(0xeffee8eeeaae6ff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x111011100000, .force 8 4 (.force 9 6 (.force 41 60 (.fork 11 10 56)))),
    (0x1000020000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 21 55 (.force 52 37 (.fork 20 23 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040000018020 : Winning 28 0x104001009 0x1040000018020 :=
  nodePacked 51 1 false
    [(0xfff6fbf0fbf06fd6, .force 34 17 (.fork 35 19 33)),
    (0xe000e0000, .force 2 1 (.force 38 25 (.force 14 50 (.fork 6 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040000018040 : Winning 28 0x104001009 0x1040000018040 :=
  nodePacked 51 1 false
    [(0xfff6fbf0fbf06fb6, .force 34 17 (.fork 35 19 33)),
    (0x8000e0000, .force 8 4 (.force 25 38 (.force 24 27 (.force 40 56 (.force 44 36 (.fork 60 20 28)))))),
    (0x600000000, .force 38 25 (.force 35 19 (.force 44 41 (.force 40 36 (.fork 60 20 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040000018400 : Winning 28 0x104001009 0x1040000018400 :=
  nodePacked 22 1 false
    [(0xeffee8eeeaae6bf6, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011100000, .force 2 1 (.force 6 9 (.force 38 54 (.force 50 14 (.fork 18 30 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040200008004 : Winning 28 0x104001009 0x1040200008004 :=
  nodePacked 22 1 false
    [(0xeffec8ccebaf6ff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x113010100000, .force 8 4 (.force 9 6 (.force 41 60 (.fork 11 10 56)))),
    (0x1000220000000000, .force 4 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040200008020 : Winning 28 0x104001009 0x1040200008020 :=
  nodePacked 60 1 false
    [(0xeffeeaecebef6fd6, .force 40 20 (.fork 44 28 36)),
    (0x111010100000, .force 8 4 (.force 41 22 (.force 11 56 (.fork 9 6 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040200008040 : Winning 28 0x104001009 0x1040200008040 :=
  nodePacked 60 1 false
    [(0xeffeeaecebef6fb6, .force 40 20 (.fork 44 28 36)),
    (0x10000100000, .force 4 8 (.force 44 28 (.force 41 22 (.force 38 35 (.force 21 55 (.fork 1 2 61)))))),
    (0x101010000000, .force 8 4 (.force 41 22 (.force 56 11 (.fork 40 20 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040200008100 : Winning 28 0x104001009 0x1040200008100 :=
  nodePacked 25 1 false
    [(0x6008008006e66, .force 51 38 (.force 19 35 (.force 22 28 (.force 18 30 (.fork 17 16 34))))),
    (0xfff0fb3cf1fd0090, .force 2 1 (.force 6 9 (.force 38 51 (.fork 14 10 50)))),
    (0x8000000020000, .force 9 6 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 40 20 36))))),
    (0x4000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 24 27 (.force 41 57 (.force 21 61 (.force 16 31 (.force 20 28 (.fork 22 23 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040200008200 : Winning 28 0x104001009 0x1040200008200 :=
  nodePacked 60 1 false
    [(0xeffeeaecebef6df6, .force 40 20 (.fork 44 28 36)),
    (0x10000100000, .force 4 8 (.force 41 22 (.force 44 28 (.force 38 35 (.force 21 55 (.fork 1 2 61)))))),
    (0x101010000000, .force 8 4 (.force 41 22 (.force 56 11 (.fork 40 20 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_1040200008400 : Winning 28 0x104001009 0x1040200008400 :=
  nodePacked 60 1 false
    [(0xeffeeaecebef6bf6, .force 40 20 (.fork 44 28 36)),
    (0x111010100000, .force 4 8 (.force 41 22 (.force 9 6 (.force 25 57 (.force 38 51 (.force 21 55 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_4024800004000 : Winning 28 0x104001009 0x4024800004000 :=
  nodePacked 44 1 false
    [(0xfffaeca6fafeaff6, .force 48 16 (.fork 36 24 40)),
    (0x1011001010000, .force 8 4 (.force 9 6 (.force 1 2 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_4124000004000 : Winning 28 0x104001009 0x4124000004000 :=
  nodePacked 35 1 false
    [(0xfff3edb0fbf5aff6, .force 51 19 (.fork 34 17 33)),
    (0x80006000a0000, .force 6 9 (.force 4 8 (.force 7 5 (.force 48 16 (.fork 15 11 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_801040000008004 : Winning 28 0x104001009 0x801040000008004 :=
  nodePacked 22 1 false
    [(0xe7fee0eeebaf6ee2, .force 8 4 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x20000000010, .force 30 18 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 31 29 (.force 16 21 (.fork 24 20 27)))))))),
    (0x1000191010100000, .force 6 9 (.force 8 4 (.force 30 18 (.force 38 54 (.force 51 25 (.force 34 17 (.fork 35 19 33)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104401009_801040000008104,
     True.intro⟩

public theorem win_104001009_801040000008020 : Winning 28 0x104001009 0x801040000008020 :=
  nodePacked 51 1 false
    [(0xf7f6fbb0f9f56fd6, .force 25 38 (.force 34 17 (.fork 35 19 33))),
    (0xe000a0000, .force 8 4 (.force 2 1 (.force 38 25 (.force 14 50 (.fork 6 9 10))))),
    (0x4002000000, .force 8 4 (.force 34 17 (.fork 35 19 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_801040000008040 : Winning 28 0x104001009 0x801040000008040 :=
  nodePacked 51 1 false
    [(0xf7f6fbf0fbf56e06, .force 8 4 (.force 34 17 (.fork 35 19 33))),
    (0x1b0, .force 25 38 (.force 34 17 (.fork 35 19 33))),
    (0x400020000, .force 8 4 (.force 38 25 (.force 35 19 (.force 44 41 (.force 40 36 (.fork 60 20 28)))))),
    (0xa00080000, .force 2 1 (.force 8 4 (.force 38 25 (.force 50 14 (.fork 34 17 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_801040000008100 : Winning 28 0x104001009 0x801040000008100 :=
  nodePacked 25 1 false
    [(0xf7f6fbb0f9f56ef6, .force 51 38 (.force 34 17 (.fork 35 19 33))),
    (0xe000a0000, .force 2 1 (.force 6 9 (.force 38 51 (.fork 14 10 50)))),
    (0x8004000000000, .force 1 2 (.force 9 6 (.force 13 5 (.force 41 57 (.force 21 61 (.force 49 37 (.fork 17 29 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_801040000008200 : Winning 28 0x104001009 0x801040000008200 :=
  nodePacked 51 1 false
    [(0xf7f6fbf0fbf56ce6, .force 8 4 (.force 34 17 (.fork 35 19 33))),
    (0x110, .force 25 38 (.force 34 17 (.fork 35 19 33))),
    (0x400020000, .force 8 4 (.force 35 19 (.force 38 25 (.force 41 44 (.force 56 11 (.force 40 24 (.fork 60 20 22))))))),
    (0xa00080000, .force 2 1 (.force 8 4 (.force 38 25 (.force 50 14 (.fork 34 17 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001009_801040000008400 : Winning 28 0x104001009 0x801040000008400 :=
  nodePacked 25 1 false
    [(0xf7f6fbb0f9f56bf6, .force 51 38 (.force 34 17 (.fork 35 19 33))),
    (0x8004e000a0000, .force 8 4 (.force 9 6 (.force 41 57 (.force 56 11 (.fork 24 27 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001408_1000000018041 : Winning 28 0x104001408 0x1000000018041 :=
  nodePacked 41 1 false
    [(0x62cef0fef1fe60b6, .force 11 56 (.force 8 9 (.force 42 58 (.force 59 25 (.fork 43 27 40))))),
    (0x110000000a000b00, .force 42 58 (.force 40 43 (.force 37 47 (.force 44 36 (.force 35 38 (.fork 33 34 45)))))),
    (0x8c300d0000000000, .force 11 56 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 8 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001408_1000000050041 : Winning 28 0x104001408 0x1000000050041 :=
  nodePacked 25 1 false
    [(0x70def8fef0f0e0b6, .force 24 27 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 56 40 41))))),
    (0xb00030009000b00, .force 42 58 (.force 37 47 (.force 13 49 (.force 14 15 (.fork 38 50 51))))),
    (0x8420040000000000, .force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 11 8 56))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104401408_1000001110201,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104401408_1000011010201,
     True.intro⟩

public theorem win_104001408_1000000050201 : Winning 28 0x104001408 0x1000000050201 :=
  nodePacked 25 1 false
    [(0x7bd07b9e79f009f6, .force 42 58 (.force 37 47 (.force 13 49 (.force 14 15 (.fork 38 50 51))))),
    (0x680208000e000, .force 27 24 (.force 42 58 (.force 59 8 (.force 43 11 (.force 63 23 (.fork 51 38 55)))))),
    (0x8004000000000, .force 27 24 (.force 42 58 (.force 37 47 (.force 59 8 (.force 11 43 (.force 15 7 (.fork 13 14 49))))))),
    (0x8420040000000000, .force 27 24 (.force 51 38 (.force 15 39 (.force 13 14 (.force 7 11 (.force 19 35 (.force 37 49 (.fork 22 28 52))))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104401408_1000001110041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104401408_1000011010041,
     True.intro⟩

public theorem win_104001408_1000000070001 : Winning 28 0x104001408 0x1000000070001 :=
  nodePacked 19 1 false
    [(0xe0e6fcfae8b0e0b6, .force 9 6 (.force 11 8 (.force 41 56 (.force 25 57 (.fork 22 28 60))))),
    (0x1100030411400b40, .force 51 35 (.force 42 58 (.force 37 47 (.force 38 25 (.force 39 36 (.force 15 27 (.fork 14 13 50))))))),
    (0xe10000002000000, .force 9 6 (.force 11 8 (.force 41 56 (.force 60 22 (.force 44 28 (.fork 35 38 51))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104081408_9000000070001,
     True.intro⟩

public theorem win_104001408_10000000d0001 : Winning 28 0x104001408 0x10000000d0001 :=
  nodePacked 17 1 false
    [(0x7bd07b9a79f009b2, .force 6 9 (.force 14 2 (.force 13 15 (.force 42 58 (.force 37 47 (.force 25 49 (.fork 38 50 51))))))),
    (0xe80648200e004, .force 42 58 (.force 9 6 (.force 11 8 (.force 41 56 (.force 40 43 (.force 44 36 (.fork 60 22 28))))))),
    (0x8420040000000000, .force 9 6 (.force 11 8 (.force 15 7 (.force 14 13 (.force 38 50 (.force 41 56 (.fork 25 51 57)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104021408_10000000d0041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104021408_10000000d0201,
     True.intro⟩

public theorem win_104008009_4000210210 : Winning 28 0x104008009 0x4000210210 :=
  nodePacked 55 1 false
    [(0xfb7e7b9efbde79c6, .force 37 48 (.force 42 47 (.fork 10 5 58))),
    (0x401842000000020, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))),
    (0x400, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_4000210410 : Winning 28 0x104008009 0x4000210410 :=
  nodePacked 55 1 false
    [(0x6011862000000006, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))),
    (0x9f6e799efb9e7360, .force 2 1 (.force 37 48 (.force 42 47 (.force 22 62 (.fork 7 11 52))))),
    (0x400880, .force 48 37 (.force 33 18 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_4000210810 : Winning 28 0x104008009 0x4000210810 :=
  nodePacked 55 1 false
    [(0xfb7e7b9efbde73c6, .force 37 48 (.force 42 47 (.fork 10 5 58))),
    (0x20, .force 2 1 (.force 37 48 (.force 42 47 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x400840000000400, .force 1 2 (.force 48 37 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x1000000000000, .force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_5004428000_9008440000001,
     True.intro⟩

public theorem win_104008009_4000214010 : Winning 28 0x104008009 0x4000214010 :=
  nodePacked 55 1 false
    [(0xfb7e7b9efbde3bc6, .force 37 48 (.force 42 47 (.fork 10 5 58))),
    (0x401842000000420, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_4080210010 : Winning 28 0x104008009 0x4080210010 :=
  nodePacked 55 1 false
    [(0xfb7e7b9e7bde7bc6, .force 37 48 (.force 42 47 (.fork 10 5 58))),
    (0x400840000000420, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1002000000000, .force 2 1 (.force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.force 34 17 (.force 18 50 (.force 22 30 (.force 42 62 (.force 59 63 (.fork 25 8 28)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_6000210800 : Winning 28 0x104008009 0x6000210800 :=
  nodePacked 22 1 false
    [(0xef5fdd0ebb9077c6, .force 30 18 (.fork 60 41 45)),
    (0x10002000400e0000, .force 2 1 (.force 42 62 (.fork 10 5 58))),
    (0x20020000000000, .force 5 10 (.force 1 2 (.force 18 30 (.force 33 48 (.force 17 49 (.fork 34 35 51))))))]
    [4, 5, 36, 39, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_6000210810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_6000210820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_7000210800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_e000210800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_80006000210800,
     True.intro⟩

public theorem win_104008009_40000050480 : Winning 28 0x104008009 0x40000050480 :=
  nodePacked 51 1 false
    [(0xf7f2fb0ef1f00a76, .force 37 48 (.force 39 27 (.force 38 36 (.force 12 25 (.fork 14 13 50))))),
    (0x804000002007100, .force 37 48 (.force 39 27 (.force 36 38 (.force 40 44 (.force 60 20 (.force 41 22 (.fork 45 30 33))))))),
    (0x1006000020000, .force 19 35 (.force 27 39 (.force 1 2 (.force 23 31 (.force 43 63 (.force 11 59 (.force 41 56 (.force 21 61 (.fork 22 20 60))))))))),
    (0x1000080000, .force 17 34 (.force 2 1 (.force 48 37 (.force 50 49 (.force 38 14 (.force 25 12 (.fork 27 24 39))))))),
    (0x8008000000, .force 35 19 (.force 17 34 (.force 48 37 (.force 50 49 (.force 38 14 (.force 41 44 (.force 56 11 (.fork 60 22 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_40000050c00 : Winning 28 0x104008009 0x40000050c00 :=
  nodePacked 12 1 false
    [(0xefeeeaceeae060e6, .force 48 37 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x10003001100110, .force 9 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x1000110010000200, .force 8 4 (.force 48 37 (.force 24 36 (.force 14 13 (.force 25 27 (.fork 38 50 51)))))),
    (0x1000000000000, .force 2 1 (.force 14 13 (.force 38 50 (.force 51 25 (.force 17 34 (.force 35 19 (.force 44 41 (.force 40 36 (.fork 60 20 28)))))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104009009_40000070c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104009009_400000d0c00,
     True.intro⟩

public theorem win_104008009_40000070400 : Winning 28 0x104008009 0x40000070400 :=
  nodePacked 19 1 false
    [(0x77f7737673707376, .force 11 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))),
    (0x880, .force 37 48 (.force 51 35 (.force 39 27 (.force 38 36 (.force 14 50 (.fork 12 13 25)))))),
    (0x8808888888800000, .force 37 48 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_400000b0400 : Winning 28 0x104008009 0x400000b0400 :=
  nodePacked 18 1 false
    [(0xfffefbdcfbf07bf6, .fork 48 33 37),
    (0x1002200000000, .force 11 7 (.force 22 30 (.fork 41 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_400000d0400 : Winning 28 0x104008009 0x400000d0400 :=
  nodePacked 17 1 false
    [(0xa000e00000006, .force 7 11 (.force 37 48 (.force 22 52 (.force 60 41 (.force 30 45 (.force 40 20 (.force 36 44 (.force 38 39 (.force 6 54 (.force 4 5 (.fork 12 8 9))))))))))),
    (0xfff5fbf0fbf07bf0, .force 34 51 (.force 33 35 (.fork 1 2 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008009_40002010500 : Winning 28 0x104008009 0x40002010500 :=
  nodePacked 59 1 false
    [(0xe6eef8dcb8ba7276, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))),
    (0x1110030041400080, .force 48 37 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1002200040000, .force 11 7 (.force 41 56 (.force 43 27 (.force 23 63 (.force 1 2 (.force 21 61 (.fork 22 20 60)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000648200_400010e8,
     True.intro⟩

public theorem win_104008009_40002010802 : Winning 28 0x104008009 0x40002010802 :=
  nodePacked 41 2 false
    [(0xe7fef9dcb9ba76f4, .force 22 60 (.force 18 30 (.fork 48 33 37))),
    (0x1002240040000, .force 60 22 (.force 40 20 (.force 44 36 (.force 38 35 (.force 14 50 (.fork 12 13 28)))))),
    (0x1000000000400000, .force 48 37 (.force 33 18 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000418009_4100200094,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000418009_80004100200084,
     True.intro⟩

end TicTacToe.Qubic
