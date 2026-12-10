module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002600040_24080000280 : Winning 28 0x2002600040 0x24080000280 :=
  nodePacked 44 0 false
    [(0xffd0d9d45104d3d, .force 28 19 (.force 29 17 (.force 13 49 (.force 12 60 (.force 46 63 (.fork 45 47 61)))))),
    (0xe00220070002, .force 13 49 (.force 28 19 (.force 12 60 (.force 15 14 (.force 23 20 (.force 5 53 (.force 0 10 (.force 42 63 (.fork 8 4 59))))))))),
    (0x1000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 23 20 (.force 42 32 (.force 63 0 (.force 19 28 (.force 3 43 (.force 51 35 (.fork 59 8 55))))))))))),
    (0x600200000000a000, .force 29 17 (.force 28 19 (.force 12 60 (.force 63 46 (.force 5 53 (.force 42 0 (.force 8 59 (.force 32 47 (.force 40 36 (.force 24 56 (.fork 20 16 23))))))))))),
    (0x1000000018880000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 53 5 (.force 42 32 (.force 63 0 (.force 2 62 (.force 14 10 (.force 15 12 (.fork 48 26 58))))))))))),
    (0x8000000000000000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 28 19 (.force 60 12 (.force 30 15 (.force 42 32 (.force 2 62 (.force 10 14 (.fork 26 18 58)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_24880000200 : Winning 28 0x2002600040 0x24880000200 :=
  nodePacked 44 0 false
    [(0xffcfed977d9ffd0f, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 29 17 (.force 13 49 (.force 28 19 (.force 12 60 (.force 46 63 (.fork 45 47 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_44000008021 : Winning 28 0x2002600040 0x44000008021 :=
  nodePacked 10 1 false
    [(0xfff7bb9b00047b9e, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x100000, .force 13 49 (.force 14 2 (.force 28 19 (.force 29 17 (.force 30 31 (.force 18 26 (.force 45 61 (.force 33 41 (.force 3 48 (.force 12 9 (.fork 46 62 63))))))))))),
    (0x8000001000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))),
    (0xc000000, .force 14 2 (.force 13 49 (.force 7 52 (.force 28 19 (.force 29 17 (.force 30 31 (.force 23 20 (.force 45 61 (.force 46 62 (.force 63 12 (.force 3 43 (.fork 41 33 60)))))))))))),
    (0x40000000, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [16, 17, 19, 23, 28, 29, 31, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44000018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44000028021,
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620440_44020088021),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44000808021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44010008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44020008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44080008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_44400008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600440_444000008021,
     True.intro⟩

public theorem win_2002600040_44000008420 : Winning 28 0x2002600040 0x44000008420 :=
  nodePacked 0 1 false
    [(0xfbffbb9b00047b9e, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xd9990000, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20020000, .force 20 23 (.force 28 19 (.force 60 40 (.force 12 44 (.fork 3 9 41)))))]
    [26, 34, 46, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44004008420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44400008420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_444000008420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_400044000008420,
     True.intro⟩

public theorem win_2002600040_44000018020 : Winning 28 0x2002600040 0x44000018020 :=
  nodePacked 0 1 false
    [(0x2002200220006006, .force 20 23 (.force 28 19 (.force 60 40 (.force 12 44 (.fork 3 9 41))))),
    (0x8, .force 13 49 (.force 20 23 (.force 28 19 (.force 60 40 (.force 12 44 (.force 4 8 (.fork 52 7 36))))))),
    (0xcffd9999dd9c0f90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 7 52 (.force 13 49 (.force 20 23 (.force 29 17 (.force 45 61 (.force 60 40 (.fork 41 3 33))))))),
    (0x20000, .force 13 49 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41))))))),
    (0x1000020000000000, .force 7 52 (.force 17 29 (.force 19 28 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 51 34 35)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44400018020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_444000018020,
     True.intro⟩

public theorem win_2002600040_44000088020 : Winning 28 0x2002600040 0x44000088020 :=
  nodePacked 0 1 false
    [(0x2002200220026006, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))),
    (0xcffd9999dd950f90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 13 49 (.force 20 23 (.force 29 17 (.force 61 45 (.force 60 40 (.fork 41 1 3)))))),
    (0x1000020000000000, .force 20 23 (.force 17 29 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 49 13 33))))))))]
    [3, 34, 46] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002648021_28040004020488)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44400088020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_444000088020,
     True.intro⟩

public theorem win_2002600040_44000808020 : Winning 28 0x2002600040 0x44000808020 :=
  nodePacked 0 1 false
    [(0x2020200002002, .force 28 19 (.force 29 17 (.force 31 30 (.force 16 26 (.force 20 24 (.force 32 48 (.force 52 7 (.force 36 4 (.fork 40 44 60))))))))),
    (0x300020000000500c, .force 17 29 (.force 19 28 (.force 16 18 (.force 34 51 (.force 32 48 (.force 33 35 (.fork 49 1 13))))))),
    (0xcffd9999dd1d0f90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [17, 29, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44000828020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44020808020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44400808020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_444000808020,
     True.intro⟩

public theorem win_2002600040_44010008020 : Winning 28 0x2002600040 0x44010008020 :=
  nodePacked 0 1 false
    [(0x20022002e0026006, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))),
    (0xcffd99990d9d0f90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 13 49 (.force 20 23 (.force 29 17 (.force 61 45 (.force 60 40 (.fork 41 1 3)))))),
    (0x1000020000000000, .force 17 29 (.force 20 23 (.force 49 13 (.force 1 33 (.force 3 2 (.force 12 9 (.force 4 8 (.fork 52 7 36))))))))]
    [3, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44010008028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44410008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_444010008020,
     True.intro⟩

public theorem win_2002600040_44080008020 : Winning 28 0x2002600040 0x44080008020 :=
  nodePacked 0 1 false
    [(0x1006, .force 7 52 (.force 13 49 (.force 17 29 (.force 20 23 (.force 60 40 (.force 41 3 (.force 57 9 (.fork 51 34 54)))))))),
    (0x4ffd19990d9d0f90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x2002200270026000, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 60 40 41))))))),
    (0x1000020000000000, .force 17 29 (.force 7 52 (.force 34 51 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.fork 19 16 28))))))))]
    [3, 34, 46, 47, 63] (by decide +kernel)
    ⟨moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_10044080008028),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_44480008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_444080008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_844080008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_8000044080008020,
     True.intro⟩

