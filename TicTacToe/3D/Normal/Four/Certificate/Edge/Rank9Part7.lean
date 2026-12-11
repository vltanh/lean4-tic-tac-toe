module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5004604188_4122010001051 : Winning 24 0x5004604188 0x4122010001051 :=
  nodePacked 60 1 false
    [(0xeffbcd8dab9b2626, .force 15 11 (.fork 30 18 45)),
    (0x8800, .force 30 18 (.force 62 46 (.force 63 61 (.fork 23 20 43)))),
    (0x40040000, .force 15 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_102600022a014_8000010e01002b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_102600022a014_8000010701002b,
     True.intro⟩

public theorem win_5004604188_4222000001071 : Winning 24 0x5004604188 0x4222000001071 :=
  nodePacked 33 1 false
    [(0xfffadd8dbb9b2a06, .fork 18 30 48),
    (0x1000040040400, .force 15 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604188_4222000009071,
     True.intro⟩

public theorem win_5004604188_4222000081051 : Winning 24 0x5004604188 0x4222000081051 :=
  nodePacked 33 1 false
    [(0xfffadd8dbb93ae26, .fork 18 30 48),
    (0x1000040040000, .force 15 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604188_4222010001051 : Winning 24 0x5004604188 0x4222010001051 :=
  nodePacked 33 1 false
    [(0xeffacd8dab9bae26, .fork 18 30 48),
    (0x1000040040000, .force 15 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604188_4322010001051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604188_1004222010001051,
     True.intro⟩

public theorem win_5004604188_4222080001051 : Winning 24 0x5004604188 0x4222080001051 :=
  nodePacked 33 1 false
    [(0xfffadd8d3b9bae26, .fork 18 30 48),
    (0x1000040040000, .force 15 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604188_1004022010001051 : Winning 24 0x5004604188 0x1004022010001051 :=
  nodePacked 44 1 false
    [(0x6ffa408c6a0e2626, .force 15 11 (.force 31 16 (.force 63 47 (.fork 23 20 43)))),
    (0x108800, .force 40 32 (.force 16 31 (.force 24 56 (.force 25 27 (.force 30 18 (.force 46 62 (.fork 42 34 59))))))),
    (0x8001880181810000, .force 11 15 (.force 10 9 (.force 30 18 (.force 42 58 (.fork 62 2 46))))),
    (0x50000000000, .force 20 23 (.force 15 11 (.force 30 18 (.force 31 16 (.force 46 62 (.fork 47 45 63))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a06203804_10800700008020b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a06203804_10800e00008020b,
     True.intro⟩

public theorem win_500460810c_220000054d1 : Winning 24 0x500460810c 0x220000054d1 :=
  nodePacked 5 1 false
    [(0xbffb9989bb9b2a02, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0x4004440440040000, .force 23 20 (.force 31 16 (.fork 63 43 47)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460812c_222000054d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460812c_2220000054d1,
     True.intro⟩

public theorem win_500460810c_22200005451 : Winning 24 0x500460810c 0x22200005451 :=
  nodePacked 45 1 false
    [(0xefffdd8dbb9b2a02, .fork 30 18 60),
    (0x1000000040040020, .force 7 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2600034a108_444012b3,
     True.intro⟩

public theorem win_500460810c_222000005451 : Winning 24 0x500460810c 0x222000005451 :=
  nodePacked 33 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040020, .force 7 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_520460810c_2220000054d1,
     True.intro⟩

public theorem win_5004608128_220000050d5 : Winning 24 0x5004608128 0x220000050d5 :=
  nodePacked 10 1 false
    [(0x6ffe548c6a0e2a02, .force 23 20 (.force 31 16 (.fork 63 43 47))),
    (0x90010000, .force 11 9 (.force 23 20 (.force 43 63 (.force 59 27 (.fork 42 25 58))))),
    (0x9001890101900000, .force 16 31 (.force 18 30 (.force 19 17 (.force 42 58 (.fork 25 28 59)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608528_222000050d5,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608528_2220000050d5,
     True.intro⟩

public theorem win_5004608128_220000054d1 : Winning 24 0x5004608128 0x220000054d1 :=
  nodePacked 2 1 false
    [(0xbffb9989bb9b2a02, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0x4004440440040000, .force 23 20 (.force 31 16 (.fork 63 43 47)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460812c_222000054d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460812c_2220000054d1,
     True.intro⟩

public theorem win_5004608128_220800050d1 : Winning 24 0x5004608128 0x220800050d1 :=
  nodePacked 42 1 false
    [(0xf077d90560172a06, .force 10 58 (.force 25 59 (.force 27 24 (.force 51 39 (.fork 19 28 35))))),
    (0x780000000800400, .force 2 62 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 27 24 39))))),
    (0x808008819080000, .force 10 58 (.force 11 9 (.force 30 18 (.force 23 20 (.force 62 2 (.force 63 43 (.fork 60 45 61))))))),
    (0x2000000, .force 10 58 (.force 9 11 (.force 30 18 (.force 23 20 (.force 62 2 (.force 63 43 (.fork 60 45 61)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26000629204_10000e00203b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26000629204_10000700203b,
     True.intro⟩

public theorem win_5004608128_222000050d1 : Winning 24 0x5004608128 0x222000050d1 :=
  nodePacked 45 1 false
    [(0xefffdd8dbb9b2a02, .fork 30 18 60),
    (0x1000000040040000, .force 31 16 (.force 63 47 (.fork 23 20 43)))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348148_444030b3,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348148_444012b3,
     True.intro⟩

public theorem win_5004608128_2220000050d1 : Winning 24 0x5004608128 0x2220000050d1 :=
  nodePacked 33 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608128_2220000050d5,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608128_2220000054d1,
     True.intro⟩

public theorem win_5004608142_4000800080109d : Winning 24 0x5004608142 0x4000800080109d :=
  nodePacked 55 5 false
    [(0x5e3fe426fa1f6620, .force 41 61 (.force 56 11 (.force 40 24 (.fork 44 32 35)))),
    (0x2100130901000800, .force 50 14 (.force 48 37 (.force 51 49 (.force 31 16 (.fork 63 47 59)))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100281a620004_801002119000b,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100281a620004_100800002119000b,
     True.intro⟩

public theorem win_5004608144_4000800080109b : Winning 24 0x5004608144 0x4000800080109b :=
  nodePacked 55 5 false
    [(0x7f3bf72ffb1f2a20, .fork 14 10 50),
    (0x4000000004400, .force 31 16 (.force 63 47 (.force 59 51 (.fork 42 25 62))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100281a620002_801002119000d,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100281a620002_100800002119000d,
     True.intro⟩

public theorem win_5004608508_220000050d5 : Winning 24 0x5004608508 0x220000050d5 :=
  nodePacked 5 1 false
    [(0x6ffe548c6a0e2a02, .force 23 20 (.force 31 16 (.fork 63 43 47))),
    (0x90010000, .force 11 9 (.force 23 20 (.force 43 63 (.force 59 27 (.fork 42 25 58))))),
    (0x9001890101900000, .force 16 31 (.force 18 30 (.force 19 17 (.force 42 58 (.fork 25 28 59)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608528_222000050d5,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608528_2220000050d5,
     True.intro⟩

public theorem win_5004608508_22200005055 : Winning 24 0x5004608508 0x22200005055 :=
  nodePacked 45 1 false
    [(0xffffdd8dfb9f2002, .fork 11 7 9),
    (0x20, .force 7 11 (.fork 30 18 60)),
    (0xa00, .fork 30 18 60)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348308_444030b3,
     True.intro⟩

public theorem win_5004608508_222000005055 : Winning 24 0x5004608508 0x222000005055 :=
  nodePacked 33 1 false
    [(0xffffdd8dfb9f2002, .fork 11 7 9),
    (0x20, .force 7 11 (.fork 18 30 48)),
    (0xa00, .fork 18 30 48)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608508_2220000050d5,
     True.intro⟩

public theorem win_5004621480_8002408008071 : Winning 24 0x5004621480 0x8002408008071 :=
  nodePacked 39 1 false
    [(0xff77ff0bf30d6b0e, .fork 23 20 55),
    (0x80000000900000, .force 18 30 (.fork 16 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004621480_800a400008071 : Winning 24 0x5004621480 0x800a400008071 :=
  nodePacked 27 1 false
    [(0xfff6ff0bf09d6b0e, .fork 24 25 48),
    (0x1000003000000, .force 18 30 (.fork 16 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_50048014a1_b0002000708010 : Winning 24 0x50048014a1 0xb0002000708010 :=
  nodePacked 54 1 false
    [(0xbb0bfb8ffb0f2b4e, .force 50 14 (.fork 58 42 62)),
    (0x4404040000004000, .force 25 51 (.fork 24 27 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004899001_1b720010 : Winning 24 0x5004899001 0x1b720010 :=
  nodePacked 29 1 false
    [(0xfffbffafc0040fee, .fork 14 13 50),
    (0x4000000006000, .fork 37 39 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_5004899001_1b720040 : Winning 24 0x5004899001 0x1b720040 :=
  nodePacked 29 1 false
    [(0xfffbffafc0040fbe, .fork 14 13 50),
    (0x4000000006000, .fork 48 32 37)]
    [] (by decide +kernel)
    True.intro

public theorem win_50048b1001_b3740000 : Winning 24 0x50048b1001 0xb3740000 :=
  nodePacked 30 1 false
    [(0xfffeff0e08006ffe, .force 37 39 (.fork 48 15 32)),
    (0x100a100008000, .force 14 50 (.force 46 62 (.fork 34 42 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004c02284_1000000010d468 : Winning 24 0x5004c02284 0x1000000010d468 :=
  nodePacked 0 1 false
    [(0xff6fff0ffb2f0912, .fork 39 37 55),
    (0x8000a000000000, .force 18 30 (.force 34 50 (.fork 42 46 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004c02680_1000000010d04e : Winning 24 0x5004c02680 0x1000000010d04e :=
  nodePacked 0 4 false
    [(0xff6fff0ffb2f0930, .fork 39 37 55),
    (0x8000a000000000, .force 8 11 (.force 42 58 (.force 25 59 (.force 27 24 (.fork 19 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004e11001_db188000 : Winning 24 0x5004e11001 0xdb188000 :=
  nodePacked 29 1 false
    [(0x6ff79b2f00066ffe, .fork 63 42 46),
    (0x8440000000000, .force 39 37 (.fork 55 4 7))]
    [39, 45, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5024e11001_80db188000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5024e11001_2000db188000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5024e11001_10000000db188000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5024e11001_80000000db188000,
     True.intro⟩

public theorem win_5004e11001_809b188000 : Winning 24 0x5004e11001 0x809b188000 :=
  nodePacked 51 1 false
    [(0x7777fb2f00066eee, .force 63 42 (.fork 4 8 55)),
    (0x880040020000110, .force 30 18 (.force 50 14 (.fork 48 32 49)))]
    [30, 63] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100400244500b_e002700022004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100400244500b_e022600022004,
     True.intro⟩

public theorem win_5004e11001_800000009b188000 : Winning 24 0x5004e11001 0x800000009b188000 :=
  nodePacked 47 1 false
    [(0x7f7d7f0f00064f6e, .force 39 37 (.fork 55 4 7)),
    (0x82002020002090, .force 30 18 (.force 14 50 (.force 6 54 (.force 2 10 (.fork 3 1 9)))))]
    [30, 39] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_5081e401001_8000081bd0008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_5081e401001_8080081b90008,
     True.intro⟩

public theorem win_5006204610_84040001009848 : Winning 24 0x5006204610 0x84040001009848 :=
  nodePacked 7 0 false
    [(0xff6bfb0fe88e2127, .force 52 20 (.fork 37 22 39)),
    (0x10000010510000, .force 37 39 (.force 13 49 (.fork 5 1 53))),
    (0xa000000000, .force 16 31 (.force 17 29 (.force 18 19 (.force 20 52 (.fork 22 23 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500650800c_1002001205460 : Winning 24 0x500650800c 0x1002001205460 :=
  nodePacked 53 0 false
    [(0x3010230200000013, .force 7 11 (.force 18 30 (.force 34 50 (.fork 42 46 62)))),
    (0xcfcedc8df88f2b80, .force 4 52 (.force 60 41 (.fork 0 1 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500650800c_21002001205440 : Winning 24 0x500650800c 0x21002001205440 :=
  nodePacked 5 0 false
    [(0x6adefd8ff88f2313, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 18 30 (.force 34 50 (.fork 42 46 62)))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500650802c_421002001205440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500650802c_8021002001205440,
     True.intro⟩

public theorem win_5006508021_1001002001205410 : Winning 24 0x5006508021 0x1001002001205410 :=
  nodePacked 2 1 false
    [(0xaee0ab8ba88b2bca, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0x8100400040000, .force 28 19 (.force 3 1 (.force 11 7 (.force 42 62 (.force 59 8 (.force 43 27 (.fork 41 40 56))))))),
    (0x6400040000000, .force 1 3 (.force 9 13 (.force 41 57 (.force 44 35 (.force 40 32 (.fork 42 43 62)))))),
    (0x40000000000, .force 3 1 (.force 18 30 (.force 34 50 (.force 51 17 (.fork 19 28 35))))),
    (0x4000000000000000, .force 3 1 (.force 11 7 (.force 28 19 (.force 30 18 (.force 31 29 (.force 63 47 (.force 43 23 (.force 59 27 (.force 42 8 (.fork 41 40 56))))))))))]
    [28, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508025_1001002011205410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508025_1011002001205410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508025_1101002001205410,
     True.intro⟩

public theorem win_5006508028_21002001205440 : Winning 24 0x5006508028 0x21002001205440 :=
  nodePacked 2 0 false
    [(0x6adefd8ff88f2313, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 18 30 (.force 34 50 (.fork 42 46 62)))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500650802c_421002001205440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500650802c_8021002001205440,
     True.intro⟩

public theorem win_5006508028_421002001205040 : Winning 24 0x5006508028 0x421002001205040 :=
  nodePacked 63 0 false
    [(0x1000220140050111, .force 47 31 (.force 43 23 (.force 35 39 (.fork 19 28 51)))),
    (0x6bdedd8eb88a2a86, .force 10 0 (.force 30 18 (.fork 60 41 45)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1044066100009_8000490001e01100,
     True.intro⟩

public theorem win_5006508028_8021002001205040 : Winning 24 0x5006508028 0x8021002001205040 :=
  nodePacked 58 0 false
    [(0x1, .force 42 10 (.force 2 62 (.force 30 18 (.fork 60 41 45)))),
    (0x7bdebb8fd88f2b96, .fork 10 0 42),
    (0x40000000000, .force 0 10 (.force 2 1 (.fork 60 40 41)))]
    [10, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_102a061600001_101820100e108000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_102a061600001_121820000e108000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_102a061600001_105820000e108000,
     True.intro⟩

public theorem win_5006508408_1002001205064 : Winning 24 0x5006508408 0x1002001205064 :=
  nodePacked 53 0 false
    [(0xefdadd8bb88b2313, .force 7 11 (.force 30 18 (.fork 60 41 45))),
    (0x880, .force 4 52 (.force 30 18 (.fork 60 41 45))),
    (0x1004220440040000, .force 42 58 (.force 8 59 (.fork 11 7 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006708100_1000002000815811 : Winning 24 0x5006708100 0x1000002000815811 :=
  nodePacked 48 1 false
    [(0xe6fe6080600626ee, .force 24 27 (.force 40 56 (.force 44 32 (.force 41 35 (.fork 42 43 59))))),
    (0x80000, .force 6 54 (.force 17 29 (.force 18 30 (.force 27 24 (.force 33 3 (.force 51 39 (.fork 49 1 50))))))),
    (0x120a01000000, .force 28 19 (.force 6 54 (.force 42 59 (.force 58 10 (.force 63 53 (.force 31 47 (.fork 29 17 30))))))),
    (0x8000000, .force 6 54 (.force 17 29 (.force 18 30 (.force 33 3 (.force 1 49 (.force 41 61 (.force 44 35 (.force 40 32 (.fork 42 43 59))))))))),
    (0x9008d0580000000, .force 18 30 (.force 3 33 (.force 27 24 (.force 51 39 (.fork 19 28 35)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005006708100_1000002010815811,
     True.intro⟩

public theorem win_5006708100_1000002001815011 : Winning 24 0x5006708100 0x1000002001815011 :=
  nodePacked 32 1 false
    [(0xe7ff8880f80e2eee, .force 44 40 (.force 35 41 (.force 42 59 (.fork 34 33 46)))),
    (0x800640600000000, .force 44 40 (.force 41 35 (.force 9 57 (.fork 11 10 56)))),
    (0x800000000, .force 6 54 (.force 28 19 (.force 40 44 (.force 42 59 (.force 10 58 (.force 9 11 (.fork 41 43 57))))))),
    (0x130000000000, .force 28 19 (.force 6 54 (.force 18 30 (.force 42 59 (.force 10 58 (.force 11 9 (.force 3 7 (.force 33 48 (.fork 34 35 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006708100_1000002010815011 : Winning 24 0x5006708100 0x1000002010815011 :=
  nodePacked 44 1 false
    [(0xeefeee8e60062eee, .force 24 27 (.fork 40 32 56)),
    (0x10089080000, .force 41 35 (.force 11 56 (.fork 9 10 57))),
    (0x101000000000000, .force 32 40 (.force 42 59 (.force 35 41 (.fork 34 33 46))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a06628004_800212009080b,
     True.intro⟩

public theorem win_5006708100_1000002100815011 : Winning 24 0x5006708100 0x1000002100815011 :=
  nodePacked 48 1 false
    [(0xe2fee08e600620ee, .force 42 59 (.force 24 27 (.force 56 40 (.force 10 58 (.fork 11 9 41))))),
    (0xd00090080000e00, .force 18 30 (.force 3 33 (.force 27 24 (.force 51 39 (.fork 19 28 35))))),
    (0x20009080000, .force 42 59 (.force 10 58 (.force 11 9 (.force 18 30 (.fork 3 7 33))))),
    (0x100000000000, .force 28 19 (.force 6 54 (.force 18 30 (.force 3 33 (.force 11 7 (.force 9 10 (.fork 41 56 57)))))))]
    [28, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005006708100_1000002110815011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005006708100_1000042100815011,
     True.intro⟩

public theorem win_5006708100_1001002000815011 : Winning 24 0x5006708100 0x1001002000815011 :=
  nodePacked 32 1 false
    [(0xeeeeee8e60062eee, .force 24 27 (.fork 40 44 56)),
    (0x99080000, .force 44 40 (.force 35 41 (.force 42 59 (.fork 34 33 46)))),
    (0x10000000000, .force 42 59 (.force 10 58 (.force 11 9 (.force 34 46 (.force 35 33 (.fork 41 44 56)))))),
    (0x100000000000, .force 28 19 (.force 6 54 (.force 27 24 (.force 59 42 (.force 11 43 (.force 9 10 (.fork 41 56 57)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5106708100_1011002000815011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5106708100_1101002000815011,
     True.intro⟩

public theorem win_5006708100_1800002000815011 : Winning 24 0x5006708100 0x1800002000815011 :=
  nodePacked 48 1 false
    [(0xa7768d05a0022e66, .force 27 24 (.force 18 30 (.force 3 33 (.force 51 39 (.fork 19 28 35))))),
    (0x40040008, .force 6 54 (.force 17 29 (.force 27 24 (.force 51 39 (.force 49 50 (.force 1 33 (.force 41 61 (.force 9 57 (.fork 11 10 56))))))))),
    (0x80008000000080, .force 17 29 (.force 18 30 (.force 24 27 (.force 33 3 (.force 1 49 (.force 41 61 (.fork 56 11 40))))))),
    (0x8000809080000, .force 18 30 (.force 3 33 (.force 11 7 (.force 9 10 (.fork 41 56 57))))),
    (0x220200000000, .force 18 30 (.force 27 24 (.force 51 39 (.force 50 49 (.force 2 34 (.force 54 6 (.fork 62 42 58))))))),
    (0x100000000000, .force 28 19 (.force 6 54 (.force 18 30 (.force 3 33 (.force 11 7 (.force 9 10 (.fork 41 56 57))))))),
    (0x4000400000000000, .force 24 27 (.force 56 40 (.force 11 41 (.force 3 7 (.fork 18 30 33)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005006708100_1800002010815011,
     True.intro⟩

public theorem win_50068000e4_b4002000700010 : Winning 24 0x50068000e4 0xb4002000700010 :=
  nodePacked 54 0 false
    [(0xff02ff8ff00fef0b, .force 24 27 (.fork 12 48 51)),
    (0x1000, .force 10 14 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 15 0 3))))),
    (0x9000009000000, .force 10 14 (.force 15 0 (.force 11 3 (.force 8 9 (.fork 42 58 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006c02280_1000800010d04c : Winning 24 0x5006c02280 0x1000800010d04c :=
  nodePacked 10 0 false
    [(0x91090001, .force 1 5 (.force 8 11 (.fork 42 58 59))),
    (0xffefff2f60260930, .force 27 24 (.fork 19 28 31))]
    [1, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006c02680_1000800010d04e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006c02680_1000800810d04c,
     True.intro⟩

public theorem win_5006c02280_1000800010d448 : Winning 24 0x5006c02280 0x1000800010d448 :=
  nodePacked 2 0 false
    [(0x91090001, .force 5 1 (.force 18 30 (.force 34 50 (.fork 42 46 62)))),
    (0xffefff2f60260912, .force 27 24 (.fork 19 28 31))]
    [5, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006c02284_1000800010d468,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006c02284_1000800810d448,
     True.intro⟩

public theorem win_5006c02280_1000800810d048 : Winning 24 0x5006c02280 0x1000800810d048 :=
  nodePacked 51 0 false
    [(0x200023, .force 41 57 (.force 30 18 (.force 28 19 (.force 29 31 (.force 45 61 (.fork 37 33 49)))))),
    (0xdde5dd0dd10f0910, .force 1 5 (.force 37 49 (.force 41 57 (.force 61 21 (.fork 45 29 33))))),
    (0x2200000020000000, .force 18 30 (.force 1 5 (.force 49 37 (.force 17 33 (.fork 19 16 28))))),
    (0x2002200000000, .force 1 5 (.force 19 28 (.force 18 30 (.force 16 17 (.force 41 57 (.fork 21 31 61)))))),
    (0x20000000000, .force 1 5 (.force 19 28 (.force 18 30 (.force 49 37 (.fork 17 16 33))))),
    (0x200000000000, .force 30 18 (.force 1 5 (.force 28 19 (.force 31 29 (.force 41 57 (.fork 21 16 61))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100a006304410_8000100180b023,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100a006304410_8000100180b221,
     True.intro⟩

public theorem win_500860a028_b002007001040 : Winning 24 0x500860a028 0xb002007001040 :=
  nodePacked 50 0 false
    [(0xcff0fd8ff09f4d95, .force 1 9 (.fork 41 60 61)),
    (0x3000020000000202, .force 20 23 (.fork 4 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008708101_1042007801400 : Winning 24 0x5008708101 0x1042007801400 :=
  nodePacked 58 1 false
    [(0xfb6c7b8ef00f4aee, .fork 4 52 55),
    (0x90000000000010, .force 54 6 (.force 60 40 (.fork 51 39 57)))]
    [13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_102081c011081_1208000102488808,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_102081c011081_1008000142488808,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_102081c011081_1008200102488808,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_102081c011081_1048000102488808,
     True.intro⟩

public theorem win_5008708101_1042007803000 : Winning 24 0x5008708101 0x1042007803000 :=
  nodePacked 49 1 false
    [(0xfb6c7b8ef00f4aee, .fork 4 52 55),
    (0x90000000000010, .force 54 6 (.force 60 40 (.fork 51 39 57))),
    (0x400000000000000, .force 10 5 (.fork 4 52 55))]
    [10, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100180ae04008_c02e204108000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100180ae04008_c02e004108800,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100180ae04008_10c02e004108000,
     True.intro⟩

public theorem win_5008708101_1042107801000 : Winning 24 0x5008708101 0x1042107801000 :=
  nodePacked 47 1 false
    [(0xfb6c7b8ef00f4aee, .fork 4 52 55),
    (0x490000000000010, .force 10 5 (.force 11 9 (.force 60 40 (.fork 3 7 41))))]
    [10, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1e000c18801_80000e1084200408,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1e000c18801_80000e108420000a,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1e000c18801_a0000e1084200008,
     True.intro⟩

public theorem win_5008708101_1842007801000 : Winning 24 0x5008708101 0x1842007801000 :=
  nodePacked 32 1 false
    [(0xebfc6a8ef00f4afe, .fork 40 44 60),
    (0x1400110000000000, .force 10 5 (.fork 4 52 55))]
    [10, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5108708101_1842007801400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5108708101_1842007803000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5108708101_3842007801000,
     True.intro⟩

public theorem win_5008708101_3042007801000 : Winning 24 0x5008708101 0x3042007801000 :=
  nodePacked 13 1 false
    [(0xfb607b8ef00f4aee, .fork 4 52 55),
    (0x490000000000010, .force 10 5 (.force 60 40 (.force 11 9 (.fork 3 7 41)))),
    (0x4000000000000, .force 51 39 (.fork 4 52 55))]
    [10, 32, 47, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500870a101_3042007801400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500870a101_3042107801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500870a101_3842007801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500870a101_b042007801000,
     True.intro⟩

public theorem win_500c601480_800a000028071 : Winning 24 0x500c601480 0x800a000028071 :=
  nodePacked 34 1 false
    [(0xfbf7bb0bf39d6b0e, .fork 42 46 58),
    (0x400440000000000, .fork 24 25 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_500c601480_800a400008071 : Winning 24 0x500c601480 0x800a400008071 :=
  nodePacked 17 1 false
    [(0xfff6ff0bf09d6b0e, .fork 24 25 48),
    (0x1000003000000, .force 18 30 (.fork 16 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_500e602008_800100202180d000 : Winning 24 0x500e602008 0x800100202180d000 :=
  nodePacked 46 0 false
    [(0x63502d8700060ff7, .force 19 28 (.force 35 51 (.fork 41 44 60))),
    (0x1008100050110000, .force 42 34 (.force 58 10 (.force 59 8 (.force 11 43 (.fork 56 41 57))))),
    (0x886800800080000, .force 31 16 (.force 41 60 (.force 9 57 (.fork 1 5 61)))),
    (0x20000000000, .force 42 34 (.force 8 59 (.force 2 62 (.force 1 0 (.force 9 5 (.fork 10 11 58))))))]
    [31, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08002_10080200081a000d,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08002_120802000812000d,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08002_104802000812000d,
     True.intro⟩

public theorem win_500e602008_800100208180d000 : Winning 24 0x500e602008 0x800100208180d000 :=
  nodePacked 47 0 false
    [(0x4bde5d8f101d0ff5, .force 29 17 (.force 61 45 (.fork 41 1 60))),
    (0x2000200000020002, .force 19 28 (.force 35 51 (.fork 41 44 60))),
    (0x40000000, .force 54 6 (.force 60 41 (.force 51 57 (.fork 19 28 35)))),
    (0x20000000000, .force 4 55 (.force 30 18 (.force 20 52 (.force 19 28 (.force 54 6 (.force 51 35 (.force 60 57 (.force 0 40 (.fork 17 29 34))))))))),
    (0x1000000000000000, .force 29 17 (.force 30 18 (.force 61 45 (.force 41 1 (.force 44 35 (.force 40 32 (.force 43 42 (.fork 11 56 59))))))))]
    [29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08002_10080200081a000d,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08002_120802000818000d,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08002_104802000818000d,
     True.intro⟩

public theorem win_500e602008_802100200180d000 : Winning 24 0x500e602008 0x802100200180d000 :=
  nodePacked 58 0 false
    [(0x4bde5d8f101d0ff5, .force 29 17 (.force 61 45 (.fork 41 1 60))),
    (0x3000a20040020002, .force 31 16 (.force 54 6 (.force 62 50 (.fork 42 2 10))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_10a6020700004_800044100080104b,
     transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_10a6020700004_800044100080101b,
     True.intro⟩

public theorem win_500e602008_840100200180d000 : Winning 24 0x500e602008 0x840100200180d000 :=
  nodePacked 53 0 false
    [(0x4bde5d8f101d0ff5, .force 29 17 (.force 61 45 (.fork 41 1 60))),
    (0x3000a20040020002, .force 31 16 (.force 55 4 (.fork 54 6 52)))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1044426c00010_8000480000241149,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1044426c00010_800048000024110d,
     True.intro⟩

public theorem win_5014408818_10001020000050c5 : Winning 24 0x5014408818 0x10001020000050c5 :=
  nodePacked 10 1 false
    [(0xee6eef8feb0f2322, .force 20 52 (.fork 21 23 55)),
    (0x191000000a00000, .force 8 9 (.force 25 19 (.fork 42 58 59)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5014408c18_10001020001050c5,
     True.intro⟩

public theorem win_5014408818_10001020000054c1 : Winning 24 0x5014408818 0x10001020000054c1 :=
  nodePacked 2 1 false
    [(0xee6eef8feb0f2322, .force 20 52 (.fork 21 23 55)),
    (0x191000000a00000, .force 18 30 (.force 34 50 (.fork 42 46 62)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_501440881c_10001020001054c1,
     True.intro⟩

public theorem win_5014408818_10001020001050c1 : Winning 24 0x5014408818 0x10001020001050c1 :=
  nodePacked 40 1 false
    [(0xeeffcc8de0a72222, .force 25 19 (.force 56 41 (.fork 24 8 27))),
    (0x10022020b080100, .force 30 18 (.force 31 29 (.fork 21 16 55)))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_610026d002_10002020120b9,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_610026d002_1000202012079,
     True.intro⟩

public theorem win_501450800c_1011100001245000 : Winning 24 0x501450800c 0x1011100001245000 :=
  nodePacked 56 0 false
    [(0xeeeeedafea8b2773, .fork 11 7 41),
    (0x20000000880, .force 19 25 (.force 51 35 (.fork 39 27 37)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
