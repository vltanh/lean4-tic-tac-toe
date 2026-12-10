module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5001ea8004_801841010008b : Winning 23 0x5001ea8004 0x801841010008b :=
  nodePacked 60 4 false
    [(0xeff7fe2b62007f70, .force 31 27 (.fork 16 18 26)),
    (0x8c050000, .force 6 54 (.force 14 10 (.fork 12 13 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5001ea8004_100800841010008b : Winning 23 0x5001ea8004 0x100800841010008b :=
  nodePacked 40 4 false
    [(0xee001270, .force 44 32 (.force 42 62 (.fork 41 35 43))),
    (0xefb7ee2b00056d00, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100000000000, .force 12 48 (.force 31 27 (.fork 16 18 26)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8004_104800841010008b,
     True.intro⟩

public theorem win_5004604588_4022200009071 : Winning 23 0x5004604588 0x4022200009071 :=
  nodePacked 45 1 false
    [(0xbbfb9989bb9b2a02, .force 30 18 (.force 42 58 (.fork 62 2 46))),
    (0x4400040440040004, .force 11 9 (.force 23 20 (.force 43 63 (.force 27 59 (.fork 31 16 19))))),
    (0x400000000000, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604588_4222000009071 : Winning 23 0x5004604588 0x4222000009071 :=
  nodePacked 33 1 false
    [(0xeffadd8dbb9b2a06, .fork 18 30 48),
    (0x40000, .force 16 31 (.force 20 23 (.force 28 24 (.force 42 58 (.fork 25 19 59))))),
    (0x1001000000000000, .force 30 18 (.force 42 58 (.fork 46 34 62)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604588_4222040009071,
     True.intro⟩

public theorem win_500460812c_222000054d1 : Winning 23 0x500460812c 0x222000054d1 :=
  nodePacked 45 1 false
    [(0xefffdd8dbb9b2a02, .fork 30 18 60),
    (0x1000000040040000, .force 31 16 (.force 63 47 (.fork 23 20 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500460812c_2220000054d1 : Winning 23 0x500460812c 0x2220000054d1 :=
  nodePacked 33 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004608528_222000050d5 : Winning 23 0x5004608528 0x222000050d5 :=
  nodePacked 45 1 false
    [(0xefffdd8dbb9b2a02, .fork 30 18 60),
    (0x1000000040040000, .force 31 16 (.force 63 47 (.fork 23 20 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004608528_2220000050d5 : Winning 23 0x5004608528 0x2220000050d5 :=
  nodePacked 33 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006508025_1001002011205410 : Winning 23 0x5006508025 0x1001002011205410 :=
  nodePacked 44 1 false
    [(0x2080000088a, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0xeeeeed87e88f2340, .force 3 1 (.force 41 35 (.fork 11 7 56)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a06428121_b0020002c0c0a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a06428121_d0020002c0c0a,
     True.intro⟩

public theorem win_5006508025_1011002001205410 : Winning 23 0x5006508025 0x1011002001205410 :=
  nodePacked 56 1 false
    [(0x200012000000088a, .force 28 19 (.force 18 30 (.force 34 50 (.fork 42 46 62)))),
    (0xceeeed8fe88f2340, .force 3 1 (.fork 11 7 41))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_1040206284228_2200005b503,
     True.intro⟩

public theorem win_5006508025_1101002001205410 : Winning 23 0x5006508025 0x1101002001205410 :=
  nodePacked 52 1 false
    [(0xaee0ba8ba8832aca, .force 28 19 (.force 18 30 (.force 34 50 (.fork 42 46 62)))),
    (0x4004040440040000, .force 3 1 (.force 7 11 (.force 54 6 (.force 55 53 (.force 39 23 (.force 51 27 (.fork 19 28 35))))))),
    (0xa400000080000, .force 62 42 (.force 18 30 (.force 50 34 (.fork 54 6 58))))]
    [8, 28, 40] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100608aa4000a_800a808a04488000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100608aa4000a_808a808204488000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100608aa4000a_800a888204488000,
     True.intro⟩

public theorem win_500650802c_421002001205440 : Winning 23 0x500650802c 0x421002001205440 :=
  nodePacked 63 0 false
    [(0x6bdedd8fb88b2b93, .force 30 18 (.fork 60 41 45)),
    (0x1000220040040000, .force 31 47 (.force 23 43 (.fork 19 27 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500650802c_8021002001205440 : Winning 23 0x500650802c 0x8021002001205440 :=
  nodePacked 58 0 false
    [(0x1, .force 42 62 (.force 30 18 (.fork 60 41 45))),
    (0x3000030000000002, .force 18 30 (.force 50 34 (.fork 62 42 54))),
    (0x4bdebc8fd88f2b90, .force 0 1 (.fork 60 40 41))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_102a061600011_121820100e108000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_102a061600011_105820100e108000,
     True.intro⟩

public theorem win_5006c02284_1000800010d468 : Winning 23 0x5006c02284 0x1000800010d468 :=
  nodePacked 0 1 false
    [(0xffefff2f60260912, .force 27 24 (.fork 19 28 31)),
    (0x91090000, .force 18 30 (.force 34 50 (.fork 42 46 62)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006c02285_1000800810d468,
     True.intro⟩

public theorem win_5006c02284_1000800810d448 : Winning 23 0x5006c02284 0x1000800810d448 :=
  nodePacked 51 0 false
    [(0x400000001, .force 5 1 (.force 42 62 (.force 41 57 (.force 40 43 (.fork 44 32 35))))),
    (0xeee0ff0bb12b0912, .force 49 37 (.force 50 48 (.fork 18 30 34))),
    (0x1107002040040000, .force 41 57 (.force 44 35 (.force 40 32 (.fork 42 43 62))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100a006304412_8000100180b261,
     True.intro⟩

public theorem win_5006c02680_1000800010d04e : Winning 23 0x5006c02680 0x1000800010d04e :=
  nodePacked 0 4 false
    [(0xffefff2f60260930, .force 27 24 (.fork 19 28 31)),
    (0x91090000, .force 8 11 (.fork 42 58 59))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006c02681_1000800810d04e,
     True.intro⟩

public theorem win_5006c02680_1000800810d04c : Winning 23 0x5006c02680 0x1000800810d04c :=
  nodePacked 51 0 false
    [(0xc00040000000901, .force 1 5 (.force 19 28 (.force 18 30 (.force 49 37 (.fork 17 16 33))))),
    (0xf3e7fb2ff12f0030, .force 42 58 (.fork 8 11 59))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100a006304610_8000100180b027,
     True.intro⟩

public theorem win_500870a101_3042007801400 : Winning 23 0x500870a101 0x3042007801400 :=
  nodePacked 58 1 false
    [(0xfb647b0ef00f4a6e, .force 51 39 (.fork 4 52 55)),
    (0x90008000000090, .force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 3))))]
    [32, 47, 51] (by decide +kernel)
    ⟨transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_105704081000a_3100028004740001,
     transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_105704081000a_3000028004740801,
     transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_105704081000a_b000028004740001,
     True.intro⟩

public theorem win_500870a101_3042107801000 : Winning 23 0x500870a101 0x3042107801000 :=
  nodePacked 47 1 false
    [(0xfb607b8ef00f4aee, .fork 4 52 55),
    (0x490000000000010, .force 10 5 (.force 60 40 (.force 11 9 (.fork 3 7 41)))),
    (0x4000000000000, .force 51 39 (.fork 4 52 55))]
    [10, 51] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1e000c18803_a0000e1084200408,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1e000c18803_b0000e1084200008,
     True.intro⟩

public theorem win_500870a101_3842007801000 : Winning 23 0x500870a101 0x3842007801000 :=
  nodePacked 32 1 false
    [(0xeff06a8ef00f4ade, .force 10 5 (.fork 40 44 60)),
    (0x1004110000000020, .force 51 39 (.fork 4 52 55))]
    [10, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_510870a101_3842007801400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_510870a101_b842007801000,
     True.intro⟩

public theorem win_500870a101_b042007801000 : Winning 23 0x500870a101 0xb042007801000 :=
  nodePacked 50 1 false
    [(0xfb607b8ef00f4aee, .fork 4 52 55),
    (0x490000000000010, .force 10 5 (.force 60 40 (.force 11 9 (.fork 3 7 41))))]
    [10, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a001e05808_d02400e108200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a001e05808_d02480e108000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a001e05808_d12400e108000,
     True.intro⟩

public theorem win_501440881c_10001020001054c1 : Winning 23 0x501440881c 0x10001020001054c1 :=
  nodePacked 40 1 false
    [(0xaeeee08febaf2322, .force 41 56 (.fork 42 43 62)),
    (0x41110e0000000000, .force 30 18 (.force 31 29 (.fork 21 16 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014408c18_10001020001050c5 : Winning 23 0x5014408c18 0x10001020001050c5 :=
  nodePacked 40 1 false
    [(0xeeffec8feaaf2022, .force 8 9 (.fork 56 24 41)),
    (0x100020001000300, .force 30 18 (.force 21 55 (.fork 31 16 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014602409_1004000211d110 : Winning 23 0x5014602409 0x1004000211d110 :=
  nodePacked 59 1 false
    [(0x6, .force 18 30 (.force 37 39 (.force 33 48 (.fork 41 45 60)))),
    (0xc7eff9afe98e0ae0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 1 2 (.force 37 39 (.fork 5 9 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014602409_81004000211d010 : Winning 23 0x5014602409 0x81004000211d010 :=
  nodePacked 8 1 false
    [(0xa26, .force 18 30 (.force 33 48 (.force 37 39 (.fork 41 45 60)))),
    (0xf7effbafe98e00c0, .force 1 2 (.fork 9 5 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_5024e11001_80db188000 : Winning 23 0x5024e11001 0x80db188000 :=
  nodePacked 51 1 false
    [(0x6ff79b2f00066ffe, .fork 63 42 46),
    (0x440000000000, .fork 4 8 55)]
    [45, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100480244500b_e802700022004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100480244500b_e042700022004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100480244500b_e022700022004,
     True.intro⟩

public theorem win_5024e11001_2000db188000 : Winning 23 0x5024e11001 0x2000db188000 :=
  nodePacked 60 1 false
    [(0x6ff79b2f00066ffe, .fork 63 42 46),
    (0x8440000000000, .force 39 37 (.fork 4 8 55))]
    [39, 63] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1005010601189_1110010085110810,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1005010601189_1110010087110010,
     True.intro⟩

public theorem win_5024e11001_10000000db188000 : Winning 23 0x5024e11001 0x10000000db188000 :=
  nodePacked 45 1 false
    [(0x6ff79b2f00066ffe, .fork 63 42 46),
    (0x8440000000000, .force 39 37 (.fork 4 8 55))]
    [39, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28226a10009_82000d84e8000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28226a10009_80080000d84e8000,
     True.intro⟩

public theorem win_5024e11001_80000000db188000 : Winning 23 0x5024e11001 0x80000000db188000 :=
  nodePacked 47 1 false
    [(0x6f7d5f0f00064f6e, .force 39 37 (.fork 55 4 7)),
    (0x82002000002090, .force 14 50 (.force 6 54 (.force 2 10 (.fork 3 1 9))))]
    [39, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_5081e421001_8080081bd0008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_5081e421001_8000281bd0008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_5081e421001_9000081bd0008,
     True.intro⟩

public theorem win_5046202601_100008104504e : Winning 23 0x5046202601 0x100008104504e :=
  nodePacked 33 4 false
    [(0x7bfafba938db89b0, .fork 42 58 63),
    (0x8400040000000000, .fork 37 39 49)]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202601_100048104504e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202601_500008104504e,
     True.intro⟩

public theorem win_5082ea8000_800803c100089 : Winning 23 0x5082ea8000 0x800803c100089 :=
  nodePacked 48 1 false
    [(0x84f08c0800000450, .force 16 18 (.force 12 24 (.force 13 14 (.force 49 37 (.force 1 33 (.force 41 61 (.fork 9 5 57))))))),
    (0x20, .force 12 24 (.force 16 18 (.force 63 47 (.force 53 58 (.force 13 14 (.force 49 37 (.force 61 57 (.fork 1 33 41)))))))),
    (0x6b06722740046900, .force 54 6 (.force 63 47 (.force 53 58 (.fork 55 4 52)))),
    (0x1001200, .force 16 18 (.force 63 47 (.force 53 58 (.force 37 5 (.force 49 13 (.force 1 33 (.fork 61 41 57))))))),
    (0x10000, .force 24 12 (.force 63 47 (.force 53 58 (.force 37 5 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))))]
    [1, 2, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_100430202c00b_a072000052204,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_100430202c00b_a0e2000052204,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_100430202c00b_400a062000052204,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_100430202c00b_a062000452204,
     True.intro⟩

public theorem win_5106708100_1011002000815011 : Winning 23 0x5106708100 0x1011002000815011 :=
  nodePacked 56 1 false
    [(0xeeeeee8ee80e2eee, .fork 40 24 44),
    (0x11000000, .force 44 40 (.fork 41 11 35)),
    (0x110000000000, .force 28 19 (.force 42 59 (.force 10 58 (.fork 11 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5106708100_1101002000815011 : Winning 23 0x5106708100 0x1101002000815011 :=
  nodePacked 52 1 false
    [(0xe0ee8880f90e2eee, .force 44 40 (.force 35 41 (.force 42 59 (.fork 34 33 46)))),
    (0xe00640600000000, .force 19 28 (.force 44 40 (.force 27 24 (.force 51 39 (.fork 35 3 41))))),
    (0x130800000000, .force 28 19 (.force 18 30 (.force 54 6 (.force 55 53 (.force 27 24 (.force 51 39 (.fork 59 42 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5108708101_1842007801400 : Winning 23 0x5108708101 0x1842007801400 :=
  nodePacked 58 1 false
    [(0xfb6c7b8ef00f4aee, .fork 4 52 55),
    (0x90000000000010, .fork 40 44 60)]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_102085c011081_1208200102488808,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_102085c011081_1048200102488808,
     True.intro⟩

public theorem win_5108708101_1842007803000 : Winning 23 0x5108708101 0x1842007803000 :=
  nodePacked 49 1 false
    [(0xfb6c7b8ef00f4aee, .fork 4 52 55),
    (0x490000000000010, .force 10 5 (.fork 40 44 60))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100180ae04808_10c02e204108000,
     True.intro⟩

public theorem win_5108708101_3842007801000 : Winning 23 0x5108708101 0x3842007801000 :=
  nodePacked 13 1 false
    [(0xeff06a8ef00f4ade, .force 10 5 (.fork 40 44 60)),
    (0x1004110000000020, .force 51 39 (.fork 4 52 55))]
    [10, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_510870a101_3842007801400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_510870a101_b842007801000,
     True.intro⟩

public theorem win_5204604128_40220100410d1 : Winning 23 0x5204604128 0x40220100410d1 :=
  nodePacked 42 1 false
    [(0x66fba080c09ba606, .force 34 46 (.force 32 35 (.force 25 59 (.force 24 27 (.fork 40 44 56))))),
    (0x800000022000800, .force 10 58 (.force 23 20 (.force 34 46 (.force 63 43 (.force 35 32 (.force 19 51 (.fork 31 16 27))))))),
    (0x8100490909000000, .force 10 58 (.force 9 11 (.force 1 13 (.force 17 49 (.fork 25 29 59))))),
    (0x400000000, .force 2 62 (.force 25 59 (.force 17 29 (.force 1 49 (.force 9 13 (.fork 10 11 58))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26008628214_8000810601202b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26008628214_8100810600202b,
     True.intro⟩

public theorem win_5204604128_40220800410d1 : Winning 23 0x5204604128 0x40220800410d1 :=
  nodePacked 34 1 false
    [(0x77f2b9804992ae06, .force 35 32 (.force 42 46 (.force 25 59 (.fork 19 28 51)))),
    (0x910010000, .force 20 23 (.force 42 46 (.force 10 58 (.force 9 11 (.force 1 13 (.force 17 49 (.fork 25 29 59))))))),
    (0x2080000, .force 23 20 (.force 32 35 (.force 40 44 (.force 42 46 (.force 56 24 (.force 58 10 (.force 57 59 (.force 62 2 (.force 63 43 (.force 48 53 (.fork 60 52 61))))))))))),
    (0x8809440020000000, .force 20 23 (.force 32 35 (.force 40 44 (.force 24 56 (.force 28 16 (.fork 25 19 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204604128_41220100010d1 : Winning 23 0x5204604128 0x41220100010d1 :=
  nodePacked 60 1 false
    [(0xeffaed8dab9bae06, .fork 18 30 48),
    (0x1000000040000, .force 23 20 (.force 63 43 (.force 62 61 (.force 46 30 (.fork 42 2 34))))),
    (0x40000000, .force 23 20 (.force 63 43 (.force 62 61 (.force 42 2 (.force 58 10 (.fork 48 18 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204604128_10040220100010d1 : Winning 23 0x5204604128 0x10040220100010d1 :=
  nodePacked 44 1 false
    [(0xef7aed0dab0bae06, .force 20 23 (.fork 18 30 48)),
    (0x1000040040000, .force 20 23 (.force 32 40 (.force 34 35 (.force 42 46 (.force 10 58 (.force 9 11 (.force 1 13 (.force 25 59 (.fork 17 29 49))))))))),
    (0x80008000900000, .force 40 32 (.fork 18 30 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204604188_4222000009071 : Winning 23 0x5204604188 0x4222000009071 :=
  nodePacked 10 1 false
    [(0xeffadd8dbb9b2a06, .fork 18 30 48),
    (0x40000, .force 16 31 (.force 20 23 (.force 28 24 (.force 42 58 (.fork 25 19 59))))),
    (0x1001000000000000, .force 30 18 (.force 42 58 (.fork 46 34 62)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604588_4222040009071,
     True.intro⟩

public theorem win_5204604188_4322010001051 : Winning 23 0x5204604188 0x4322010001051 :=
  nodePacked 60 1 false
    [(0xeffa0d8dab9bae26, .fork 18 30 48),
    (0x1000040040000, .force 15 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_102600822a014_8000010711002b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_102600822a014_8000011701002b,
     True.intro⟩

public theorem win_5204604188_1004222010001051 : Winning 23 0x5204604188 0x1004222010001051 :=
  nodePacked 44 1 false
    [(0xeffacd8dab0b2e26, .force 20 23 (.fork 18 30 48)),
    (0x1000000008000, .force 30 18 (.force 46 62 (.force 34 42 (.fork 32 35 40)))),
    (0x40040000, .force 15 11 (.force 31 16 (.force 63 47 (.fork 23 20 43)))),
    (0x900000, .force 40 32 (.fork 18 30 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_520460810c_2220000054d1 : Winning 23 0x520460810c 0x2220000054d1 :=
  nodePacked 5 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204608128_2220000050d5 : Winning 23 0x5204608128 0x2220000050d5 :=
  nodePacked 10 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204608128_2220000054d1 : Winning 23 0x5204608128 0x2220000054d1 :=
  nodePacked 2 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204608508_2220000050d5 : Winning 23 0x5204608508 0x2220000050d5 :=
  nodePacked 5 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_521c600202_2001002003141048 : Winning 23 0x521c600202 0x2001002003141048 :=
  nodePacked 42 0 false
    [(0x2001, .force 49 17 (.force 2 62 (.force 4 55 (.force 10 58 (.force 11 8 (.force 16 31 (.force 43 59 (.fork 41 40 56)))))))),
    (0x40066005e00b4004, .force 13 5 (.force 10 58 (.force 11 8 (.force 43 59 (.fork 41 40 56))))),
    (0x9ff89b8800808db0, .force 46 34 (.force 31 16 (.force 30 29 (.fork 62 2 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5246202600_100008104504e : Winning 23 0x5246202600 0x100008104504e :=
  nodePacked 0 4 false
    [(0x7bfafba938db89b0, .fork 42 58 63),
    (0x8400040000000000, .fork 37 39 49)]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202601_100048104504e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202601_500008104504e,
     True.intro⟩

public theorem win_5246202600_100048104504c : Winning 23 0x5246202600 0x100048104504c :=
  nodePacked 50 0 false
    [(0x200a000000001, .force 1 5 (.fork 41 57 61)),
    (0xfff8ff0938db89b0, .fork 37 39 49)]
    [1] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_61a1a420040_8010001011d1208,
     True.intro⟩

public theorem win_5246202600_500008104504c : Winning 23 0x5246202600 0x500008104504c :=
  nodePacked 34 0 false
    [(0x2020020001, .force 1 5 (.fork 41 57 61)),
    (0xfff8ff8918d989b0, .force 49 37 (.fork 17 1 29))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5646202600_500008104504e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5646202600_700008104504c,
     True.intro⟩

public theorem win_5401e88002_801801012008d : Winning 23 0x5401e88002 0x801801012008d :=
  nodePacked 60 4 false
    [(0xeff6de0baa016f70, .force 30 45 (.force 26 18 (.fork 48 12 37))),
    (0x1202044041000, .force 31 27 (.force 63 47 (.fork 61 41 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5401e88002_100800801012008d : Winning 23 0x5401e88002 0x100800801012008d :=
  nodePacked 40 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x201000900010000, .force 54 6 (.force 42 46 (.fork 41 43 61))),
    (0x2000120000000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88002_104800801012008d,
     True.intro⟩

public theorem win_5401e88004_800821012008b : Winning 23 0x5401e88004 0x800821012008b :=
  nodePacked 49 4 false
    [(0xaff1ba29ee017f70, .force 18 50 (.fork 42 46 62)),
    (0x4004440000040000, .force 48 12 (.force 26 37 (.fork 27 25 31)))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100800a704212_8008000181144d,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100800a704212_808000000181144d,
     True.intro⟩

public theorem win_5401e88004_801801012008b : Winning 23 0x5401e88004 0x801801012008b :=
  nodePacked 60 4 false
    [(0xaff5ba29ee057f70, .fork 42 46 62),
    (0x4000440000000000, .force 30 45 (.fork 18 26 50))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1014110280c09_d00060c84110000,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1014110280c09_700060c84110000,
     True.intro⟩

public theorem win_5401e88004_a00801012008b : Winning 23 0x5401e88004 0xa00801012008b :=
  nodePacked 33 4 false
    [(0xaff1ba29ee017f70, .force 50 18 (.fork 42 46 62)),
    (0x4004440000040000, .force 48 12 (.force 26 37 (.fork 27 25 31)))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5601e88004_a01801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5601e88004_100a00801012008b,
     True.intro⟩

public theorem win_5401e88004_100800801012008b : Winning 23 0x5401e88004 0x100800801012008b :=
  nodePacked 40 4 false
    [(0xadb4aa28ee047f70, .force 44 32 (.fork 42 46 62)),
    (0x201000100010000, .force 54 6 (.fork 42 46 62)),
    (0x4000540000000000, .force 12 48 (.force 14 13 (.fork 6 10 54)))]
    [33, 49, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_100800821012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_100a00801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_104800801012008b,
     True.intro⟩

public theorem win_5626c00200_8021480001041048 : Winning 23 0x5626c00200 0x8021480001041048 :=
  nodePacked 58 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320000, .force 41 57 (.fork 37 39 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_5626c00200_8401480001041048 : Winning 23 0x5626c00200 0x8401480001041048 :=
  nodePacked 53 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320000, .force 37 39 (.fork 41 45 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_5a1c620000_90000031c1048 : Winning 23 0x5a1c620000 0x90000031c1048 :=
  nodePacked 9 0 false
    [(0x130500000005, .force 37 39 (.force 5 53 (.fork 1 13 49))),
    (0x2000000000002, .force 50 14 (.force 37 39 (.fork 41 44 45))),
    (0xfff4eca0e081edb0, .force 49 1 (.force 44 41 (.fork 32 34 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000125219_40200020e02160 : Winning 23 0x6000125219 0x40200020e02160 :=
  nodePacked 61 1 false
    [(0xdfb7df9bdd0d8c86, .fork 51 25 34),
    (0x8000402000000, .fork 36 39 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_6000125219_2040000020e02160 : Winning 23 0x6000125219 0x2040000020e02160 :=
  nodePacked 45 1 false
    [(0xddb7dd9ddd0d8c86, .force 41 33 (.fork 25 51 57)),
    (0x208020202000000, .force 1 2 (.fork 36 39 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_600026d042_10002020120b9 : Winning 23 0x600026d042 0x10002020120b9 :=
  nodePacked 32 2 false
    [(0x4000404000404, .force 36 39 (.force 41 61 (.fork 44 35 40))),
    (0xfffaff98f9d80b00, .force 2 10 (.fork 50 26 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_600026d082_1000202012079 : Winning 23 0x600026d082 0x1000202012079 :=
  nodePacked 32 2 false
    [(0xffe0ff9cb9980f04, .force 26 50 (.fork 22 30 52)),
    (0x1e000044400000, .force 36 39 (.force 44 40 (.fork 41 35 61)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
