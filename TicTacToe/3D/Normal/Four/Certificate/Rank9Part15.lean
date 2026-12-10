module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10004a2288100_8808400000031011 : Winning 24 0x10004a2288100 0x8808400000031011 :=
  nodePacked 55 1 false
    [(0x7776bffb0d946eee, .fork 28 22 30),
    (0x50400000, .force 26 37 (.fork 27 23 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_10004a8481008_17a70000 : Winning 24 0x10004a8481008 0x17a70000 :=
  nodePacked 20 0 false
    [(0x7ff63f7340006ff7, .force 51 35 (.force 63 46 (.fork 15 39 47))),
    (0x8808800008000, .force 6 9 (.force 38 54 (.fork 46 42 63))),
    (0x8000400000000000, .force 6 9 (.force 35 51 (.force 38 54 (.fork 41 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10004c4481020_1008000000178401 : Winning 24 0x10004c4481020 0x1008000000178401 :=
  nodePacked 40 1 false
    [(0xedb6fe7b01a06bde, .fork 28 25 29),
    (0x2000000, .force 24 36 (.force 29 28 (.force 46 63 (.force 42 38 (.fork 62 2 14))))),
    (0x10000000, .force 24 36 (.fork 27 23 25)),
    (0x8020000000, .force 27 23 (.fork 25 24 28))]
    [27, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101049e000028_1008000041138401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101049e000028_1208000001138401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101049e000028_1048000001138401,
     True.intro⟩

public theorem win_10004c4481020_1008000008078401 : Winning 24 0x10004c4481020 0x1008000008078401 :=
  nodePacked 39 1 false
    [(0xedb6fe7b01a06bde, .fork 28 25 29),
    (0x22000000, .force 36 24 (.force 38 37 (.force 14 50 (.fork 46 42 62))))]
    [20, 28, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314022081_120420024d0004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314022081_120424024d0000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314022081_40120420024d0000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314022081_120420024d0100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314022081_8120420024d0000,
     True.intro⟩

public theorem win_10004c4481020_1008010000078401 : Winning 24 0x10004c4481020 0x1008010000078401 :=
  nodePacked 20 1 false
    [(0xedb6feeb30206bde, .force 27 23 (.fork 24 25 36)),
    (0x1003800000, .force 29 28 (.force 46 63 (.force 42 38 (.fork 62 2 14))))]
    [27, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10004c4581020_1008010008078401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10004c4581020_1048010000078401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10004c4581020_1208010000078401,
     True.intro⟩

public theorem win_10004c4481020_1048000000078401 : Winning 24 0x10004c4481020 0x1048000000078401 :=
  nodePacked 57 1 false
    [(0xedb6fe7b01a06bde, .fork 28 25 29),
    (0x2000000, .force 29 28 (.force 46 63 (.force 42 38 (.fork 62 2 14)))),
    (0x8030000000, .force 27 23 (.fork 24 25 36))]
    [20, 27, 40] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_280401020060d_421024820a2,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_280401020060d_42102482122,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_280401020060d_10042102482022,
     True.intro⟩

public theorem win_10004c4481020_1208000000078401 : Winning 24 0x10004c4481020 0x1208000000078401 :=
  nodePacked 54 1 false
    [(0xedb6feeb30206bde, .force 27 23 (.fork 24 25 36)),
    (0x1003800000, .force 38 6 (.force 14 50 (.fork 46 42 62)))]
    [20, 27, 40] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314020181_8100420024d0004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314020181_8120420024d0000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004314020181_48100420024d0000,
     True.intro⟩

public theorem win_100060228a004_800a00080082000b : Winning 24 0x100060228a004 0x800a00080082000b :=
  nodePacked 43 4 false
    [(0x7774f7c1f0550ff0, .force 26 37 (.force 24 27 (.fork 12 14 36))),
    (0x1009005000, .force 18 50 (.force 26 37 (.fork 22 28 30))),
    (0x2004000000, .force 14 12 (.force 6 10 (.force 22 28 (.force 38 54 (.fork 42 46 62)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248042_80000000b130d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248042_80000000b121d,
     True.intro⟩

public theorem win_100060228a004_800a08080002000b : Winning 24 0x100060228a004 0x800a08080002000b :=
  nodePacked 23 4 false
    [(0x77747771ed055ff0, .fork 22 20 28),
    (0x10500000, .force 26 37 (.fork 27 24 31))]
    [39, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_800a08880002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_800a88080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_808a08080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_880a08080002000b,
     True.intro⟩

public theorem win_100060228a004_808a00080002000b : Winning 24 0x100060228a004 0x808a00080002000b :=
  nodePacked 59 4 false
    [(0x3774f3f1ed155ef0, .force 22 28 (.fork 42 8 62)),
    (0x4000040010400100, .force 26 37 (.force 27 24 (.fork 31 16 23)))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248012_80000000b130d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248012_80000000b114d,
     True.intro⟩

public theorem win_100060228a004_880a00080002000b : Winning 24 0x100060228a004 0x880a00080002000b :=
  nodePacked 55 4 false
    [(0x7774f7d170545ff0, .force 26 37 (.force 27 24 (.fork 31 16 23))),
    (0x208d010000, .force 22 28 (.force 42 62 (.fork 38 4 46)))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248102_80000000b121d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248102_80000000b105d,
     True.intro⟩

public theorem win_100060260a004_800a00000482000b : Winning 24 0x100060260a004 0x800a00000482000b :=
  nodePacked 43 4 false
    [(0x77450d0f9055ff0, .force 42 62 (.force 41 40 (.force 37 45 (.fork 32 35 47)))),
    (0x4000000000080000, .force 35 32 (.force 39 47 (.force 14 12 (.force 6 10 (.force 38 54 (.force 37 36 (.fork 41 44 45))))))),
    (0x3000a32100100000, .force 50 18 (.force 14 12 (.force 6 10 (.force 54 38 (.fork 62 42 58))))),
    (0x800000000, .force 19 28 (.force 14 12 (.force 6 10 (.force 42 62 (.fork 38 46 54))))),
    (0x40000000000, .force 35 32 (.force 47 39 (.force 28 19 (.force 12 14 (.force 44 60 (.force 45 46 (.fork 41 37 38)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1020c82248040_80020000b1309,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1020c82248040_80020000b1219,
     True.intro⟩

public theorem win_100060260a004_808a00000402000b : Winning 24 0x100060260a004 0x808a00000402000b :=
  nodePacked 59 4 false
    [(0x3774f3f0f91d5ef0, .force 35 32 (.fork 42 8 62)),
    (0x4000040000000100, .force 35 32 (.force 28 19 (.force 12 14 (.force 24 36 (.fork 20 16 23))))),
    (0x900000000, .force 19 28 (.fork 42 8 62)),
    (0x80000000000, .force 23 20 (.fork 42 8 62))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1020c82248010_80020000b1309,
     True.intro⟩

public theorem win_100060260a004_880a00000402000b : Winning 24 0x100060260a004 0x880a00000402000b :=
  nodePacked 55 4 false
    [(0x480100001110, .force 23 20 (.force 7 39 (.force 52 37 (.force 54 53 (.force 50 18 (.fork 62 42 58)))))),
    (0x3774b3b0f91d4ee0, .force 35 32 (.force 38 4 (.fork 42 46 62))),
    (0x4000044800000000, .force 19 28 (.force 23 20 (.force 7 39 (.force 37 52 (.force 5 53 (.force 14 12 (.fork 6 4 10)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1005092800409_408040005710004,
     True.intro⟩

public theorem win_1000602a0a004_800a08080002000b : Winning 24 0x1000602a0a004 0x800a08080002000b :=
  nodePacked 19 4 false
    [(0x77747771ed055ff0, .fork 22 20 28),
    (0x10500000, .force 26 37 (.fork 27 24 31))]
    [39, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_800a08880002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_800a88080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_808a08080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a8a004_880a08080002000b,
     True.intro⟩

public theorem win_1000602a0a004_808a08000002000b : Winning 24 0x1000602a0a004 0x808a08000002000b :=
  nodePacked 59 4 false
    [(0x7774f7d170545ff0, .force 26 37 (.force 27 24 (.fork 31 16 19))),
    (0x208d090000, .force 35 32 (.force 42 8 (.fork 22 20 62)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248210_80000000b114d,
     True.intro⟩

public theorem win_1000602a0a004_880a08000002000b : Winning 24 0x1000602a0a004 0x880a08000002000b :=
  nodePacked 55 4 false
    [(0x7774f7d1705457f0, .force 26 37 (.force 27 24 (.fork 31 16 19))),
    (0x2085090000, .force 35 32 (.force 22 20 (.force 42 62 (.fork 38 4 46))))]
    [11, 27, 35] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248300_80000000b10d9,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248300_80000000b1079,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248300_80000000b105d,
     True.intro⟩

public theorem win_10008044010b1_8000008388148 : Winning 24 0x10008044010b1 0x8000008388148 :=
  nodePacked 39 1 false
    [(0xffe6ff0772076e06, .force 37 52 (.fork 36 24 38)),
    (0x5081000000, .force 23 55 (.force 47 43 (.force 37 52 (.fork 32 16 42)))),
    (0x10002000000000, .force 18 30 (.force 32 16 (.force 34 33 (.force 2 50 (.force 23 55 (.force 42 62 (.force 43 47 (.force 41 40 (.fork 38 44 46)))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10040084b1801_8008100b48088,
     True.intro⟩

public theorem win_10008044010b1_8008000388148 : Winning 24 0x10008044010b1 0x8008000388148 :=
  nodePacked 27 1 false
    [(0xfff6ff67f0876e06, .fork 24 25 36),
    (0x1000000, .force 30 18 (.force 52 37 (.force 56 60 (.force 41 11 (.force 38 44 (.force 14 50 (.force 46 62 (.force 34 42 (.fork 32 16 33))))))))),
    (0x1002000000, .force 18 30 (.force 37 52 (.force 32 16 (.force 34 33 (.force 2 50 (.fork 42 47 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000804429021_8002001390408 : Winning 24 0x1000804429021 0x8002001390408 :=
  nodePacked 28 1 false
    [(0xeff6cfd7aa806bd6, .force 30 18 (.fork 60 44 45)),
    (0x1000300040040000, .force 4 8 (.force 6 7 (.force 14 13 (.fork 38 50 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080e504040_8000001289288 : Winning 24 0x100080e504040 0x8000001289288 :=
  nodePacked 11 0 false
    [(0xffb2ffb7f0872537, .fork 38 50 54),
    (0x44004000000000, .force 2 10 (.force 42 62 (.fork 59 8 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080e504040_8000001289a08 : Winning 24 0x100080e504040 0x8000001289a08 :=
  nodePacked 7 0 false
    [(0xffb2ffb7f0872037, .fork 38 50 54),
    (0x44004000000100, .force 10 2 (.force 4 5 (.fork 52 36 37)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e5040c0_8000001289e08,
     True.intro⟩

public theorem win_100080e504080_8000001289848 : Winning 24 0x100080e504080 0x8000001289848 :=
  nodePacked 9 0 false
    [(0xfdf2edb7f0872537, .force 38 50 (.fork 41 44 57)),
    (0x200124000000000, .force 30 18 (.force 52 37 (.force 60 56 (.force 62 46 (.force 42 2 (.force 58 10 (.fork 63 53 61))))))),
    (0x4000000000000, .force 30 18 (.force 37 52 (.force 46 62 (.force 41 57 (.force 45 33 (.fork 44 38 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080e504080_8000001289a08 : Winning 24 0x100080e504080 0x8000001289a08 :=
  nodePacked 6 0 false
    [(0xffb2ffb7f0872037, .fork 38 50 54),
    (0x44004000000100, .force 10 2 (.force 4 5 (.fork 52 36 37)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e5040c0_8000001289e08,
     True.intro⟩

public theorem win_100080e504200_80000012890c8 : Winning 24 0x100080e504200 0x80000012890c8 :=
  nodePacked 11 0 false
    [(0xfcf6fdf7f0872507, .fork 41 56 57),
    (0x300020000000000, .force 8 10 (.fork 59 42 43))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504a00_80000012890d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504a00_80000012890e8,
     True.intro⟩

public theorem win_100080e504200_8000001289848 : Winning 24 0x100080e504200 0x8000001289848 :=
  nodePacked 7 0 false
    [(0xfdf2edb7f0872537, .force 38 50 (.fork 41 44 57)),
    (0x200124000000000, .force 30 18 (.force 52 37 (.force 60 56 (.force 62 46 (.force 42 2 (.force 58 10 (.fork 63 53 61))))))),
    (0x4000000000000, .force 30 18 (.force 37 52 (.force 46 62 (.force 41 57 (.force 45 33 (.fork 44 38 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080e504800_80000012890c8 : Winning 24 0x100080e504800 0x80000012890c8 :=
  nodePacked 9 0 false
    [(0xfcf6fdf7f0872507, .fork 41 56 57),
    (0x300020000000000, .force 8 10 (.fork 59 42 43))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504a00_80000012890d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504a00_80000012890e8,
     True.intro⟩

public theorem win_100080e504800_8000001289288 : Winning 24 0x100080e504800 0x8000001289288 :=
  nodePacked 6 0 false
    [(0xffb2ffb7f0872537, .fork 38 50 54),
    (0x44004000000000, .force 2 10 (.force 42 62 (.fork 59 8 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080e504800_c000001289048 : Winning 24 0x100080e504800 0xc000001289048 :=
  nodePacked 9 0 false
    [(0xfcf2fdf7f08725b7, .fork 41 56 57),
    (0x300020000000000, .force 8 10 (.fork 59 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080e504800_c000001289208 : Winning 24 0x100080e504800 0xc000001289208 :=
  nodePacked 6 0 false
    [(0xfeb2ecb7f08724b7, .force 41 56 (.fork 38 44 54)),
    (0x140134000000100, .force 2 10 (.force 62 42 (.fork 30 18 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000816620800_80002280d8008 : Winning 24 0x1000816620800 0x80002280d8008 :=
  nodePacked 39 0 false
    [(0xfe76ed35c1007767, .force 23 20 (.force 41 56 (.force 38 44 (.fork 55 4 7)))),
    (0x80104000100090, .force 43 47 (.force 41 56 (.force 42 40 (.force 58 10 (.fork 63 0 53))))),
    (0x100020000000000, .force 23 20 (.force 7 55 (.force 37 52 (.force 53 5 (.force 63 58 (.force 47 43 (.fork 42 0 32)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008816620800_80002288d8008,
     True.intro⟩

public theorem win_1000880620302_8000000091079 : Winning 24 0x1000880620302 0x8000000091079 :=
  nodePacked 7 2 false
    [(0xddf6fdb75d946804, .force 41 61 (.fork 25 29 57)),
    (0x20008000, .force 10 11 (.force 33 49 (.force 41 61 (.fork 37 45 52)))),
    (0x2200024000000000, .force 25 29 (.force 37 52 (.fork 49 13 33)))]
    [10, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620382_8000000091479,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620382_8000002091079,
     True.intro⟩

public theorem win_1000880620302_8000002091059 : Winning 24 0x1000880620302 0x8000002091059 :=
  nodePacked 38 2 false
    [(0xdff6edb77d94ec04, .fork 41 44 61),
    (0x2000120000000080, .force 5 13 (.force 37 53 (.force 15 26 (.force 39 36 (.fork 47 43 63)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620302_8000002091079,
     True.intro⟩

public theorem win_1000880620482_800000809802d : Winning 24 0x1000880620482 0x800000809802d :=
  nodePacked 39 4 false
    [(0xff76ff7777047b50, .fork 23 20 55),
    (0x80000000900000, .force 37 52 (.force 41 61 (.fork 38 36 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880620482_800800009802d : Winning 24 0x1000880620482 0x800800009802d :=
  nodePacked 27 4 false
    [(0xffe4ff5555945b50, .force 25 29 (.force 37 52 (.fork 49 13 33))),
    (0x22002000, .force 33 49 (.force 37 52 (.fork 41 45 61))),
    (0x12002200000000, .force 25 29 (.force 26 24 (.force 41 61 (.force 11 56 (.fork 9 8 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880620482_18000008098029 : Winning 24 0x1000880620482 0x18000008098029 :=
  nodePacked 39 2 false
    [(0xff66ff7777047b54, .fork 23 20 55),
    (0x80000000900000, .force 33 49 (.force 41 61 (.force 38 44 (.fork 37 36 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880620482_18008000098029 : Winning 24 0x1000880620482 0x18008000098029 :=
  nodePacked 27 2 false
    [(0xdce6dc7740845054, .force 25 29 (.force 26 24 (.force 41 61 (.force 11 56 (.fork 9 8 57))))),
    (0x100200037100b00, .force 33 49 (.force 34 32 (.force 41 61 (.force 38 44 (.force 6 54 (.force 2 14 (.fork 42 46 62))))))),
    (0x2200030000002000, .force 33 49 (.force 34 32 (.force 25 29 (.force 26 24 (.force 42 58 (.force 2 62 (.fork 18 30 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880620484_800000009822b : Winning 24 0x1000880620484 0x800000009822b :=
  nodePacked 13 4 false
    [(0xffe4ff5755944910, .force 25 29 (.fork 37 49 52)),
    (0x12002022001000, .force 6 14 (.force 23 20 (.force 38 54 (.fork 55 4 39))))]
    [6, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880622484_800000009826b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880622484_800000809822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880622484_800800009822b,
     True.intro⟩

public theorem win_1000880620484_800000009a02b : Winning 24 0x1000880620484 0x800000009a02b :=
  nodePacked 9 4 false
    [(0xb7f6fb7755940050, .force 8 11 (.force 42 62 (.fork 25 29 59))),
    (0x4800040000000900, .force 25 29 (.force 41 57 (.force 38 44 (.fork 6 14 54)))),
    (0x22001000, .force 14 6 (.force 42 62 (.force 26 58 (.force 18 30 (.fork 50 34 38)))))]
    [14, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620684_800000009e02b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620684_800000809a02b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620684_800800009a02b,
     True.intro⟩

public theorem win_1000880620484_800000809802b : Winning 24 0x1000880620484 0x800000809802b :=
  nodePacked 39 4 false
    [(0xff76ff7777045950, .fork 23 20 55),
    (0x80000000900000, .force 42 62 (.force 37 52 (.fork 47 32 43)))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_10044084840a2_c08880000840d,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_10044084840a2_c80880000840d,
     True.intro⟩

public theorem win_1000880620484_800800009802b : Winning 24 0x1000880620484 0x800800009802b :=
  nodePacked 27 4 false
    [(0xbbf6fb7750945950, .force 25 29 (.force 42 62 (.fork 26 24 58))),
    (0x4400040027000000, .force 6 14 (.force 20 23 (.force 52 37 (.force 4 36 (.fork 38 54 55)))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620484_800800009822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620484_800800009a02b,
     True.intro⟩

public theorem win_1000880621480_800200009802b : Winning 24 0x1000880621480 0x800200009802b :=
  nodePacked 2 4 false
    [(0x3bd6bb5751944950, .force 42 62 (.force 58 26 (.force 63 53 (.fork 29 25 46)))),
    (0xc420440026000000, .force 6 14 (.force 38 54 (.force 55 4 (.fork 23 20 39))))]
    [9, 13, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880621484_800200009822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880621484_800200009a02b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880621484_800200809802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880621484_800a00009802b,
     True.intro⟩

public theorem win_1000880621480_800200009802d : Winning 24 0x1000880621480 0x800200009802d :=
  nodePacked 1 4 false
    [(0x80000000900010, .force 29 25 (.force 41 61 (.force 44 38 (.fork 28 30 60)))),
    (0xdf76ed1777046b40, .force 41 61 (.force 38 44 (.force 55 4 (.fork 23 20 39)))),
    (0x2000124000000000, .force 29 25 (.force 30 28 (.force 26 18 (.force 58 42 (.fork 63 46 53)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880621482_800200809802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880621482_800a00009802d,
     True.intro⟩

public theorem win_1000880621480_8002008098029 : Winning 24 0x1000880621480 0x8002008098029 :=
  nodePacked 39 1 false
    [(0xff76ff5777046b50, .fork 23 20 55),
    (0x80000000900000, .force 29 25 (.force 63 46 (.force 58 53 (.force 26 42 (.fork 30 18 28)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008880621480_800200809802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008880621480_800200809802d,
     True.intro⟩

public theorem win_1000880621480_800a000098029 : Winning 24 0x1000880621480 0x800a000098029 :=
  nodePacked 27 1 false
    [(0xfff6ff0750946b50, .force 25 29 (.fork 24 26 36)),
    (0x1000000, .force 29 25 (.force 63 46 (.force 58 53 (.force 26 42 (.fork 30 18 28))))),
    (0x2000000, .force 20 23 (.force 36 24 (.force 4 52 (.force 38 55 (.force 44 41 (.force 28 60 (.force 30 29 (.force 26 18 (.force 14 50 (.fork 6 2 54)))))))))),
    (0x4004000000, .force 36 24 (.force 20 23 (.force 52 4 (.force 60 56 (.force 28 44 (.fork 29 25 30)))))),
    (0x20000000, .force 20 23 (.force 36 24 (.force 52 4 (.force 60 56 (.force 44 28 (.force 41 38 (.force 1 61 (.force 33 49 (.fork 32 34 40)))))))))]
    [1, 2, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621480_800a00009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621480_800a00009802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621480_800b000098029,
     True.intro⟩

public theorem win_1000882609800_1110124014004000 : Winning 24 0x1000882609800 0x1110124014004000 :=
  nodePacked 50 0 false
    [(0xeee0edb769972777, .force 3 7 (.fork 51 19 49)),
    (0xa000000080088, .force 29 17 (.fork 63 46 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000886620800_80002280d8008 : Winning 24 0x1000886620800 0x80002280d8008 :=
  nodePacked 39 0 false
    [(0xfe76ed3551007767, .force 41 56 (.force 38 44 (.force 55 4 (.fork 23 7 20)))),
    (0x80104000900090, .force 43 47 (.force 41 56 (.force 42 40 (.force 10 58 (.fork 8 9 59))))),
    (0x100020000000000, .force 23 20 (.force 47 43 (.force 7 55 (.force 37 52 (.force 53 5 (.force 63 58 (.fork 42 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000886620800_80040280d8008 : Winning 24 0x1000886620800 0x80040280d8008 :=
  nodePacked 39 0 false
    [(0xec26dd1511007777, .force 56 41 (.force 52 60 (.force 7 37 (.fork 23 20 55)))),
    (0x10d0202240900080, .force 43 47 (.force 41 56 (.force 42 40 (.force 10 58 (.fork 8 9 59))))),
    (0x300020000000000, .force 23 20 (.force 47 43 (.force 7 55 (.force 37 52 (.force 53 5 (.force 63 58 (.fork 42 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000888620082_800800009802d : Winning 24 0x1000888620082 0x800800009802d :=
  nodePacked 10 4 false
    [(0xffe4ff5555945b50, .force 25 29 (.force 37 52 (.fork 49 13 33))),
    (0x22002000, .force 33 49 (.force 37 52 (.fork 41 45 61))),
    (0x12002200000000, .force 25 29 (.force 26 24 (.force 41 61 (.force 11 56 (.fork 9 8 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000888620082_800800009840d : Winning 24 0x1000888620082 0x800800009840d :=
  nodePacked 5 4 false
    [(0xffc6ff5777943b10, .fork 37 52 53),
    (0x30002000004000, .force 6 4 (.force 41 61 (.fork 38 44 54)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886200a2_800800009844d,
     True.intro⟩

public theorem win_1000888620082_18008000098029 : Winning 24 0x1000888620082 0x18008000098029 :=
  nodePacked 10 2 false
    [(0xdce6dc7740845054, .force 25 29 (.force 26 24 (.force 41 61 (.force 11 56 (.fork 9 8 57))))),
    (0x100200037100b00, .force 33 49 (.force 34 32 (.force 41 61 (.force 38 44 (.force 6 54 (.force 2 14 (.fork 42 46 62))))))),
    (0x2200030000002000, .force 33 49 (.force 34 32 (.force 25 29 (.force 26 24 (.force 42 58 (.force 2 62 (.fork 18 30 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000888620082_18008000098409 : Winning 24 0x1000888620082 0x18008000098409 :=
  nodePacked 5 2 false
    [(0xdfa6ed3777947b04, .force 41 61 (.force 38 44 (.fork 6 4 54))),
    (0x2040124000000050, .force 25 29 (.force 49 33 (.fork 37 13 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000888620084_800800009802b : Winning 24 0x1000888620084 0x800800009802b :=
  nodePacked 10 4 false
    [(0xbbf6fb7750945950, .force 25 29 (.force 42 62 (.fork 26 24 58))),
    (0x4400040027000000, .force 6 14 (.force 20 23 (.force 52 37 (.force 4 36 (.fork 38 54 55)))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620484_800800009822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620484_800800009a02b,
     True.intro⟩

public theorem win_1000888620084_800800009840b : Winning 24 0x1000888620084 0x800800009840b :=
  nodePacked 5 4 false
    [(0xffc6ff5777947b50, .fork 37 52 53),
    (0x30002000000000, .force 4 6 (.force 20 23 (.force 25 29 (.force 26 24 (.force 18 30 (.force 38 55 (.fork 50 14 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10008886200a0_800800009840b : Winning 24 0x10008886200a0 0x800800009840b :=
  nodePacked 2 4 false
    [(0xffc6ff5777947b50, .fork 37 52 53),
    (0x30002000000000, .force 4 6 (.force 20 23 (.force 25 29 (.force 26 24 (.force 18 30 (.force 38 55 (.fork 50 14 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10008886200a0_800800009840d : Winning 24 0x10008886200a0 0x800800009840d :=
  nodePacked 1 4 false
    [(0xffc6ff5777943b10, .fork 37 52 53),
    (0x30002000004000, .force 6 4 (.force 41 61 (.fork 38 44 54)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886200a2_800800009844d,
     True.intro⟩

public theorem win_1000888620480_800800009802b : Winning 24 0x1000888620480 0x800800009802b :=
  nodePacked 2 4 false
    [(0xbbf6fb7750945950, .force 25 29 (.force 42 62 (.fork 26 24 58))),
    (0x4400040027000000, .force 6 14 (.force 20 23 (.force 52 37 (.force 4 36 (.fork 38 54 55)))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620484_800800009822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620484_800800009a02b,
     True.intro⟩

public theorem win_1000888620480_800800009802d : Winning 24 0x1000888620480 0x800800009802d :=
  nodePacked 1 4 false
    [(0xffe4ff5555945b50, .force 25 29 (.force 37 52 (.fork 49 13 33))),
    (0x22002000, .force 33 49 (.force 37 52 (.fork 41 45 61))),
    (0x12002200000000, .force 25 29 (.force 26 24 (.force 41 61 (.force 11 56 (.fork 9 8 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000888621080_800a00009800b : Winning 24 0x1000888621080 0x800a00009800b :=
  nodePacked 2 4 false
    [(0xfff6ff0750946b50, .force 25 29 (.fork 24 26 36)),
    (0x5000000, .force 29 25 (.force 46 63 (.force 62 42 (.fork 30 14 28)))),
    (0x22000000, .force 20 23 (.force 36 24 (.force 4 52 (.force 38 55 (.fork 6 5 54))))),
    (0x4000000000, .force 36 24 (.force 29 25 (.force 46 63 (.force 62 42 (.fork 30 14 28)))))]
    [5, 10, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621084_800a00009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621084_800a00009840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621084_800b00009800b,
     True.intro⟩

public theorem win_1000888621080_800a00009800d : Winning 24 0x1000888621080 0x800a00009800d :=
  nodePacked 1 4 false
    [(0xfff6ff0750946b50, .force 25 29 (.fork 24 26 36)),
    (0x27000000, .force 41 61 (.force 38 44 (.force 4 55 (.fork 6 5 54)))),
    (0x4000000000, .force 36 24 (.force 20 23 (.force 29 25 (.force 28 30 (.force 60 44 (.fork 52 4 56))))))]
    [5, 10, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621082_800a00009802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621082_800a00009840d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621082_800b00009800d,
     True.intro⟩

public theorem win_1000888621080_800a000098029 : Winning 24 0x1000888621080 0x800a000098029 :=
  nodePacked 10 1 false
    [(0xfff6ff0750946b50, .force 25 29 (.fork 24 26 36)),
    (0x1000000, .force 29 25 (.force 63 46 (.force 58 53 (.force 26 42 (.fork 30 18 28))))),
    (0x2000000, .force 20 23 (.force 36 24 (.force 4 52 (.force 38 55 (.force 44 41 (.force 28 60 (.force 30 29 (.force 26 18 (.force 14 50 (.fork 6 2 54)))))))))),
    (0x4004000000, .force 36 24 (.force 20 23 (.force 52 4 (.force 60 56 (.force 28 44 (.fork 29 25 30)))))),
    (0x20000000, .force 20 23 (.force 36 24 (.force 52 4 (.force 60 56 (.force 44 28 (.force 41 38 (.force 1 61 (.force 33 49 (.fork 32 34 40)))))))))]
    [1, 2, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621480_800a00009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621480_800a00009802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888621480_800b000098029,
     True.intro⟩

public theorem win_1000888621080_800a000098409 : Winning 24 0x1000888621080 0x800a000098409 :=
  nodePacked 5 1 false
    [(0xfff6ff0750946b50, .force 25 29 (.fork 24 26 36)),
    (0x1000000, .force 6 4 (.force 38 54 (.force 29 25 (.force 28 30 (.fork 44 41 60))))),
    (0x4026000000, .force 36 24 (.force 20 23 (.fork 4 6 52)))]
    [1, 2, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886210a0_800a00009840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886210a0_800a00009840d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886210a0_800b000098409,
     True.intro⟩

public theorem win_1000888621080_800b000098009 : Winning 24 0x1000888621080 0x800b000098009 :=
  nodePacked 38 1 false
    [(0x88c0000000000050, .force 29 25 (.force 28 30 (.fork 44 41 60))),
    (0x7736ff0777946b00, .force 4 55 (.fork 6 5 54))]
    [1, 2, 5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621080_800b00009800b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621080_800b00009800d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621080_800b000098029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621080_800b000098409,
     True.intro⟩

public theorem win_1000c02228009_8174020010002 : Winning 24 0x1000c02228009 0x8174020010002 :=
  nodePacked 43 2 false
    [(0x7ff660225d5c7ff4, .force 63 23 (.fork 47 31 39)),
    (0x8000809080800000, .force 32 33 (.force 5 10 (.fork 37 26 53)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004000429243_2040020022206018,
     True.intro⟩

end TicTacToe.Qubic
