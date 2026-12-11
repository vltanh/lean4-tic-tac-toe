module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004620010_3000002000000d : Winning 27 0x2004620010 0x3000002000000d :=
  nodePacked 1 5 false
    [(0xdd0ddddddb9dffe0, .force 33 49 (.fork 41 45 61)),
    (0x2242220200000000, .force 55 38 (.force 16 31 (.fork 18 19 30)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620012_b000002000000d,
     True.intro⟩

public theorem win_2004620010_80040042000101 : Winning 27 0x2004620010 0x80040042000101 :=
  nodePacked 59 1 false
    [(0xf70ffbdfb99dfe0e, .force 7 52 (.fork 5 6 53)),
    (0x700000000000e0, .force 31 16 (.force 23 20 (.force 27 19 (.force 43 11 (.force 63 3 (.fork 15 47 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620010_b0000020000009 : Winning 27 0x2004620010 0xb0000020000009 :=
  nodePacked 54 1 false
    [(0xff0fffdf0b90ffe0, .force 18 30 (.fork 16 19 31)),
    (0xd00d0000, .force 38 6 (.force 50 14 (.force 36 39 (.force 48 15 (.force 12 24 (.fork 51 25 49))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2016a00200_200000088081101,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2016a00200_200000088081011,
     True.intro⟩

public theorem win_2004620010_880000042000101 : Winning 27 0x2004620010 0x880000042000101 :=
  nodePacked 42 1 false
    [(0x7767fb4fb90dfe6e, .force 20 23 (.fork 52 7 36)),
    (0x10000000000080, .force 2 62 (.force 16 31 (.force 18 19 (.force 50 34 (.force 10 58 (.fork 14 6 38)))))),
    (0x9000900000, .force 7 52 (.fork 5 6 53))]
    [51, 63] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6016200200_20120800081008,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6016200200_28120800081000,
     True.intro⟩

public theorem win_2004620010_8000000020041101 : Winning 27 0x2004620010 0x8000000020041101 :=
  nodePacked 46 1 false
    [(0x7fcfbfdfdb99ee0e, .force 7 52 (.fork 5 6 53)),
    (0x300000000000e0, .force 38 55 (.force 14 50 (.force 62 30 (.fork 42 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620020_20000002002111 : Winning 27 0x2004620020 0x20000002002111 :=
  nodePacked 12 1 false
    [(0xf7dffbdf3990cece, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 7 52 (.force 48 15 (.force 36 24 (.force 39 38 (.fork 23 20 55)))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621020_20040002002111,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621020_820000002002111,
     True.intro⟩

public theorem win_2004620020_20000002003011 : Winning 27 0x2004620020 0x20000002003011 :=
  nodePacked 8 1 false
    [(0xffd7ff9f39900ece, .force 16 31 (.fork 18 19 30)),
    (0x80084000, .force 15 48 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x40000, .force 16 31 (.force 20 23 (.force 52 7 (.force 24 28 (.force 56 40 (.fork 48 15 60)))))),
    (0x40000000, .force 15 48 (.force 16 31 (.force 7 52 (.force 11 3 (.force 56 41 (.force 24 40 (.fork 20 23 28)))))))]
    [15, 16, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620120_2000000200b011,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2804648040_d004040080088),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620120_20004002003011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620120_28000002003011,
     True.intro⟩

public theorem win_2004620020_20000020041081 : Winning 27 0x2004620020 0x20000020041081 :=
  nodePacked 63 1 false
    [(0x7fde7fde5b986e4e, .force 31 16 (.fork 15 47 48)),
    (0x800000008000, .force 31 16 (.force 23 20 (.force 27 19 (.force 43 3 (.force 11 59 (.force 41 56 (.force 33 45 (.fork 1 49 61)))))))),
    (0x180010000, .force 48 15 (.force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 58 10 (.force 56 52 (.force 57 59 (.fork 54 50 51)))))))))),
    (0x1000000000000, .force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 31 16 (.force 32 47 (.force 19 27 (.force 35 51 (.force 58 10 (.force 50 54 (.force 34 33 (.fork 38 14 46)))))))))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6022a00001_b000008000122000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6022a00001_d000008000122000,
     True.intro⟩

public theorem win_2004620040_4002011208 : Winning 27 0x2004620040 0x4002011208 :=
  nodePacked 51 0 false
    [(0xfdc7fd9ff99ced07, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 0 34 (.force 42 63 (.force 2 62 (.fork 10 14 58))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621040_8044402000081,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621040_8404402000081,
     True.intro⟩

public theorem win_2004620040_20002011208 : Winning 27 0x2004620040 0x20002011208 :=
  nodePacked 57 0 false
    [(0xfdc7fd9ff99ced07, .force 5 53 (.fork 7 4 52)),
    (0x380000000000b0, .force 38 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6242300000_1020004440018,
     True.intro⟩

public theorem win_2004620040_8404400000081 : Winning 27 0x2004620040 0x8404400000081 :=
  nodePacked 42 1 false
    [(0xfff7bb9b3990ef3e, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 10 58 (.fork 2 14 62))]
    [12, 25] (by decide +kernel)
    ⟨moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24006640020_1202240008018),
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6006300200_40020000411048,
     True.intro⟩

public theorem win_2004620100_20041019 : Winning 27 0x2004620100 0x20041019 :=
  nodePacked 1 2 false
    [(0x5ffd9ddddb99eca4, .force 33 49 (.fork 41 45 61)),
    (0x2000200000000, .force 48 15 (.force 41 61 (.force 11 56 (.force 9 10 (.fork 5 13 53))))),
    (0x2000220000000000, .force 5 53 (.force 48 15 (.force 49 33 (.fork 13 9 25))))]
    [6, 9, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620102_20041059,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620102_20041219,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620102_400020041019,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620102_8000000020041019,
     True.intro⟩

public theorem win_2004620100_20041811 : Winning 27 0x2004620100 0x20041811 :=
  nodePacked 63 1 false
    [(0x7ffe7fde5b9866ee, .force 31 16 (.fork 15 47 48)),
    (0x1800180018000, .force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 59 25 (.force 51 55 (.force 57 54 (.fork 58 10 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_20049011 : Winning 27 0x2004620100 0x20049011 :=
  nodePacked 13 1 false
    [(0x2000020000024a, .force 20 23 (.force 25 49 (.force 28 19 (.fork 16 24 31)))),
    (0x7fddbfddd9994c84, .force 5 53 (.force 1 9 (.fork 49 25 33))),
    (0x2000002000000, .force 5 53 (.force 9 1 (.force 11 10 (.force 16 31 (.force 20 23 (.force 56 41 (.fork 24 28 40)))))))]
    [5, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622100_20049031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622100_400020049011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622100_8000000020049011,
     True.intro⟩

public theorem win_2004620100_4002001411 : Winning 27 0x2004620100 0x4002001411 :=
  nodePacked 51 1 false
    [(0xffd7ff9f3990eace, .force 5 53 (.force 18 30 (.fork 16 19 31))),
    (0x200000c00c0020, .force 15 48 (.force 23 20 (.force 39 27 (.fork 7 52 55)))),
    (0x10000, .force 5 53 (.force 48 15 (.force 49 50 (.force 33 1 (.fork 18 3 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_4202001011 : Winning 27 0x2004620100 0x4202001011 :=
  nodePacked 51 1 false
    [(0xfff7ff9d3990eeee, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 48 15 (.force 52 7 (.force 60 56 (.force 54 57 (.fork 53 5 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_204002001011 : Winning 27 0x2004620100 0x204002001011 :=
  nodePacked 51 1 false
    [(0xfff7df9f3990eeee, .force 16 31 (.fork 18 19 30)),
    (0x10000, .force 48 15 (.force 49 50 (.force 33 1 (.fork 18 3 30)))),
    (0xc00c0000, .force 7 52 (.force 15 48 (.force 39 27 (.fork 23 20 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_400020001411 : Winning 27 0x2004620100 0x400020001411 :=
  nodePacked 63 1 false
    [(0x7ffe3fce5a9c6aee, .force 15 48 (.fork 31 16 47)),
    (0x1801101008000, .force 5 53 (.force 16 31 (.fork 18 19 30))),
    (0x80010000, .force 52 7 (.force 23 20 (.force 3 43 (.force 60 41 (.fork 48 15 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_400020001811 : Winning 27 0x2004620100 0x400020001811 :=
  nodePacked 63 1 false
    [(0x7fffbfdf0b90e6ee, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 53 5 (.fork 48 15 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_400020041011 : Winning 27 0x2004620100 0x400020041011 :=
  nodePacked 63 1 false
    [(0x7bdebfdfdb996a0e, .force 53 5 (.fork 48 15 58)),
    (0x4210000000084e0, .force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 32 47 (.force 25 59 (.force 19 28 (.fork 27 24 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_400021001011 : Winning 27 0x2004620100 0x400021001011 :=
  nodePacked 63 1 false
    [(0x7ffebfcf0a90eeee, .force 16 31 (.fork 18 19 30)),
    (0x10d00d0000, .force 48 15 (.fork 53 5 58))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_1026080400020_8420800000808008,
     True.intro⟩

public theorem win_2004620100_400028001011 : Winning 27 0x2004620100 0x400028001011 :=
  nodePacked 63 1 false
    [(0x7fffbfdf0310eeee, .force 16 31 (.fork 18 19 30)),
    (0xd08d0000, .force 53 5 (.fork 48 15 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_400220001011 : Winning 27 0x2004620100 0x400220001011 :=
  nodePacked 63 1 false
    [(0x7fffbfdd0b90eeee, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 48 15 (.fork 53 5 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_804002001011 : Winning 27 0x2004620100 0x804002001011 :=
  nodePacked 51 1 false
    [(0xfff77f9f3990eeee, .force 18 30 (.fork 16 19 31)),
    (0x10000, .force 48 15 (.force 49 50 (.force 33 1 (.fork 18 3 30)))),
    (0xc00c0000, .force 23 20 (.force 15 48 (.force 39 27 (.fork 7 52 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_1000020041011 : Winning 27 0x2004620100 0x1000020041011 :=
  nodePacked 41 1 false
    [(0x2002200200002002, .force 3 60 (.force 16 31 (.force 56 11 (.force 24 40 (.fork 20 23 28))))),
    (0x5ffc9dccda98ceec, .force 33 45 (.fork 1 49 61)),
    (0x100000000, .force 16 31 (.force 1 61 (.fork 33 45 49)))]
    [16, 24, 36, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6006300004_100080101b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6006300004_100080104b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6006300004_100080120b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6006300004_8100080100b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6006300004_800000100080100b,
     True.intro⟩

public theorem win_2004620100_1000021001011 : Winning 27 0x2004620100 0x1000021001011 :=
  nodePacked 36 1 false
    [(0x7ffebfcf0a90eeee, .force 16 31 (.fork 18 19 30)),
    (0xd00c0000, .force 7 52 (.force 39 38 (.fork 23 20 55)))]
    [16, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206300004_100000085000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206300004_108000084000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206300004_800100000084000b,
     True.intro⟩

public theorem win_2004620100_2004002001011 : Winning 27 0x2004620100 0x2004002001011 :=
  nodePacked 51 1 false
    [(0xfff5ff9f3990eeee, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 48 15 (.force 52 7 (.force 60 56 (.force 54 57 (.fork 53 5 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_2400020001011 : Winning 27 0x2004620100 0x2400020001011 :=
  nodePacked 63 1 false
    [(0x7ffdbfdf0b90eeee, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 53 5 (.fork 48 15 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8000002001411 : Winning 27 0x2004620100 0x8000002001411 :=
  nodePacked 38 1 false
    [(0xffd7ff9f3990eace, .force 5 53 (.force 18 30 (.fork 16 19 31))),
    (0x40040020, .force 15 48 (.force 7 52 (.force 3 11 (.force 23 20 (.force 36 39 (.force 63 43 (.fork 31 16 47))))))),
    (0x20000080090000, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8000202001011 : Winning 27 0x2004620100 0x8000202001011 :=
  nodePacked 38 1 false
    [(0xfff7ff9d3990eeee, .force 18 30 (.fork 16 19 31)),
    (0xc0090000, .force 6 54 (.force 53 5 (.force 14 50 (.force 10 2 (.force 58 42 (.fork 48 15 63)))))),
    (0x40000, .force 16 31 (.force 50 14 (.force 7 52 (.force 54 6 (.force 53 5 (.force 58 62 (.fork 48 15 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8200002001011 : Winning 27 0x2004620100 0x8200002001011 :=
  nodePacked 38 1 false
    [(0xfff7df9f3990eeee, .force 16 31 (.fork 18 19 30)),
    (0x80090000, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58))))),
    (0x40000, .force 16 31 (.force 50 14 (.force 7 52 (.force 54 6 (.force 53 5 (.force 58 62 (.fork 48 15 63))))))),
    (0x40000000, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 7 52 (.force 54 6 (.fork 62 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8800002001011 : Winning 27 0x2004620100 0x8800002001011 :=
  nodePacked 38 1 false
    [(0xfff77f9f3990eeee, .force 18 30 (.fork 16 19 31)),
    (0xc0090000, .force 6 54 (.force 14 50 (.force 10 2 (.force 11 9 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))),
    (0x40000, .force 16 31 (.force 20 23 (.force 24 28 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 33 45 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_a000002001011 : Winning 27 0x2004620100 0xa000002001011 :=
  nodePacked 38 1 false
    [(0xfff0ff9f3990eeee, .force 18 30 (.fork 16 19 31)),
    (0x80090000, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58))))),
    (0x4000000040000, .force 48 15 (.force 16 31 (.force 6 54 (.force 20 23 (.force 52 7 (.force 24 28 (.fork 56 40 60))))))),
    (0x40000000, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 7 52 (.force 54 6 (.fork 62 42 58))))))),
    (0x1000000000000, .force 50 14 (.force 16 31 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_10000020041011 : Winning 27 0x2004620100 0x10000020041011 :=
  nodePacked 25 1 false
    [(0x7fefbfdf4000eeee, .force 20 23 (.force 16 31 (.fork 28 19 24))),
    (0x99890000, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))]
    [20, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006620100_10000020141011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006620100_10400020041011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006620100_8010000020041011,
     True.intro⟩

public theorem win_2004620100_100000020041011 : Winning 27 0x2004620100 0x100000020041011 :=
  nodePacked 63 1 false
    [(0x7efe7fde5b986eee, .force 31 16 (.fork 15 47 48)),
    (0x1000000008000, .force 52 7 (.force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 25 59 (.force 19 28 (.fork 27 24 31))))))))),
    (0x800180010000, .force 48 15 (.fork 53 5 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_400400020001011 : Winning 27 0x2004620100 0x400400020001011 :=
  nodePacked 63 1 false
    [(0x7bffbfdf0b90eeee, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 48 15 (.force 52 7 (.force 23 20 (.force 3 43 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_1000000020041011 : Winning 27 0x2004620100 0x1000000020041011 :=
  nodePacked 28 1 false
    [(0x6fffbfdf4a08eeee, .force 20 23 (.fork 16 24 31)),
    (0x81810000, .force 25 19 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [20, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006380004_800000182000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006380004_808000180000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006380004_800800000180000b,
     True.intro⟩

public theorem win_2004620100_8000000020001411 : Winning 27 0x2004620100 0x8000000020001411 :=
  nodePacked 46 1 false
    [(0x7fffbfdf0b906ace, .force 18 30 (.fork 16 19 31)),
    (0x90080020, .force 15 48 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x8000, .force 5 53 (.force 18 30 (.fork 16 19 31))),
    (0x50000, .force 5 53 (.force 20 23 (.force 52 7 (.force 48 15 (.force 56 60 (.force 24 40 (.force 25 27 (.force 13 49 (.force 9 1 (.fork 41 11 57)))))))))),
    (0x40000000, .force 20 23 (.force 16 31 (.force 28 24 (.fork 19 18 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8000000020001811 : Winning 27 0x2004620100 0x8000000020001811 :=
  nodePacked 46 1 false
    [(0x7fffbfdf0b90e6ee, .force 18 30 (.fork 16 19 31)),
    (0x90000, .force 18 30 (.force 52 7 (.force 48 15 (.force 3 33 (.fork 60 41 56))))),
    (0x10000000, .force 5 53 (.force 18 30 (.force 31 16 (.force 52 7 (.force 48 15 (.force 3 33 (.fork 60 41 56))))))),
    (0x40000000, .force 20 23 (.force 16 31 (.force 28 24 (.fork 19 18 25)))),
    (0x80000000, .force 5 53 (.force 30 18 (.force 62 14 (.force 42 2 (.force 47 32 (.force 45 44 (.fork 15 48 60)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810200d,
     True.intro⟩

public theorem win_2004620100_8000000020041011 : Winning 27 0x2004620100 0x8000000020041011 :=
  nodePacked 46 1 false
    [(0xe6e065f0a080206, .force 20 23 (.force 52 7 (.force 48 15 (.force 56 60 (.force 24 40 (.fork 16 28 31)))))),
    (0x10090000420, .force 15 48 (.force 7 52 (.force 3 11 (.force 20 23 (.force 60 41 (.force 30 45 (.force 14 62 (.force 38 50 (.force 54 6 (.force 51 57 (.fork 39 27 36))))))))))),
    (0x4040, .force 15 48 (.force 7 52 (.force 3 11 (.force 20 23 (.force 16 31 (.force 60 41 (.force 24 28 (.force 30 45 (.force 27 25 (.force 56 40 (.force 51 39 (.force 35 19 (.force 57 54 (.force 58 59 (.force 42 10 (.force 32 47 (.fork 34 33 38))))))))))))))))),
    (0x1810000, .force 52 7 (.force 48 15 (.force 56 60 (.force 11 41 (.force 10 9 (.force 42 58 (.force 38 34 (.force 14 50 (.fork 2 6 62))))))))),
    (0x100000, .force 5 53 (.force 52 7 (.force 48 15 (.force 56 60 (.force 40 24 (.force 11 41 (.force 10 9 (.force 42 58 (.force 38 34 (.force 14 50 (.fork 2 6 62))))))))))),
    (0x6080b88040000000, .force 31 16 (.force 23 20 (.force 27 19 (.force 24 25 (.force 52 7 (.force 48 15 (.fork 56 40 60)))))))]
    [3, 7, 11, 13, 15, 48, 52, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810800d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810400d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810200d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810001d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100000000810100d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100800000810000d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100400000810000d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100200000810000d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100100000810000d,
     True.intro⟩

public theorem win_2004620100_8000000021001011 : Winning 27 0x2004620100 0x8000000021001011 :=
  nodePacked 46 1 false
    [(0x7ffebfcf0a90eeee, .force 18 30 (.fork 16 19 31)),
    (0x1010090000, .force 48 15 (.force 52 7 (.force 60 56 (.force 3 41 (.fork 18 30 33))))),
    (0x40000, .force 52 7 (.force 48 15 (.force 56 60 (.force 11 41 (.force 10 9 (.force 42 58 (.force 38 34 (.force 14 50 (.fork 2 6 62))))))))),
    (0x40000000, .force 52 7 (.force 48 15 (.force 60 56 (.force 3 41 (.force 18 33 (.fork 16 19 31)))))),
    (0x80000000, .force 5 53 (.force 30 18 (.force 62 14 (.force 42 2 (.force 47 32 (.force 45 44 (.fork 15 48 60)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00002_100800000012000d,
     True.intro⟩

public theorem win_2004620100_8000000028001011 : Winning 27 0x2004620100 0x8000000028001011 :=
  nodePacked 46 1 false
    [(0x7fffbfdf0390eeee, .force 18 30 (.fork 16 19 31)),
    (0x10000, .force 52 7 (.force 48 15 (.force 60 56 (.force 3 41 (.fork 18 30 33))))),
    (0x40000, .force 5 53 (.force 20 23 (.force 52 7 (.force 48 15 (.force 56 60 (.force 24 40 (.fork 16 28 31))))))),
    (0x90080000, .force 15 48 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x40000000, .force 5 53 (.force 52 7 (.force 48 15 (.force 60 56 (.force 3 41 (.force 18 33 (.fork 16 19 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8000000220001011 : Winning 27 0x2004620100 0x8000000220001011 :=
  nodePacked 46 1 false
    [(0x7fffbfdd0b90eeee, .force 18 30 (.fork 16 19 31)),
    (0x90090000, .force 7 52 (.force 30 18 (.force 62 14 (.force 42 2 (.force 10 58 (.force 11 9 (.fork 15 3 48))))))),
    (0x40040000, .force 31 16 (.force 23 20 (.force 27 19 (.force 24 25 (.force 52 7 (.force 48 15 (.fork 56 40 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8002000020001011 : Winning 27 0x2004620100 0x8002000020001011 :=
  nodePacked 46 1 false
    [(0x7ffdbfdf0b90eeee, .force 18 30 (.fork 16 19 31)),
    (0x50000, .force 5 53 (.force 52 7 (.force 48 15 (.force 56 60 (.force 11 41 (.force 10 9 (.force 42 58 (.force 25 59 (.fork 24 27 40))))))))),
    (0xd0080000, .force 15 48 (.force 7 52 (.force 11 3 (.force 56 41 (.force 24 40 (.force 25 27 (.force 42 59 (.fork 10 9 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620100_8400000020001011 : Winning 27 0x2004620100 0x8400000020001011 :=
  nodePacked 46 1 false
    [(0x7bdebfdf0b90eeee, .force 18 30 (.fork 16 19 31)),
    (0x20000010090000, .force 48 15 (.force 52 7 (.force 60 56 (.force 3 41 (.fork 18 30 33))))),
    (0x40000, .force 5 53 (.force 48 15 (.force 20 23 (.force 52 7 (.force 56 60 (.force 24 40 (.fork 16 28 31))))))),
    (0x40000000, .force 20 23 (.force 16 31 (.force 28 24 (.fork 19 18 25)))),
    (0x80000000, .force 15 48 (.force 53 5 (.force 7 52 (.force 3 11 (.force 20 23 (.force 30 18 (.fork 60 41 45))))))),
    (0x1000000000000, .force 53 5 (.force 18 30 (.fork 16 19 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620200_4002011048 : Winning 27 0x2004620200 0x4002011048 :=
  nodePacked 51 0 false
    [(0xddd5dd9df99c0d95, .force 5 53 (.force 1 13 (.force 33 49 (.fork 41 45 61)))),
    (0x222222020000e022, .force 0 34 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 63 42 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620200_8000002011048 : Winning 27 0x2004620200 0x8000002011048 :=
  nodePacked 38 0 false
    [(0x90009000900191, .force 5 53 (.force 1 13 (.force 41 61 (.fork 33 45 49)))),
    (0xff67ff07f904ec26, .force 7 52 (.force 55 4 (.fork 23 20 39)))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406600040_8004000021091,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406600040_8004000021181,
     True.intro⟩

public theorem win_2004620200_20000002011048 : Winning 27 0x2004620200 0x20000002011048 :=
  nodePacked 51 0 false
    [(0x8000000400000001, .force 23 20 (.force 48 15 (.force 7 52 (.force 55 39 (.force 50 49 (.fork 38 4 14)))))),
    (0x7bd6fbc9f8986906, .force 0 34 (.force 15 48 (.force 10 5 (.fork 42 58 63)))),
    (0x4000410010004b0, .force 0 34 (.force 20 23 (.force 30 18 (.force 60 40 (.fork 15 45 48))))),
    (0x1000200048000, .force 23 20 (.force 0 34 (.force 7 52 (.force 55 39 (.fork 63 42 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620200_222020002000008 : Winning 27 0x2004620200 0x222020002000008 :=
  nodePacked 61 0 false
    [(0xddddfddf3990fdf7, .force 16 31 (.fork 18 19 30)),
    (0xc0090000, .force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 5 6 (.force 13 1 (.force 15 48 (.force 12 14 (.fork 0 8 10))))))))),
    (0x40000, .force 20 23 (.force 16 31 (.force 24 28 (.force 52 7 (.force 36 4 (.fork 48 12 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620200_2220020002000008 : Winning 27 0x2004620200 0x2220020002000008 :=
  nodePacked 49 0 false
    [(0xddddfddf3990fdf7, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 48 15 (.force 51 50 (.force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.fork 0 34 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_2000711 : Winning 27 0x2004621000 0x2000711 :=
  nodePacked 11 1 false
    [(0xf5eef9def99c6066, .force 15 48 (.fork 7 3 52)),
    (0x211000100010088, .force 41 56 (.force 1 61 (.fork 33 45 49))),
    (0x8000, .force 5 53 (.force 16 31 (.fork 18 19 30)))]
    [41, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621800_20002000711,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621800_40002000711,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621800_800000002000711,
     True.intro⟩

public theorem win_2004621000_2000d11 : Winning 27 0x2004621000 0x2000d11 :=
  nodePacked 9 1 false
    [(0xf7fefbdf399060ee, .force 15 48 (.force 16 31 (.fork 18 19 30))),
    (0x10000c00d8000, .force 5 53 (.force 1 13 (.force 33 49 (.fork 41 45 61))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621200_40002000d11,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621200_800000002000d11,
     True.intro⟩

public theorem win_2004621000_20000711 : Winning 27 0x2004621000 0x20000711 :=
  nodePacked 11 1 false
    [(0xffeeffdedb9c6066, .force 15 48 (.fork 7 3 52)),
    (0x11000100018088, .force 5 53 (.force 41 56 (.force 1 61 (.fork 33 45 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_20000b11 : Winning 27 0x2004621000 0x20000b11 :=
  nodePacked 10 1 false
    [(0xffffffdf0b90e0ee, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 48 15 (.force 58 42 (.fork 53 5 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_20000d11 : Winning 27 0x2004621000 0x20000d11 :=
  nodePacked 9 1 false
    [(0xfffeffdf0b9060ee, .force 15 48 (.force 16 31 (.fork 18 19 30))),
    (0x10000d00d8000, .force 5 53 (.force 1 13 (.force 33 49 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_10021000111 : Winning 27 0x2004621000 0x10021000111 :=
  nodePacked 56 1 false
    [(0xeeeefedfda8d6e0e, .force 52 7 (.fork 48 15 60)),
    (0x10110000000080e0, .force 20 23 (.force 18 30 (.fork 16 19 31)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6002304008_800467,
     True.intro⟩

public theorem win_2004621000_40002000511 : Winning 27 0x2004621000 0x40002000511 :=
  nodePacked 59 1 false
    [(0xf7dffbdf3990e0ce, .force 5 53 (.force 16 31 (.fork 18 19 30))),
    (0x20000000000020, .force 15 48 (.force 16 31 (.fork 18 19 30))),
    (0xc00d0000, .force 48 15 (.force 5 53 (.force 7 52 (.force 36 24 (.force 39 38 (.fork 23 20 55))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004020008109_8000d40400001000,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004020008109_8000e40400001000,
     True.intro⟩

public theorem win_2004621000_40202000111 : Winning 27 0x2004621000 0x40202000111 :=
  nodePacked 59 1 false
    [(0xf7fffbdd3990eeee, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 7 52 (.force 48 15 (.force 36 24 (.force 39 38 (.fork 23 20 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_240002000111 : Winning 27 0x2004621000 0x240002000111 :=
  nodePacked 59 1 false
    [(0xf7ffdbdf3990eeee, .force 16 31 (.fork 18 19 30)),
    (0x800d0000, .force 48 15 (.force 7 52 (.force 36 24 (.force 39 38 (.fork 23 20 55))))),
    (0x40000000, .force 23 20 (.force 31 16 (.force 27 19 (.force 43 11 (.force 63 3 (.fork 15 47 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_840002000111 : Winning 27 0x2004621000 0x840002000111 :=
  nodePacked 59 1 false
    [(0xf7ff7bdf3990eeee, .force 18 30 (.fork 16 19 31)),
    (0x400d0000, .force 7 52 (.force 48 15 (.force 36 24 (.force 39 38 (.fork 23 20 55))))),
    (0x80000000, .force 30 18 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_2040002000111 : Winning 27 0x2004621000 0x2040002000111 :=
  nodePacked 59 1 false
    [(0xf7fdfbdf3990eeee, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 52 7 (.force 48 15 (.force 36 24 (.force 38 39 (.force 6 54 (.force 3 9 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_100000021000111 : Winning 27 0x2004621000 0x100000021000111 :=
  nodePacked 40 1 false
    [(0xfefffedf0a90eeee, .force 16 31 (.fork 18 19 30)),
    (0x10000, .force 18 30 (.force 48 15 (.force 33 3 (.force 1 49 (.fork 41 45 61))))),
    (0xd00c0000, .force 15 48 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_210000002040201 : Winning 27 0x2004621000 0x210000002040201 :=
  nodePacked 41 1 false
    [(0x2002200200000002, .force 20 23 (.force 48 15 (.force 24 36 (.fork 16 28 31)))),
    (0xddedddddf999edfc, .force 33 45 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621000_210020002040001 : Winning 27 0x2004621000 0x210020002040001 :=
  nodePacked 9 1 false
    [(0xfdeefdcf00006dfe, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x8000, .force 16 31 (.force 20 23 (.force 24 28 (.force 36 48 (.force 38 39 (.fork 6 3 54)))))),
    (0x10010f9990000, .force 5 53 (.force 13 1 (.force 14 15 (.force 38 50 (.fork 6 3 54)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