public theorem win_2002600040_44400008020 : Winning 28 0x2002600040 0x44400008020 :=
  nodePacked 46 0 false
    [(0xfffbbb9b01007b9a, .force 17 29 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))),
    (0x40000dc9d0004, .force 29 17 (.force 63 12 (.force 13 49 (.force 61 45 (.force 60 62 (.fork 41 1 3)))))),
    (0x20000, .force 13 49 (.force 28 19 (.force 20 23 (.force 16 24 (.force 31 26 (.force 29 30 (.force 45 61 (.force 44 47 (.fork 12 60 63))))))))),
    (0x20000000, .force 13 49 (.force 28 19 (.force 52 7 (.force 20 23 (.force 36 4 (.force 24 16 (.force 12 48 (.force 60 44 (.fork 3 9 41)))))))))]
    [0, 10] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600400_8400040004800008,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600400_4000c0004800008,
     True.intro⟩

public theorem win_2002600040_124080000200 : Winning 28 0x2002600040 0x124080000200 :=
  nodePacked 35 0 false
    [(0xffcfed977d9ffd0f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 19 28 (.force 3 51 (.force 23 20 (.force 43 63 (.force 47 39 (.force 42 32 (.force 2 62 (.force 10 14 (.force 59 8 (.force 27 11 (.fork 26 24 58)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_404000000888 : Winning 28 0x2002600040 0x404000000888 :=
  nodePacked 15 0 false
    [(0x2222000000007427, .force 23 20 (.force 19 28 (.force 27 31 (.fork 26 24 48)))),
    (0xddddbb9bfd9f0310, .force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12))))]
    [34, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_404400000888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_444000000888,
     True.intro⟩

public theorem win_2002600040_404000008088 : Winning 28 0x2002600040 0x404000008088 :=
  nodePacked 11 0 false
    [(0xdddd999bdd9d5515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000002222, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x20000, .force 5 53 (.force 13 49 (.force 1 9 (.force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.fork 61 41 45))))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 20 23 (.force 28 19 (.force 24 16 (.force 27 26 (.fork 59 42 43)))))))))]
    [34, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_404400008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_444000008088,
     True.intro⟩

public theorem win_2002600040_404400000088 : Winning 28 0x2002600040 0x404400000088 :=
  nodePacked 42 0 false
    [(0x8000000000800001, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0xbdeb39b9d1f2312, .force 2 62 (.force 0 63 (.force 5 53 (.fork 10 14 15)))),
    (0x7421080060005424, .force 19 28 (.force 23 20 (.force 31 27 (.force 47 32 (.fork 63 0 15)))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004600020_202200000111,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004600020_202200001011,
     True.intro⟩

public theorem win_2002600040_444000008020 : Winning 28 0x2002600040 0x444000008020 :=
  nodePacked 34 0 false
    [(0xffffbb9b00047b9e, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xd5990000, .force 17 29 (.force 0 51 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))),
    (0x8000000, .force 20 23 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x20000000, .force 49 13 (.force 20 23 (.force 52 7 (.force 36 4 (.force 28 19 (.force 24 16 (.force 12 48 (.force 60 44 (.fork 3 9 41)))))))))]
    [0, 10, 17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640400_408040004020001,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640400_408040404020000,
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002740400_408040004820020),
     True.intro⟩

public theorem win_2002600040_804000010028 : Winning 28 0x2002600040 0x804000010028 :=
  nodePacked 15 0 false
    [(0x77077f0f64067f07, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 19 28 31))))),
    (0x8f0008098980090, .force 13 49 (.force 14 12 (.force 2 10 (.force 17 29 (.force 26 48 (.force 62 42 (.fork 30 18 46))))))),
    (0x8008001001000000, .force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 62 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_804000080028 : Winning 28 0x2002600040 0x804000080028 :=
  nodePacked 51 0 false
    [(0x40c20020001, .force 7 52 (.force 49 13 (.force 23 20 (.force 39 55 (.force 15 27 (.fork 48 26 50)))))),
    (0x77677303dd05ff06, .force 7 52 (.force 17 29 (.force 23 20 (.force 55 39 (.force 63 59 (.fork 0 34 42)))))),
    (0x8890089000900090, .force 17 29 (.force 0 34 (.force 49 13 (.force 48 50 (.force 16 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_804000800028 : Winning 28 0x2002600040 0x804000800028 :=
  nodePacked 63 0 false
    [(0x40040008005, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 28 19 (.fork 12 44 46)))))),
    (0x2000000002002, .force 29 17 (.force 28 19 (.force 42 0 (.force 2 62 (.force 10 14 (.force 26 58 (.fork 31 16 30))))))),
    (0xffd0b9d9d1d5f90, .force 29 17 (.force 13 49 (.force 61 45 (.force 62 60 (.fork 42 0 2))))),
    (0x7000700220020000, .force 42 0 (.force 59 8 (.force 51 55 (.force 49 13 (.force 48 50 (.force 58 53 (.fork 26 10 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_804010000028 : Winning 28 0x2002600040 0x804010000028 :=
  nodePacked 15 0 false
    [(0x77067f07e0067f07, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 26 24 48))))),
    (0x88d9009809990090, .force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 62 42 (.fork 30 46 60))))))),
    (0x20000004000000, .force 7 52 (.force 13 49 (.force 14 12 (.force 2 10 (.force 23 20 (.force 42 62 (.force 55 39 (.force 59 8 (.fork 63 0 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_804080000028 : Winning 28 0x2002600040 0x804080000028 :=
  nodePacked 15 0 false
    [(0x77067f0770077f07, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 26 24 48))))),
    (0x9900900d900090, .force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 62 42 46))))))),
    (0x8860000800080000, .force 7 52 (.force 23 20 (.force 26 48 (.force 27 24 (.fork 39 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1004000000888 : Winning 28 0x2002600040 0x1004000000888 :=
  nodePacked 15 0 false
    [(0x2e000000007427, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0xffd0ff8dfc9b0310, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53)))),
    (0x1001000000, .force 5 53 (.force 10 0 (.force 13 49 (.fork 14 2 12))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_1004000040888,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_1004200000888,
     True.intro⟩

public theorem win_2002600040_1004000008088 : Winning 28 0x2002600040 0x1004000008088 :=
  nodePacked 11 0 false
    [(0xfff6ff1d40007737, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x800809d990000, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x20000, .force 5 53 (.force 13 49 (.force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 8 42 (.fork 9 1 10)))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 19 28 (.force 23 20 (.force 59 42 (.fork 27 31 43))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_1004000048088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600840_1004200008088,
     True.intro⟩

public theorem win_2002600040_1004000010028 : Winning 28 0x2002600040 0x1004000010028 :=
  nodePacked 0 1 false
    [(0x7346b38ddc0a6606, .force 42 63 (.force 8 59 (.force 4 12 (.force 52 7 (.fork 20 23 36))))),
    (0xca8001001009910, .force 7 52 (.force 20 23 (.force 29 17 (.force 60 40 (.force 63 42 (.force 61 62 (.fork 13 45 49))))))),
    (0x10000000100080, .force 13 49 (.force 17 29 (.force 42 63 (.force 2 62 (.force 8 59 (.force 12 4 (.fork 14 10 15))))))),
    (0x800000, .force 7 52 (.force 13 49 (.force 29 17 (.force 45 61 (.force 63 42 (.force 46 12 (.force 47 44 (.force 31 15 (.fork 28 19 30))))))))),
    (0x440020000000, .force 13 49 (.force 20 23 (.force 28 19 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 60 40 44))))))),
    (0x8000080000000000, .force 7 52 (.force 17 29 (.force 23 20 (.force 39 55 (.force 51 34 (.force 27 15 (.fork 19 28 31)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_1004000050028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600041_1004200010028,
     True.intro⟩

public theorem win_2002600040_1004000040018 : Winning 28 0x2002600040 0x1004000040018 :=
  nodePacked 33 0 false
    [(0xdddcdd9dfd9bdd85, .force 49 13 (.force 53 5 (.force 61 57 (.fork 41 1 45)))),
    (0x2222220000002222, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1004000040028 : Winning 28 0x2002600040 0x1004000040028 :=
  nodePacked 33 0 false
    [(0xfffcff9ddd99df95, .force 17 29 (.fork 49 1 13)),
    (0x2000000002002, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x20000, .force 20 23 (.force 13 49 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.fork 45 41 61))))))),
    (0x20000000, .force 49 13 (.force 1 17 (.fork 41 45 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1004000040088 : Winning 28 0x2002600040 0x1004000040088 :=
  nodePacked 33 0 false
    [(0xdddcdd9dfd9b5515, .force 49 13 (.force 53 5 (.force 61 57 (.fork 41 1 45)))),
    (0x2222220000002222, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640200_804081048,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640200_8000004081048,
     True.intro⟩

public theorem win_2002600040_1004000800028 : Winning 28 0x2002600040 0x1004000800028 :=
  nodePacked 63 0 false
    [(0x40040008005, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 28 19 (.fork 12 44 46)))))),
    (0x20020002, .force 7 52 (.force 13 49 (.force 42 0 (.force 2 62 (.force 14 10 (.force 15 12 (.fork 47 31 32))))))),
    (0xee0db9d9d195f90, .force 29 17 (.force 13 49 (.force 61 45 (.force 62 60 (.fork 42 0 2))))),
    (0x7116200000002000, .force 42 0 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 47 15 32))))),
    (0x8000000000000, .force 42 0 (.force 17 29 (.force 19 28 (.force 2 62 (.force 10 14 (.force 26 58 (.fork 18 16 30)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600001_1208000004820000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600001_1048000004820000,
     True.intro⟩

public theorem win_2002600040_1004010000028 : Winning 28 0x2002600040 0x1004010000028 :=
  nodePacked 63 0 false
    [(0x1, .force 29 17 (.force 13 49 (.force 61 45 (.force 62 60 (.force 12 46 (.force 15 14 (.force 47 31 (.fork 42 2 32)))))))),
    (0x8000100008002, .force 29 17 (.force 46 12 (.force 20 23 (.force 0 42 (.force 60 40 (.force 61 62 (.fork 13 45 49))))))),
    (0x1990019001910594, .force 29 17 (.force 13 49 (.force 61 45 (.force 12 46 (.force 15 14 (.force 47 31 (.fork 42 0 32))))))),
    (0x6666fa0cec0a7a00, .force 23 20 (.force 7 52 (.force 55 39 (.force 42 0 (.fork 59 8 51))))),
    (0x40000000000, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 52 7 (.force 20 23 (.force 4 36 (.force 0 40 (.fork 12 8 46)))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600001_1208000004802000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600001_1048000004802000,
     True.intro⟩

public theorem win_2002600040_1004020000028 : Winning 28 0x2002600040 0x1004020000028 :=
  nodePacked 15 0 false
    [(0xee06ff0d04027f07, .force 7 52 (.force 19 28 (.force 23 20 (.force 39 55 (.fork 27 31 51))))),
    (0x11f0008018980090, .force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31)))))),
    (0x41010000, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 19 28 31))))),
    (0x80000000, .force 7 52 (.force 13 49 (.force 14 12 (.force 2 10 (.force 23 20 (.force 42 62 (.force 55 39 (.force 59 8 (.fork 63 0 51))))))))),
    (0x1000000000, .force 13 49 (.force 12 14 (.force 20 23 (.force 28 19 (.force 16 24 (.force 60 44 (.force 30 45 (.fork 26 18 31)))))))),
    (0x8000000000000, .force 7 52 (.force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.force 42 32 (.force 2 62 (.force 10 14 (.fork 26 16 58)))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_1004020040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608040_1004220000028,
     True.intro⟩

public theorem win_2002600040_1004080000028 : Winning 28 0x2002600040 0x1004080000028 :=
  nodePacked 63 0 false
    [(0x990049000108191, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 28 19 (.fork 12 44 46)))))),
    (0x6660fb0575037e06, .force 23 20 (.force 7 52 (.force 55 39 (.force 59 51 (.fork 42 0 8))))),
    (0x6000808080000, .force 23 20 (.force 7 52 (.force 55 39 (.force 42 0 (.fork 59 8 51))))),
    (0x1008000000800000, .force 42 0 (.force 49 13 (.force 17 29 (.force 2 62 (.force 10 14 (.force 8 59 (.force 9 11 (.force 41 57 (.fork 1 33 61)))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600001_1208000004800002,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600001_1048000004800002,
     True.intro⟩

public theorem win_2002600040_1004200000018 : Winning 28 0x2002600040 0x1004200000018 :=
  nodePacked 18 0 false
    [(0xffeeff8d2002ffa7, .force 19 28 (.force 23 20 (.force 31 27 (.fork 26 16 30)))),
    (0x100010dd990000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1004200000028 : Winning 28 0x2002600040 0x1004200000028 :=
  nodePacked 18 0 false
    [(0xfffeff9dcd90ff97, .force 17 29 (.fork 19 16 28)),
    (0x10000, .force 28 19 (.force 29 17 (.fork 30 26 31))),
    (0x20020000, .force 26 30 (.force 24 27 (.force 16 31 (.fork 28 19 20)))),
    (0x80000, .force 26 30 (.force 7 52 (.force 13 49 (.force 17 29 (.force 23 20 (.force 27 24 (.force 39 55 (.force 51 15 (.force 0 34 (.force 42 63 (.force 2 62 (.fork 10 14 58)))))))))))),
    (0x10000000, .force 17 29 (.force 16 19 (.fork 26 30 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1004200000088 : Winning 28 0x2002600040 0x1004200000088 :=
  nodePacked 18 0 false
    [(0xfffeff9d20027737, .force 19 28 (.force 23 20 (.force 31 27 (.fork 26 16 30)))),
    (0xdd990000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640040_804081208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640040_1004200008088,
     True.intro⟩

public theorem win_2002600040_2004004000088 : Winning 28 0x2002600040 0x2004004000088 :=
  nodePacked 14 0 false
    [(0xbbf5bb9501103331, .force 2 10 (.force 28 19 (.force 29 17 (.force 30 31 (.fork 62 42 46))))),
    (0x8000000000002, .force 2 10 (.force 17 29 (.force 19 28 (.force 16 18 (.force 42 62 (.force 0 63 (.fork 32 47 48))))))),
    (0x400040000000404, .force 28 19 (.force 29 17 (.force 30 31 (.force 46 62 (.force 12 63 (.force 15 13 (.fork 60 44 45))))))),
    (0x8588d0000, .force 2 10 (.force 29 17 (.force 42 62 (.force 63 0 (.force 12 46 (.force 15 13 (.fork 47 31 32))))))),
    (0x4002a0020000, .force 5 53 (.force 2 10 (.force 28 19 (.force 42 62 (.force 0 63 (.force 8 59 (.force 12 4 (.force 60 44 (.fork 20 23 40)))))))))]
    [11, 15, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_10020004007000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_1002000400b000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_810020004003000,
     True.intro⟩

public theorem win_2002600040_4004004000088 : Winning 28 0x2002600040 0x4004004000088 :=
  nodePacked 14 0 false
    [(0xddd9dd9dd99d1515, .force 17 29 (.force 49 13 (.force 53 5 (.force 61 57 (.fork 1 33 41))))),
    (0x2222220220022222, .force 2 10 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.force 47 32 (.fork 63 0 15)))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_100020004007000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_10002000400b000,
     True.intro⟩

public theorem win_2002600040_4004004008008 : Winning 28 0x2002600040 0x4004004008008 :=
  nodePacked 14 0 false
    [(0xffcbff9ff99f3f07, .force 7 52 (.fork 5 4 53)),
    (0x30000000000030, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.fork 2 10 42)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_10002000400b000,
     True.intro⟩

public theorem win_2002600040_8004000001011 : Winning 28 0x2002600040 0x8004000001011 :=
  nodePacked 8 1 false
    [(0x2227220c00002222, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xddd0cd93dd9dcc8c, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x100020000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 10 11 (.force 2 14 (.fork 42 59 62))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600140_8004000021011,
     True.intro⟩

public theorem win_2002600040_8004000001101 : Winning 28 0x2002600040 0x8004000001101 :=
  nodePacked 4 1 false
    [(0xffd7ff9bfd9dee0e, .fork 5 7 53),
    (0x200004000000a0, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600050_8004000021101,
     True.intro⟩

public theorem win_2002600040_800400000b000 : Winning 28 0x2002600040 0x800400000b000 :=
  nodePacked 14 0 false
    [(0xffc7ff1ff59f0f0f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_1000020040008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_1000220000008088,
     True.intro⟩

public theorem win_2002600040_8004000021001 : Winning 28 0x2002600040 0x8004000021001 :=
  nodePacked 34 1 false
    [(0xffc7ff9bfd9dee0e, .force 5 53 (.fork 7 4 52)),
    (0x10000000000080, .force 5 53 (.force 20 23 (.force 13 49 (.force 1 9 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.fork 61 41 45))))))))),
    (0x20000000000000, .force 7 52 (.force 20 23 (.force 13 49 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.force 61 45 (.force 1 41 (.fork 5 4 9))))))))))]
    [4, 5, 8] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640400_1000004018021,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640400_1000004028021,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640400_1000104008021,
     True.intro⟩

public theorem win_2002600040_8004000081008 : Winning 28 0x2002600040 0x8004000081008 :=
  nodePacked 35 0 false
    [(0xffc7ff97fd97ef07, .force 5 53 (.fork 7 4 52)),
    (0x10000000000090, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x20, .force 17 29 (.force 49 13 (.force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.fork 33 1 34)))))))),
    (0x20000000000000, .force 7 52 (.force 23 20 (.force 29 17 (.force 13 49 (.force 61 45 (.force 1 41 (.fork 5 4 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_8004008008010 : Winning 28 0x2002600040 0x8004008008010 :=
  nodePacked 39 0 false
    [(0xff67ff0ff50f7f2f, .force 23 20 (.fork 7 52 55)),
    (0x90001000900080, .force 29 17 (.force 13 49 (.force 5 53 (.force 1 9 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_8004008009000 : Winning 28 0x2002600040 0x8004008009000 :=
  nodePacked 39 0 false
    [(0xff67ff1ff50f0f3f, .force 23 20 (.fork 7 52 55)),
    (0x90000000904080, .force 13 49 (.force 29 17 (.force 5 53 (.force 1 9 (.fork 61 41 45)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a640000_1000204008088,
     True.intro⟩

public theorem win_2002600040_800c000008010 : Winning 28 0x2002600040 0x800c000008010 :=
  nodePacked 27 0 false
    [(0xfff7ff1f65077faf, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_800c000009000 : Winning 28 0x2002600040 0x800c000009000 :=
  nodePacked 27 0 false
    [(0xfff7ff1f65070fbf, .force 23 20 (.fork 19 28 31)),
    (0x90984000, .force 13 49 (.force 7 52 (.fork 5 4 53)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600040_800c00000b000,
     True.intro⟩

public theorem win_2002600040_1000400000000b : Winning 28 0x2002600040 0x1000400000000b :=
  nodePacked 2 4 false
    [(0x1000011009900010, .force 42 62 (.force 10 14 (.force 19 28 (.force 17 29 (.force 26 58 (.fork 18 16 30)))))),
    (0xefeffe8f4000ffa0, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0xb00f0000, .force 10 14 (.force 42 62 (.force 8 59 (.force 9 11 (.force 49 13 (.force 53 5 (.fork 57 41 61))))))),
    (0x4000000, .force 42 62 (.force 14 10 (.force 13 49 (.force 15 12 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 47 32 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1000400000000d : Winning 28 0x2002600040 0x1000400000000d :=
  nodePacked 1 4 false
    [(0xffcdff9ffd9fdd90, .force 13 49 (.fork 5 9 53)),
    (0x22000000002220, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1000400400000a : Winning 28 0x2002600040 0x1000400400000a :=
  nodePacked 14 0 false
    [(0x22e000000000b021, .force 2 10 (.force 28 19 (.force 29 17 (.force 30 31 (.fork 62 42 46))))),
    (0xdd0dff9df99d0b90, .force 5 53 (.force 13 49 (.force 15 12 (.fork 10 0 2)))),
    (0x400, .force 5 53 (.force 28 19 (.force 29 17 (.force 30 31 (.force 46 62 (.force 12 63 (.fork 13 15 49))))))),
    (0x2000200020000, .force 5 53 (.force 4 7 (.force 2 10 (.force 20 23 (.force 42 62 (.force 8 59 (.fork 0 12 63)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a00_2020004001110,
     True.intro⟩

public theorem win_2002600040_10004004002008 : Winning 28 0x2002600040 0x10004004002008 :=
  nodePacked 14 0 false
    [(0xbfe7bb9301109bb3, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.fork 2 10 42))))),
    (0x4, .force 5 53 (.force 4 7 (.force 28 19 (.force 29 17 (.force 30 31 (.force 23 20 (.force 46 62 (.force 12 63 (.force 0 8 (.force 15 10 (.fork 60 44 45))))))))))),
    (0x400, .force 5 53 (.force 4 7 (.force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.force 42 2 (.force 0 63 (.fork 8 12 59))))))))),
    (0x4000400c780f0000, .force 10 2 (.force 5 53 (.force 0 15 (.force 42 63 (.force 8 59 (.fork 4 7 12)))))),
    (0x80800000, .force 5 53 (.force 4 7 (.force 28 19 (.force 2 10 (.force 42 62 (.force 8 59 (.fork 0 12 63))))))),
    (0x40000000000, .force 5 53 (.force 4 7 (.force 10 2 (.force 28 19 (.force 29 17 (.force 30 31 (.force 46 62 (.force 12 63 (.fork 0 8 15))))))))),
    (0x8000000000000, .force 5 53 (.force 4 7 (.force 20 23 (.force 2 10 (.force 42 62 (.force 8 59 (.fork 0 12 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_10004004004008 : Winning 28 0x2002600040 0x10004004004008 :=
  nodePacked 50 0 false
    [(0xdd09dd9fd99d9d95, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2e0020000000222, .force 17 29 (.force 19 28 (.force 18 16 (.force 49 13 (.force 51 48 (.fork 34 0 2)))))),
    (0x2002200000002000, .force 17 29 (.force 19 28 (.force 18 16 (.force 2 34 (.force 5 53 (.force 4 7 (.force 42 62 (.force 8 59 (.fork 0 12 63))))))))),
    (0x20020000, .force 19 28 (.force 49 13 (.force 48 51 (.force 20 23 (.force 53 5 (.force 61 57 (.force 63 58 (.force 60 62 (.fork 0 40 42)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_10004004020008 : Winning 28 0x2002600040 0x10004004020008 :=
  nodePacked 14 0 false
    [(0x1, .force 2 10 (.force 13 49 (.force 15 12 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63)))))))),
    (0x2000200002002, .force 5 53 (.force 4 7 (.force 2 10 (.force 20 23 (.force 42 62 (.force 8 59 (.fork 0 12 63))))))),
    (0x20000000000424, .force 13 49 (.force 12 15 (.force 20 23 (.force 28 19 (.force 60 44 (.force 0 40 (.force 8 4 (.fork 42 59 63)))))))),
    (0xffcdff9df99d0b90, .force 13 49 (.force 10 2 (.force 15 12 (.fork 5 0 53)))),
    (0x1000, .force 5 53 (.force 13 49 (.force 10 2 (.force 0 15 (.force 42 63 (.force 8 59 (.fork 9 1 11))))))),
    (0x8000, .force 5 53 (.force 13 49 (.force 2 10 (.force 42 62 (.force 0 63 (.force 8 59 (.fork 4 7 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_10004024000008 : Winning 28 0x2002600040 0x10004024000008 :=
  nodePacked 14 0 false
    [(0x1, .force 5 53 (.force 13 49 (.force 2 10 (.force 15 12 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63))))))))),
    (0x22e200000000b022, .force 28 19 (.force 20 23 (.force 16 24 (.force 2 10 (.force 42 62 (.force 32 47 (.fork 0 48 63))))))),
    (0x404, .force 13 49 (.force 12 15 (.force 20 23 (.force 28 19 (.force 60 44 (.force 0 40 (.force 8 4 (.fork 42 59 63)))))))),
    (0xdd0dff9fd99f0b90, .force 5 53 (.force 13 49 (.force 10 2 (.fork 15 0 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1000c008008000 : Winning 28 0x2002600040 0x1000c008008000 :=
  nodePacked 51 0 false
    [(0xede76517e5970db7, .force 19 28 (.force 3 35 (.force 9 12 (.fork 41 57 60)))),
    (0x2009a0800007208, .force 20 23 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x1000000010080000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_10024080000200 : Winning 28 0x2002600040 0x10024080000200 :=
  nodePacked 44 0 false
    [(0xeec0d9d45104dbd, .force 28 19 (.force 29 17 (.force 13 49 (.force 12 60 (.force 46 63 (.fork 45 47 61)))))),
    (0xc000e00220070002, .force 13 49 (.force 28 19 (.force 12 60 (.force 15 14 (.force 5 53 (.force 4 7 (.fork 0 8 10))))))),
    (0x1000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 23 20 (.force 42 32 (.force 63 0 (.force 43 3 (.force 39 35 (.force 55 7 (.fork 59 8 51))))))))))),
    (0x200200000000a000, .force 29 17 (.force 28 19 (.force 12 60 (.force 63 46 (.force 5 53 (.force 4 7 (.fork 0 8 42))))))),
    (0x18880000, .force 29 17 (.force 13 49 (.force 45 61 (.force 46 47 (.force 12 63 (.force 15 14 (.force 26 48 (.fork 30 18 60)))))))),
    (0x1101000000000000, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 46 (.force 28 19 (.force 42 32 (.force 62 2 (.force 8 59 (.force 0 63 (.force 4 12 (.fork 5 7 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_11004000040008 : Winning 28 0x2002600040 0x11004000040008 :=
  nodePacked 33 0 false
    [(0xccccdd9dfd9bdd95, .force 49 13 (.force 53 5 (.force 61 57 (.fork 41 1 45)))),
    (0x2222220000002222, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640200_100014001048,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640200_1000000014001048,
     True.intro⟩

public theorem win_2002600040_11004200000008 : Winning 28 0x2002600040 0x11004200000008 :=
  nodePacked 18 0 false
    [(0xeeeeff8d2002ffa7, .force 19 28 (.force 23 20 (.force 31 27 (.fork 26 16 30)))),
    (0x10dd990010, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640040_100014001208,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640040_1000000014001208,
     True.intro⟩

public theorem win_2002600040_12004004000008 : Winning 28 0x2002600040 0x12004004000008 :=
  nodePacked 14 0 false
    [(0xbbe5bb950110bbb1, .force 2 10 (.force 28 19 (.force 29 17 (.force 30 31 (.fork 62 42 46))))),
    (0x408000080000002, .force 5 53 (.force 4 7 (.force 20 23 (.force 2 10 (.force 42 62 (.force 8 59 (.fork 0 12 63))))))),
    (0x40000000404, .force 28 19 (.force 29 17 (.force 30 31 (.force 46 62 (.force 12 63 (.force 15 13 (.fork 60 44 45))))))),
    (0x4000400a780f0000, .force 10 2 (.force 5 53 (.force 0 15 (.force 42 63 (.force 8 59 (.fork 4 7 12)))))),
    (0x800000, .force 5 53 (.force 4 7 (.force 28 19 (.force 2 10 (.force 42 62 (.force 8 59 (.fork 0 12 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_14004004000008 : Winning 28 0x2002600040 0x14004004000008 :=
  nodePacked 14 0 false
    [(0xddc8dd9dd9999f95, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2223220220062022, .force 2 10 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.force 47 32 (.fork 63 0 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_18004008008000 : Winning 28 0x2002600040 0x18004008008000 :=
  nodePacked 39 0 false
    [(0xff07ff0ff50f7f0f, .force 23 20 (.force 5 53 (.fork 7 4 55))),
    (0xc0001000900090, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x20000000000020, .force 29 17 (.force 28 19 (.force 31 30 (.force 20 23 (.fork 16 24 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_1800c000008000 : Winning 28 0x2002600040 0x1800c000008000 :=
  nodePacked 27 0 false
    [(0xffe7ff1f65077fbf, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_2000400000000b : Winning 28 0x2002600040 0x2000400000000b :=
  nodePacked 2 4 false
    [(0xefdefe9d0100ffb0, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x1000010098190000, .force 7 52 (.force 14 10 (.force 29 17 (.force 62 42 (.force 46 30 (.force 12 63 (.fork 13 15 49))))))),
    (0x1000200060000, .force 42 62 (.force 10 14 (.force 19 28 (.force 23 20 (.force 27 31 (.fork 26 24 58)))))),
    (0x800000, .force 42 62 (.force 7 52 (.force 32 47 (.force 19 28 (.force 17 29 (.force 18 16 (.force 10 14 (.fork 26 30 58)))))))),
    (0x64000000, .force 42 62 (.force 14 10 (.force 13 49 (.force 15 12 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 47 32 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_2000400000000d : Winning 28 0x2002600040 0x2000400000000d :=
  nodePacked 1 4 false
    [(0xddddfd9ffd9f5990, .force 13 49 (.force 9 5 (.fork 41 57 61))),
    (0x220202000000a620, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_2000400000000e : Winning 28 0x2002600040 0x2000400000000e :=
  nodePacked 0 4 false
    [(0x88d00400000033b0, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x770ffb9ffd9fcc00, .force 7 52 (.force 4 5 (.force 8 12 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600040_20004004000018 : Winning 28 0x2002600040 0x20004004000018 :=
  nodePacked 14 0 false
    [(0xbfd7bb930110bba3, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.fork 2 10 42))))),
    (0x4000040000000404, .force 13 49 (.force 15 12 (.force 19 28 (.force 23 20 (.force 27 31 (.force 39 51 (.fork 7 52 55))))))),
    (0x8400c788f0000, .force 13 49 (.force 2 10 (.force 7 52 (.force 15 12 (.force 42 62 (.force 47 32 (.fork 63 0 31))))))),
    (0x80000000, .force 13 49 (.force 12 15 (.force 2 10 (.force 7 52 (.force 29 17 (.force 42 62 (.fork 63 0 46)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
