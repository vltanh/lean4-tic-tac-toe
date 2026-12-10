module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_501008_80010000800080 : Winning 29 0x501008 0x80010000800080 :=
  nodePacked 39 0 false
    [(0xef07ec37fd27ed37, .force 6 9 (.force 38 54 (.force 41 60 (.force 51 25 (.fork 35 19 44))))),
    (0x70000000000240, .force 60 41 (.force 28 44 (.force 24 16 (.force 36 48 (.force 38 37 (.fork 25 19 51)))))),
    (0x8100802080000, .force 6 9 (.force 38 54 (.force 36 37 (.force 48 24 (.force 52 4 (.fork 60 41 56)))))),
    (0x4000000000, .force 9 6 (.force 41 60 (.force 25 57 (.force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30)))))))),
    (0x1000020000000000, .force 6 9 (.force 38 54 (.force 36 37 (.force 24 48 (.force 28 16 (.fork 25 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_80018000800000 : Winning 29 0x501008 0x80018000800000 :=
  nodePacked 7 0 false
    [(0xff6ffe0fff2fed07, .force 6 9 (.force 52 37 (.fork 4 5 36))),
    (0x10007000000270, .force 15 11 (.force 13 14 (.force 60 41 (.force 44 28 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_100010000800100 : Winning 29 0x501008 0x100010000800100 :=
  nodePacked 24 0 false
    [(0xeeffecffee2eeef7, .force 28 16 (.fork 60 41 44)),
    (0x1000120010010000, .force 6 9 (.force 36 48 (.force 52 4 (.force 38 54 (.fork 37 7 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_100010001800000 : Winning 29 0x501008 0x100010001800000 :=
  nodePacked 8 0 false
    [(0x100031000000b1, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0xfeefeecefe2fec06, .force 4 0 (.force 6 9 (.force 52 36 (.fork 7 5 37)))),
    (0x100000000240, .force 0 4 (.force 2 1 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1000010000800080 : Winning 29 0x501008 0x1000010000800080 :=
  nodePacked 48 0 false
    [(0xed36ee2eec26ed37, .force 6 9 (.force 38 54 (.force 24 36 (.force 28 16 (.fork 25 19 51))))),
    (0x248004000000240, .force 18 33 (.force 24 36 (.force 28 16 (.force 25 19 (.fork 26 27 30))))),
    (0x101113090000, .force 6 9 (.force 38 54 (.force 18 33 (.force 26 30 (.force 15 37 (.fork 14 13 50))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200240000a_2000020000004044,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200240000a_2000020000000444,
     True.intro⟩

public theorem win_501008_1000010000800100 : Winning 29 0x501008 0x1000010000800100 :=
  nodePacked 24 0 false
    [(0xedb7febfec26e0b7, .force 6 9 (.force 28 16 (.force 38 54 (.fork 25 19 51)))),
    (0x248004000000e40, .force 48 36 (.force 18 33 (.force 28 16 (.force 25 19 (.fork 26 27 30))))),
    (0x12090000, .force 36 48 (.force 52 4 (.force 37 7 (.force 6 9 (.fork 38 39 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1000010000a00000 : Winning 29 0x501008 0x1000010000a00000 :=
  nodePacked 25 0 false
    [(0xefb7febffd0fedb7, .force 6 9 (.fork 38 51 54)),
    (0x48004000000240, .force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1000010004800000 : Winning 29 0x501008 0x1000010004800000 :=
  nodePacked 38 0 false
    [(0xefbffebffb2fedb7, .fork 6 9 54),
    (0x240, .force 25 51 (.force 28 19 (.force 24 16 (.force 36 48 (.force 52 4 (.fork 37 7 39)))))),
    (0x40000000000000, .force 9 6 (.force 25 51 (.force 57 41 (.force 28 19 (.force 24 16 (.force 36 48 (.force 52 4 (.fork 37 7 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1000010020800000 : Winning 29 0x501008 0x1000010020800000 :=
  nodePacked 25 0 false
    [(0xefb7febfdd2fedb7, .force 6 9 (.fork 38 51 54)),
    (0x48004000000240, .force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1000018000800000 : Winning 29 0x501008 0x1000018000800000 :=
  nodePacked 7 0 false
    [(0xefeffe0fff2fed07, .force 6 9 (.force 52 37 (.fork 4 5 36))),
    (0x270, .force 15 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))),
    (0x10007000000000, .force 6 9 (.force 5 4 (.force 15 11 (.force 10 0 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1080010000800000 : Winning 29 0x501008 0x1080010000800000 :=
  nodePacked 7 0 false
    [(0xef6ffecfff2fed07, .force 6 9 (.force 52 37 (.fork 4 5 36))),
    (0x270, .force 15 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))),
    (0x10003000000000, .force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_1100010000800000 : Winning 29 0x501008 0x1100010000800000 :=
  nodePacked 48 0 false
    [(0xecb6eeaeec26edb7, .force 24 36 (.force 28 16 (.force 6 9 (.force 38 54 (.fork 25 19 51))))),
    (0x248004000000240, .force 24 36 (.force 18 33 (.force 28 16 (.force 25 19 (.fork 26 27 30))))),
    (0x101112090000, .force 18 33 (.force 26 30 (.force 15 37 (.force 6 9 (.force 38 54 (.fork 14 13 50))))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_200240000a_2000220000002004,
     True.intro⟩

public theorem win_508001_1148 : Winning 29 0x508001 0x1148 :=
  nodePacked 9 1 false
    [(0x77de7bcc780a6896, .force 21 23 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53)))))),
    (0x8000040000a00420, .force 60 40 (.force 30 45 (.force 26 18 (.force 48 37 (.force 56 52 (.force 41 11 (.force 25 57 (.force 24 27 (.fork 16 28 32))))))))),
    (0x821803387050000, .force 5 10 (.force 1 13 (.force 21 23 (.force 40 60 (.force 41 61 (.fork 42 43 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508001_1308 : Winning 29 0x508001 0x1308 :=
  nodePacked 6 1 false
    [(0x4000040000006006, .force 21 23 (.force 38 54 (.force 4 55 (.fork 5 7 10)))),
    (0x3ffff3ffff0f0890, .force 10 5 (.force 2 14 (.force 21 23 (.fork 42 62 63)))),
    (0x8000080000a00020, .force 54 38 (.force 60 40 (.force 30 45 (.force 26 18 (.force 48 37 (.force 16 32 (.force 24 28 (.force 51 57 (.fork 27 25 39)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_508041_1708,
     True.intro⟩

public theorem win_508001_1001002004000000 : Winning 29 0x508001 0x1001002004000000 :=
  nodePacked 52 1 false
    [(0xed26ff0ffa0f6b0e, .force 21 23 (.force 4 36 (.force 38 55 (.force 6 54 (.fork 5 7 10))))),
    (0x4e0, .force 21 23 (.force 42 63 (.force 62 2 (.force 4 36 (.force 12 8 (.force 14 13 (.force 46 30 (.fork 38 34 55)))))))),
    (0x2c8000001a00000, .force 5 10 (.force 4 36 (.force 12 8 (.force 13 14 (.force 6 7 (.fork 9 1 3)))))),
    (0x8000000000, .force 21 23 (.force 5 10 (.force 4 36 (.force 38 55 (.force 7 6 (.force 3 11 (.force 2 1 (.fork 42 62 63))))))))]
    [4, 12, 36, 38] (by decide +kernel)
    ⟨moveForcesPacked 21 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_20420000b_1022000028004),
     moveForcesPacked 21 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_20420000b_1022002008004),
     moveForcesPacked 21 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_20420000b_3022000008004),
     moveForcesPacked 21 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_20420000b_9022000008004),
     True.intro⟩

public theorem win_508008_1222 : Winning 29 0x508008 0x1222 :=
  nodePacked 13 0 false
    [(0xeeeeddddfbab4055, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x111002204040d80, .force 60 41 (.force 45 30 (.force 61 29 (.force 63 62 (.fork 23 21 43))))),
    (0x1000220000000000, .force 7 11 (.force 37 52 (.force 25 49 (.force 28 19 (.force 24 16 (.fork 26 27 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508008_3202 : Winning 29 0x508008 0x3202 :=
  nodePacked 5 0 false
    [(0x1000030000000d01, .force 21 23 (.force 37 53 (.force 26 48 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25))))))),
    (0xeffffcffffaf40d4, .force 0 10 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_508008_1022200000000 : Winning 29 0x508008 0x1022200000000 :=
  nodePacked 45 0 false
    [(0x5400050040000005, .force 7 11 (.force 23 21 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63)))))),
    (0x2, .force 11 7 (.force 30 60 (.force 26 18 (.force 21 23 (.force 31 16 (.force 29 28 (.force 13 61 (.force 12 14 (.fork 63 46 47))))))))),
    (0x2bded8ddbf0f7ff0, .force 21 23 (.force 60 30 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x8020000000a00000, .force 60 30 (.force 0 40 (.force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600110_800044002000000 : Winning 29 0x600110 0x800044002000000 :=
  nodePacked 37 0 false
    [(0x80a08888ec0eee6f, .force 20 23 (.fork 52 7 36)),
    (0x7747331311910000, .force 5 53 (.fork 7 52 6)),
    (0x8000000000080, .force 12 0 (.force 5 53 (.force 20 23 (.force 36 52 (.force 48 24 (.force 26 15 (.force 18 30 (.force 3 33 (.force 9 6 (.force 1 13 (.fork 41 60 61))))))))))),
    (0x10000000000000, .force 12 0 (.force 20 23 (.force 5 53 (.force 6 7 (.force 3 9 (.force 41 60 (.force 33 45 (.force 48 18 (.force 24 36 (.force 16 28 (.fork 26 15 31)))))))))))]
    [12, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_102610000_1842004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_102610000_842004000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_102610000_400842004000000,
     True.intro⟩

public theorem win_600140_e10 : Winning 29 0x600140 0xe10 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 2 62 (.force 23 20 (.force 25 59 (.force 19 28 (.force 17 29 (.force 16 18 (.fork 31 26 27))))))),
    (0x700003000090202e, .force 25 59 (.force 29 17 (.force 38 54 (.force 46 34 (.fork 12 51 63))))),
    (0xffff8ffff0fd080, .force 2 62 (.force 0 63 (.force 3 1 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600140_100e00 : Winning 29 0x600140 0x100e00 :=
  nodePacked 0 1 false
    [(0xff3fffbfff8fe0ae, .force 4 12 (.fork 38 54 55)),
    (0x40004000001010, .force 42 63 (.force 2 62 (.force 3 1 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 17 29 34))))))),
    (0x80000000000000, .force 12 4 (.force 38 54 (.force 42 63 (.fork 25 51 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600140_4000000e00 : Winning 29 0x600140 0x4000000e00 :=
  nodePacked 0 1 false
    [(0xffe6ff0ffc0fe00e, .force 4 12 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0x1900b0030010b0, .force 20 23 (.force 42 63 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x900000, .force 12 4 (.force 42 63 (.force 25 59 (.force 28 19 (.force 60 44 (.force 2 62 (.fork 3 1 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600140_10000000000e00 : Winning 29 0x600140 0x10000000000e00 :=
  nodePacked 0 1 false
    [(0xff2fffbfff9fe0ae, .force 4 12 (.fork 38 54 55)),
    (0xc0004000001010, .force 20 23 (.force 42 63 (.force 2 62 (.force 60 40 (.fork 3 1 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600140_40000000000e00 : Winning 29 0x600140 0x40000000000e00 :=
  nodePacked 0 1 false
    [(0xffaeffcffe0fe00e, .force 20 23 (.force 4 12 (.force 52 36 (.fork 7 5 37)))),
    (0x1010, .force 20 23 (.force 42 63 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x110030019000a0, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600140_80000000000e00 : Winning 29 0x600140 0x80000000000e00 :=
  nodePacked 25 0 false
    [(0x9a78044000001011, .force 17 29 (.force 19 28 (.force 23 20 (.force 16 18 (.fork 31 26 27))))),
    (0x6507fbbffd9fe0ae, .force 38 54 (.force 12 51 (.force 0 4 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600208_40d0000 : Winning 29 0x600208 0x40d0000 :=
  nodePacked 17 0 false
    [(0xedfffdffd990fdf7, .force 25 29 (.fork 41 57 60)),
    (0x1200020022000000, .force 6 12 (.force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600208_40e0000 : Winning 29 0x600208 0x40e0000 :=
  nodePacked 16 0 false
    [(0xefffedff6000edb7, .force 12 6 (.force 20 23 (.force 28 24 (.fork 60 41 44)))),
    (0x88901040, .force 41 60 (.force 1 61 (.force 0 2 (.force 48 32 (.force 63 42 (.force 5 13 (.fork 53 37 58))))))),
    (0x1000120013000000, .force 6 12 (.force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600208_74000000 : Winning 29 0x600208 0x74000000 :=
  nodePacked 31 0 false
    [(0x7f77777f02067577, .force 23 20 (.force 27 19 (.force 63 43 (.force 15 47 (.force 39 51 (.fork 7 11 55)))))),
    (0x88088009990880, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 15 47 (.fork 5 10 13)))))),
    (0x8000800000008000, .force 23 20 (.force 19 27 (.force 12 6 (.force 51 35 (.force 25 38 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600208_d4000000 : Winning 29 0x600208 0xd4000000 :=
  nodePacked 29 0 false
    [(0xedfffdff099dfdf7, .force 25 17 (.fork 41 57 60)),
    (0x1200020002020000, .force 23 20 (.force 12 6 (.fork 63 43 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000010002 : Winning 29 0x100208001 0x8000800000010002 :=
  nodePacked 12 2 false
    [(0x6044, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))),
    (0xb98, .force 5 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x420, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 36 37 (.force 40 44 (.fork 20 52 60))))))),
    (0x7fff7ffeffde0000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000010004 : Winning 29 0x100208001 0x8000800000010004 :=
  nodePacked 12 1 false
    [(0x6aca, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))),
    (0x110, .force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.force 25 51 (.fork 13 14 49))))))),
    (0x420, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 51 25 (.force 39 27 (.fork 37 36 48))))))),
    (0x7fff7ffeffde0000, .force 4 8 (.force 5 10 (.force 13 14 (.force 6 7 (.fork 9 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000010008 : Winning 29 0x100208001 0x8000800000010008 :=
  nodePacked 39 1 false
    [(0x5bd0175ad15c4bd6, .force 5 10 (.force 37 53 (.force 51 27 (.force 17 34 (.force 25 29 (.force 49 13 (.fork 48 26 50))))))),
    (0x20, .force 51 27 (.force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 13 14 (.force 49 37 (.force 1 33 (.force 41 61 (.force 57 9 (.force 60 54 (.force 40 20 (.fork 44 28 36))))))))))))),
    (0x420000000000400, .force 51 27 (.force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 49 37 (.force 1 33 (.force 9 5 (.fork 41 57 61))))))))),
    (0x2000600000001000, .force 5 10 (.force 37 53 (.force 51 27 (.force 17 34 (.force 48 26 (.force 49 50 (.fork 25 13 29))))))),
    (0xe00042e022000, .force 5 10 (.force 37 53 (.force 36 38 (.force 40 44 (.force 20 60 (.force 52 4 (.fork 22 7 23))))))),
    (0x1002000000000, .force 5 10 (.force 51 27 (.force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 9 1 (.force 57 41 (.force 60 54 (.force 40 20 (.fork 44 28 36)))))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800401008_1000100000180001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800401008_1000110000080001,
     True.intro⟩

public theorem win_100208001_8000800000010020 : Winning 29 0x100208001 0x8000800000010020 :=
  nodePacked 17 1 false
    [(0x7ff43302c0cc0fde, .force 25 29 (.force 51 34 (.force 12 38 (.force 27 39 (.force 13 14 (.force 26 24 (.fork 37 48 49))))))),
    (0x44503b107000, .force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 41 61 (.force 48 18 (.fork 37 26 45))))))),
    (0x4000000, .force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 45 30 37))))))),
    (0x1080800000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 13 14 (.force 49 37 (.force 1 33 (.force 3 2 (.force 41 61 (.fork 9 6 57))))))))),
    (0x2002000000000, .force 25 29 (.force 51 34 (.force 27 39 (.force 24 26 (.force 12 38 (.force 36 48 (.force 8 4 (.fork 40 44 56)))))))),
    (0x8000000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 13 14 (.force 37 49 (.force 26 48 (.force 24 27 (.force 40 56 (.force 44 36 (.fork 60 20 28)))))))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228001_8000800400010020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228001_8008800000010020,
     True.intro⟩

public theorem win_100208001_8000800000010040 : Winning 29 0x100208001 0x8000800000010040 :=
  nodePacked 12 1 false
    [(0x77527f9efbde008e, .force 4 8 (.force 5 10 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 37 48 53)))))),
    (0x110, .force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.force 25 51 (.fork 13 14 49))))))),
    (0x20000000000420, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 48 37 (.force 24 36 (.fork 25 27 51))))))),
    (0x5000000006a00, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))),
    (0x2004000000, .force 4 8 (.force 5 10 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 33 (.force 41 44 (.force 1 61 (.fork 13 9 14))))))))),
    (0x888004000000000, .force 4 8 (.force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000010080 : Winning 29 0x100208001 0x8000800000010080 :=
  nodePacked 12 1 false
    [(0x6a4e, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))),
    (0x110, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x420, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 37 48 (.force 39 36 (.fork 51 25 27))))))),
    (0x7fff7ffeffde0000, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000010400 : Winning 29 0x100208001 0x8000800000010400 :=
  nodePacked 17 1 false
    [(0x7bd43312c0cc0bfe, .force 51 34 (.force 25 29 (.force 27 39 (.force 26 24 (.force 12 38 (.force 37 48 (.fork 13 14 49))))))),
    (0x40044403b103000, .force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 41 61 (.force 48 18 (.fork 37 26 45))))))),
    (0x4004000, .force 34 51 (.force 33 35 (.force 1 49 (.force 41 61 (.force 45 37 (.force 60 30 (.fork 3 2 22))))))),
    (0x21080800000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 13 14 (.force 49 37 (.force 1 33 (.force 9 5 (.fork 3 2 6))))))))),
    (0x2002000000000, .force 25 29 (.force 51 34 (.force 27 39 (.force 24 26 (.force 12 38 (.force 36 48 (.force 8 4 (.fork 40 44 56)))))))),
    (0x8000000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 13 14 (.force 37 49 (.force 5 53 (.force 6 7 (.fork 9 1 3)))))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228001_8000800400010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228001_8008800000010400,
     True.intro⟩

public theorem win_100208001_8000800000010800 : Winning 29 0x100208001 0x8000800000010800 :=
  nodePacked 60 1 false
    [(0x220202024040000e, .force 5 10 (.force 37 53 (.force 40 20 (.force 48 26 (.force 56 52 (.force 36 44 (.fork 24 8 12))))))),
    (0x49dc5ddcbf9e70d0, .force 45 30 (.force 5 10 (.force 37 53 (.force 41 33 (.force 1 61 (.fork 3 2 22)))))),
    (0x20, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 3 41 (.force 37 48 (.force 52 7 (.force 4 36 (.force 12 8 (.force 14 13 (.fork 38 50 55))))))))))),
    (0x700, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 37 48 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))))),
    (0x421202000000000, .force 5 10 (.force 20 40 (.force 22 23 (.force 3 41 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000030000 : Winning 29 0x100208001 0x8000800000030000 :=
  nodePacked 12 1 false
    [(0x6aca, .force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))),
    (0x7fff7ffeffd00004, .force 4 8 (.force 5 10 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x110, .force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.force 13 14 (.fork 25 49 51))))))),
    (0x420, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 36 37 (.force 40 44 (.fork 20 52 60)))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000800001110000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000800010110000,
     True.intro⟩

public theorem win_100208001_8000800000050000 : Winning 29 0x100208001 0x8000800000050000 :=
  nodePacked 12 1 false
    [(0x39a, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x4464, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 36 37 (.force 20 52 (.fork 40 44 60))))))),
    (0x7fff7ffeffd00800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x2000, .force 4 8 (.force 5 10 (.force 6 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000800001110000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000800011010000,
     True.intro⟩

public theorem win_100208001_8000800000090000 : Winning 29 0x100208001 0x8000800000090000 :=
  nodePacked 12 1 false
    [(0xb1a, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x4464, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 36 37 (.force 20 52 (.fork 40 44 60))))))),
    (0x7fff7ffeffd00080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x2000, .force 4 8 (.force 5 10 (.force 6 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000800010110000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000800011010000,
     True.intro⟩

public theorem win_100208001_8000800000410000 : Winning 29 0x100208001 0x8000800000410000 :=
  nodePacked 12 1 false
    [(0x7fff7ffeff9e0002, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0x464, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 37 48 (.force 39 36 (.fork 51 25 27))))))),
    (0xb98, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x6000, .force 4 8 (.force 5 10 (.force 6 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800000810000 : Winning 29 0x100208001 0x8000800000810000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 41 60 (.force 48 26 (.fork 33 18 45))))))),
    (0x7670, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fff7ffeff5e0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800004010000 : Winning 29 0x100208001 0x8000800004010000 :=
  nodePacked 3 1 false
    [(0x5056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfa0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.force 35 38 (.force 33 34 (.fork 45 30 37)))))))),
    (0x7fff7ffefbde2000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800008010000 : Winning 29 0x100208001 0x8000800008010000 :=
  nodePacked 12 1 false
    [(0xb9a, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x7fff7ffef7de0004, .force 4 8 (.force 5 10 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x6460, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 35 33 (.force 44 41 (.force 40 36 (.fork 60 20 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800080010000 : Winning 29 0x100208001 0x8000800080010000 :=
  nodePacked 3 1 false
    [(0x7056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 20 23 40)))))),
    (0x620, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fff7ffe7fde0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800200010000 : Winning 29 0x100208001 0x8000800200010000 :=
  nodePacked 3 1 false
    [(0x7056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xea0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 12 8 28)))))))),
    (0x7fff7ffcffde0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800400010000 : Winning 29 0x100208001 0x8000800400010000 :=
  nodePacked 3 1 false
    [(0x4000000047056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xea0, .force 1 2 (.force 41 61 (.force 60 22 (.force 30 45 (.force 40 20 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 12 8 28))))))))),
    (0x7ffb7ffaffda0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000800800010000 : Winning 29 0x100208001 0x8000800800010000 :=
  nodePacked 12 1 false
    [(0x39a, .force 13 14 (.force 5 10 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x464, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.force 26 48 (.fork 14 13 50))))))),
    (0x7fff7776ffde0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 4 8 (.force 5 10 (.force 6 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000b00000010000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100208009_8000d00000010000,
     True.intro⟩

public theorem win_100208001_8000802000010000 : Winning 29 0x100208001 0x8000802000010000 :=
  nodePacked 1 2 false
    [(0x44, .force 5 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.force 44 36 (.fork 12 14 28)))))))),
    (0x98, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.fork 44 28 36)))))))),
    (0x2620, .force 3 2 (.force 7 11 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 12 8 28))))))))),
    (0x900, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))),
    (0x1000, .force 3 2 (.force 5 10 (.force 7 11 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.force 38 35 (.fork 4 6 55))))))))),
    (0x7fff7fdeffde4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000804000010000 : Winning 29 0x100208001 0x8000804000010000 :=
  nodePacked 3 1 false
    [(0x7056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x620, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x880, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 45 30 (.force 37 33 (.fork 5 10 53))))))),
    (0x7fff7fbeffde0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000808000010000 : Winning 29 0x100208001 0x8000808000010000 :=
  nodePacked 3 1 false
    [(0x7056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x420, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))),
    (0xa80, .force 1 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26)))))),
    (0x7fff7776ffde0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8000808800010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8000888000010000,
     True.intro⟩

public theorem win_100208001_8000840000010000 : Winning 29 0x100208001 0x8000840000010000 :=
  nodePacked 3 1 false
    [(0x7046, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7fff7bfeffde0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x720, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8000880000010000 : Winning 29 0x100208001 0x8000880000010000 :=
  nodePacked 3 1 false
    [(0x7046, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7fff7776ffde0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x420, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0xb80, .force 1 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26))))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8000880800010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8000888000010000,
     True.intro⟩

public theorem win_100208001_8001800000010000 : Winning 29 0x100208001 0x8001800000010000 :=
  nodePacked 3 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x7bde7ffeffde0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x7f60, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 33 37 (.force 34 35 (.fork 17 49 51))))))),
    (0x80, .force 5 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 45 30 (.fork 37 33 53)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8021800000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8401800000010000,
     True.intro⟩

public theorem win_100208001_8002800000010000 : Winning 29 0x100208001 0x8002800000010000 :=
  nodePacked 3 1 false
    [(0x3056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfa0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 36 (.force 35 38 (.force 34 33 (.fork 51 17 19))))))))),
    (0x7ffd7ffeffde4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8004800000010000 : Winning 29 0x100208001 0x8004800000010000 :=
  nodePacked 3 1 false
    [(0x5056, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfa0, .force 1 2 (.force 41 61 (.force 60 22 (.force 30 45 (.force 40 20 (.force 44 36 (.force 35 38 (.force 34 33 (.fork 51 17 19))))))))),
    (0x7ffb7ffeffde2000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8008800000010000 : Winning 29 0x100208001 0x8008800000010000 :=
  nodePacked 60 1 false
    [(0x220222024040000e, .force 5 10 (.force 37 53 (.force 40 20 (.force 48 26 (.force 56 52 (.force 24 8 (.fork 36 12 44))))))),
    (0x41545ddcbf9e7bd0, .force 45 30 (.force 5 10 (.force 37 53 (.force 41 33 (.force 1 61 (.fork 3 2 22)))))),
    (0x420000000000420, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 48 37 (.force 56 52 (.fork 41 3 11))))))),
    (0x1002000000000, .force 45 30 (.force 5 10 (.force 20 40 (.force 22 23 (.force 3 41 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_200a401000_44c001000000,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_200a401000_4c401000000,
     True.intro⟩

public theorem win_100208001_8020800000010000 : Winning 29 0x100208001 0x8020800000010000 :=
  nodePacked 3 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33)))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 57 25 (.force 60 22 (.force 51 54 (.force 34 17 (.fork 35 19 33))))))))))),
    (0x5770, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.fork 12 6 28)))))))),
    (0x7bde7ffeffde2000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8021800000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8420800000010000,
     True.intro⟩

public theorem win_100208001_8040800000010000 : Winning 29 0x100208001 0x8040800000010000 :=
  nodePacked 3 1 false
    [(0x7056, .force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60))))))),
    (0xea0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 12 8 28)))))))),
    (0x7fbf7ffeffde0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8080800000010000 : Winning 29 0x100208001 0x8080800000010000 :=
  nodePacked 51 1 false
    [(0x7b067f0ad5dc6bde, .force 39 27 (.force 5 10 (.force 37 53 (.force 38 36 (.force 17 34 (.fork 25 12 29)))))),
    (0x470000000000420, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0xd02a001000, .force 5 10 (.force 37 53 (.force 34 17 (.force 48 26 (.force 50 49 (.force 18 2 (.fork 33 3 35))))))),
    (0x400020000, .force 39 27 (.force 5 10 (.force 37 53 (.force 38 36 (.force 48 26 (.force 49 50 (.fork 25 12 13))))))),
    (0x1002000000000, .force 39 27 (.force 5 10 (.force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 6 7 (.force 13 14 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208001_8400800000010000 : Winning 29 0x100208001 0x8400800000010000 :=
  nodePacked 3 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x7bde7ffeffde0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x7760, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [48, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8401800000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208009_8420800000010000,
     True.intro⟩

public theorem win_100208001_8800800000010000 : Winning 29 0x100208001 0x8800800000010000 :=
  nodePacked 51 1 false
    [(0x7306770ef5de62ce, .force 39 27 (.force 5 10 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25)))))),
    (0xd008d00a001910, .force 5 10 (.force 37 53 (.force 34 17 (.force 48 26 (.force 50 49 (.force 18 2 (.fork 33 3 35))))))),
    (0x420000000000420, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 27 39 (.force 37 49 (.fork 26 24 48))))))),
    (0x1002000000000, .force 39 27 (.force 5 10 (.force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100808008_1000000010081 : Winning 29 0x100808008 0x1000000010081 :=
  nodePacked 51 1 false
    [(0xfff6ff7677767f76, .force 19 35 (.fork 27 31 39)),
    (0x808080000, .force 63 43 (.force 47 31 (.force 42 37 (.force 59 55 (.force 25 8 (.force 12 38 (.force 46 29 (.force 6 9 (.force 14 13 (.force 30 62 (.fork 45 44 60))))))))))),
    (0x80000000, .force 39 27 (.force 35 19 (.fork 43 47 63))),
    (0x8000000000, .force 19 35 (.force 31 27 (.fork 63 43 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100808008_1000000010801 : Winning 29 0x100808008 0x1000000010801 :=
  nodePacked 51 1 false
    [(0xfff6ff76777677f6, .force 19 35 (.fork 27 31 39)),
    (0x880080000, .force 39 27 (.force 55 7 (.fork 63 43 59))),
    (0x8008000000, .force 35 19 (.force 34 33 (.force 63 43 (.force 59 55 (.force 47 31 (.force 42 37 (.force 38 46 (.fork 25 8 12))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
