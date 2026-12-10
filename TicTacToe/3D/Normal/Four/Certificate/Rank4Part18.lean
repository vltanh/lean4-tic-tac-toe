module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21009_8808000020000000 : Winning 29 0x21009 0x8808000020000000 :=
  nodePacked 55 1 false
    [(0x6, .force 6 9 (.force 4 8 (.force 21 38 (.force 5 7 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.fork 16 19 32)))))))))),
    (0x10, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))),
    (0x8000800aee0, .force 8 4 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x100, .force 1 2 (.force 9 6 (.force 13 5 (.force 14 15 (.force 49 33 (.force 25 37 (.force 41 57 (.force 21 61 (.force 60 22 (.force 44 28 (.fork 38 4 35))))))))))),
    (0x7777f7ffd7fd4000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21011_4000240100 : Winning 29 0x21011 0x4000240100 :=
  nodePacked 60 1 false
    [(0xeeeeeca7eec8eeee, .force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))),
    (0x1020800010000, .force 20 40 (.force 52 36 (.force 44 28 (.force 51 34 (.force 54 57 (.force 55 53 (.force 63 59 (.force 46 29 (.force 45 47 (.force 30 15 (.fork 62 14 61))))))))))),
    (0x100000000000000, .force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))]
    [20, 24, 28, 36, 40, 44, 52] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200200120,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200200300,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200202100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200200140,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200200500,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200204100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29011_4200200180,
     True.intro⟩

public theorem win_21021_22200100 : Winning 29 0x21021 0x22200100 :=
  nodePacked 3 1 false
    [(0xf57ff9bfdddd6006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x280024000008ed0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_40022200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_800000022200100,
     True.intro⟩

public theorem win_21041_22200008 : Winning 29 0x21041 0x22200008 :=
  nodePacked 15 1 false
    [(0xffffffffdddd6a06, .force 5 10 (.fork 4 7 8)),
    (0x1b0, .force 14 13 (.force 2 10 (.force 34 51 (.force 50 18 (.force 38 26 (.force 42 46 (.fork 22 54 62)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29041_22200408,
     True.intro⟩

public theorem win_21201_22200008 : Winning 29 0x21201 0x22200008 :=
  nodePacked 5 1 false
    [(0x6002, .force 10 15 (.fork 8 4 11)),
    (0xffffffffdddd09d4, .force 15 10 (.fork 13 1 14)),
    (0x8400, .force 1 13 (.force 49 33 (.force 51 34 (.force 48 50 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21401_22200008 : Winning 29 0x21401 0x22200008 :=
  nodePacked 48 1 false
    [(0xeefeecee0c84eae6, .force 24 36 (.force 16 32 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x80010, .force 36 24 (.force 32 16 (.force 44 40 (.force 5 15 (.force 34 51 (.force 35 33 (.force 38 41 (.force 42 46 (.fork 37 39 47))))))))),
    (0x11001311d1510100, .force 15 5 (.force 14 13 (.force 2 6 (.force 34 51 (.force 50 18 (.fork 26 37 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21401_22200010 : Winning 29 0x21401 0x22200010 :=
  nodePacked 3 1 false
    [(0xf77ffbbfdddd6006, .force 9 6 (.force 11 8 (.fork 15 5 7))),
    (0x800040000008be0, .force 34 51 (.force 1 2 (.force 33 49 (.force 32 35 (.fork 48 16 18)))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21409_4022200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21409_80000022200010,
     True.intro⟩

public theorem win_21401_22200020 : Winning 29 0x21401 0x22200020 :=
  nodePacked 37 1 false
    [(0x1b109b99d9d90002, .force 8 4 (.force 9 11 (.force 6 3 (.force 14 2 (.force 15 13 (.force 26 48 (.force 42 58 (.force 38 50 (.fork 34 46 51))))))))),
    (0xc46e440600040000, .force 8 4 (.force 9 11 (.force 6 3 (.force 14 2 (.force 15 13 (.force 48 26 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))]
    [2, 3, 4, 6, 7, 8, 9, 11, 13, 14, 15, 26, 38, 45, 48, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000201,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000a00,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000600,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000300,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000280,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000220,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000000210,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000002200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000004200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222000001200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_226000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222004000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_222020000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_8222000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_100222000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008048_2000222000000200,
     True.intro⟩

public theorem win_22009_d002 : Winning 29 0x22009 0xd002 :=
  nodePacked 25 2 false
    [(0xfff0ffd0fdf00ff4, .force 51 34 (.force 19 35 (.force 18 16 (.force 49 37 (.fork 48 33 50))))),
    (0x7002300050000, .force 21 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 51 34 (.fork 19 28 35)))))),
    (0x8000c00080000, .force 21 29 (.force 37 49 (.force 5 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22009_20000d000 : Winning 29 0x22009 0x20000d000 :=
  nodePacked 21 1 false
    [(0x446, .force 51 34 (.force 63 42 (.force 23 43 (.force 22 20 (.force 25 29 (.fork 19 28 35)))))),
    (0xffddffdddddd0990, .force 1 2 (.force 5 9 (.force 37 53 (.fork 25 29 49)))),
    (0x22002022000220, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22009_2000200020000002 : Winning 29 0x22009 0x2000200020000002 :=
  nodePacked 21 2 false
    [(0x572790abd50dc4a4, .force 63 42 (.force 23 43 (.force 22 20 (.force 51 34 (.force 55 59 (.force 38 4 (.force 6 54 (.fork 12 9 25)))))))),
    (0x8d00b500ad00b50, .force 42 63 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 10 58 (.force 15 5 (.fork 48 32 37)))))))),
    (0x8000440000001000, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.force 25 28 (.force 49 37 (.fork 48 32 50)))))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009_2000200420000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009_2008200020000002,
     True.intro⟩

public theorem win_24009_b002 : Winning 29 0x24009 0xb002 :=
  nodePacked 21 2 false
    [(0xfc04f00000004, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))),
    (0x7ff029b07bd00dd0, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 38 (.fork 48 32 49)))))),
    (0x840d0000, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 51 34 (.force 55 59 (.force 38 4 (.force 54 6 (.fork 60 41 57))))))))),
    (0x8000160000000000, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224009_b022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224009_b202,
     True.intro⟩

public theorem win_24009_b004 : Winning 29 0x24009 0xb004 :=
  nodePacked 48 1 false
    [(0xfffefffcfff00ff2, .force 18 33 (.fork 16 19 32)),
    (0x100090000, .force 33 18 (.force 49 1 (.fork 51 34 50))),
    (0x40000, .force 51 34 (.force 50 49 (.force 26 38 (.force 16 32 (.force 21 31 (.force 25 29 (.force 24 27 (.force 28 20 (.fork 19 22 35))))))))),
    (0x200000000, .force 16 32 (.force 19 18 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24009_4b000 : Winning 29 0x24009 0x4b000 :=
  nodePacked 42 1 false
    [(0x226, .force 63 21 (.force 43 23 (.force 41 40 (.force 34 51 (.force 38 46 (.force 35 44 (.force 32 33 (.fork 47 37 39)))))))),
    (0x2ffff0ffff090dd0, .force 63 21 (.force 43 23 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0xd0000b0000f00000, .force 2 1 (.force 10 6 (.force 26 58 (.force 34 51 (.fork 38 46 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24009_40000b000 : Winning 29 0x24009 0x40000b000 :=
  nodePacked 22 1 false
    [(0x6, .force 60 41 (.force 20 40 (.force 21 23 (.force 25 29 (.force 19 28 (.force 18 16 (.force 30 26 (.force 62 46 (.fork 63 42 61))))))))),
    (0x2ffff0fbff0d0dd0, .force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x4000040000000220, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 28 (.force 21 29 (.fork 41 60 61))))))),
    (0x90000b0000b00000, .force 2 1 (.force 6 10 (.force 38 54 (.force 26 50 (.force 62 42 (.fork 30 18 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24009_100000000b000 : Winning 29 0x24009 0x100000000b000 :=
  nodePacked 25 1 false
    [(0x40000c0000000006, .force 21 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0xffed0cfd80d0ff0, .force 1 2 (.force 21 29 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))),
    (0x1000000000500000, .force 21 29 (.force 63 42 (.force 23 43 (.force 51 34 (.force 19 35 (.force 31 27 (.fork 16 18 26))))))),
    (0xa000230020a00000, .force 51 34 (.force 19 35 (.force 18 16 (.force 2 1 (.force 22 28 (.force 62 42 (.fork 30 26 46)))))))]
    [24, 26, 36, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501801_1000000048088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501801_1000004008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501801_1000200008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501801_1002000008088,
     True.intro⟩

public theorem win_24009_4004004000002 : Winning 29 0x24009 0x4004004000002 :=
  nodePacked 15 2 false
    [(0x400040004, .force 11 7 (.force 10 5 (.force 9 8 (.fork 12 6 13)))),
    (0xfffbffbbfbf90990, .force 10 5 (.force 6 2 (.fork 12 9 13))),
    (0x3660, .force 11 7 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24009_4004004000004 : Winning 29 0x24009 0x4004004000004 :=
  nodePacked 18 1 false
    [(0xfffaffbcfbf0bff2, .force 16 19 (.fork 48 32 33)),
    (0x1000300000000, .force 19 16 (.fork 51 34 35))]
    [16, 19] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_62009_2002002080002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_62009_2002002010002,
     True.intro⟩

public theorem win_24009_4004404000000 : Winning 29 0x24009 0x4004404000000 :=
  nodePacked 42 1 false
    [(0x54400b0000c00002, .force 21 63 (.force 25 29 (.force 8 59 (.force 12 4 (.force 15 13 (.force 11 7 (.fork 9 6 10))))))),
    (0xbbbf0bbfb1dbff0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0xa000000000200000, .force 2 1 (.force 10 6 (.force 15 5 (.force 7 11 (.force 13 12 (.force 22 62 (.force 37 52 (.force 32 47 (.force 16 48 (.force 19 18 (.fork 25 28 49)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200404009_4004004040004,
     True.intro⟩

public theorem win_24009_4004804000000 : Winning 29 0x24009 0x4004804000000 :=
  nodePacked 41 1 false
    [(0x6, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 25 29 (.force 57 9 (.fork 51 34 54))))))),
    (0xbbbf0b7fb1dbff0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0xe000090000a00000, .force 2 1 (.force 6 10 (.force 9 12 (.force 51 34 (.force 57 25 (.fork 60 22 54)))))),
    (0x1440040000400000, .force 34 51 (.force 1 2 (.force 49 33 (.force 21 61 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24009_800000000b000 : Winning 29 0x24009 0x800000000b000 :=
  nodePacked 48 1 false
    [(0x2000000000006, .force 18 33 (.fork 16 19 32)),
    (0xfff4ff3df5f90ff0, .force 1 2 (.fork 33 18 49))]
    [18, 25, 27, 33, 38, 39] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_222000410000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_1000222000400000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_10222000400000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_222080400000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_222000400008,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_222000400080,
     True.intro⟩

public theorem win_24009_c004004000000 : Winning 29 0x24009 0xc004004000000 :=
  nodePacked 48 1 false
    [(0xfff2ffbcf9f0aff6, .force 18 33 (.fork 16 19 32)),
    (0x100090000, .force 1 2 (.fork 33 18 49)),
    (0x200040000, .force 2 1 (.force 6 10 (.force 16 32 (.force 12 9 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_1020000440008,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_216200000_1001000000440008,
     True.intro⟩

public theorem win_28009_210084 : Winning 29 0x28009 0x210084 :=
  nodePacked 26 1 false
    [(0x2032020200400022, .force 37 48 (.force 51 34 (.force 39 27 (.force 38 36 (.force 12 25 (.fork 14 13 50)))))),
    (0xdfc0fdd9fb987f50, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0xc000400040000, .force 10 5 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 43 23 (.force 41 40 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))))),
    (0x1002000000000, .force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.force 25 24 (.force 43 63 (.force 11 59 (.force 41 56 (.fork 22 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_210804 : Winning 29 0x28009 0x210804 :=
  nodePacked 26 1 false
    [(0x2003020200000002, .force 10 5 (.force 42 58 (.force 51 34 (.force 27 39 (.force 25 24 (.force 8 59 (.fork 12 4 38))))))),
    (0xdfd0fdd9fbd877d0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x20002000000020, .force 51 34 (.force 27 39 (.force 25 24 (.force 35 19 (.force 38 12 (.force 41 44 (.force 50 14 (.force 57 9 (.fork 60 22 54))))))))),
    (0xc000400040000, .force 10 5 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 43 23 (.force 35 39 (.force 41 40 (.force 22 60 (.force 45 33 (.fork 44 38 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_710000 : Winning 29 0x28009 0x710000 :=
  nodePacked 23 1 false
    [(0xfff7ff7362047ff6, .force 51 34 (.force 27 39 (.fork 19 31 35))),
    (0x8008c08080000, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [24, 26, 28, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_8e80000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_2e80000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_80e80000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_10e80000,
     True.intro⟩

public theorem win_28009_740000 : Winning 29 0x28009 0x740000 :=
  nodePacked 23 1 false
    [(0x7ff7777321017ff6, .force 63 43 (.force 31 47 (.force 27 19 (.fork 51 34 39)))),
    (0x8008888c9a080000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_2e20000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_20e20000,
     True.intro⟩

public theorem win_28009_a10004 : Winning 29 0x28009 0xa10004 :=
  nodePacked 22 1 false
    [(0xeeeedddd7b187772, .force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x880, .force 5 10 (.force 51 34 (.force 35 19 (.force 41 60 (.force 38 44 (.force 6 54 (.fork 12 9 25))))))),
    (0x40000, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 34))))))),
    (0x1111222200000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 51 34 (.fork 12 9 25))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241009_2580002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241009_10580002,
     True.intro⟩

public theorem win_28009_b40000 : Winning 29 0x28009 0xb40000 :=
  nodePacked 22 1 false
    [(0x4466, .force 41 60 (.force 34 51 (.force 7 11 (.force 37 52 (.force 33 45 (.force 32 35 (.fork 48 16 26))))))),
    (0xa000a000001b90, .force 34 51 (.force 2 1 (.force 42 62 (.force 38 46 (.force 6 54 (.fork 10 5 14)))))),
    (0xff5fff5fff092000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_e10000 : Winning 29 0x28009 0xe10000 :=
  nodePacked 20 1 false
    [(0x4000040000000002, .force 5 10 (.force 7 11 (.force 4 6 (.force 36 52 (.force 40 60 (.force 51 34 (.force 39 27 (.force 38 37 (.fork 12 8 25))))))))),
    (0x4, .force 51 34 (.force 60 40 (.force 5 10 (.force 39 27 (.force 7 11 (.force 6 4 (.force 54 57 (.force 45 30 (.force 9 12 (.force 1 13 (.force 33 49 (.force 37 41 (.fork 48 18 26))))))))))))),
    (0x7670, .force 1 2 (.force 7 11 (.force 33 49 (.force 60 40 (.force 45 30 (.force 37 41 (.fork 48 18 26))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 33 49 (.force 60 40 (.force 45 30 (.force 37 41 (.fork 48 18 26))))))),
    (0xbffffbff7b0c0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_128009_4e10000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_128009_80e10000,
     True.intro⟩

public theorem win_28009_e40000 : Winning 29 0x28009 0xe40000 :=
  nodePacked 20 1 false
    [(0x4004040400002002, .force 5 10 (.force 7 11 (.force 4 6 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.fork 12 8 24)))))))),
    (0x4, .force 10 5 (.force 11 7 (.force 8 9 (.force 34 51 (.force 40 60 (.force 24 56 (.force 16 28 (.force 48 32 (.fork 12 4 36))))))))),
    (0x1090, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 33 (.force 37 25 (.force 60 40 (.force 30 45 (.force 48 26 (.fork 51 34 50))))))))),
    (0x4e60, .force 1 2 (.force 33 49 (.force 34 51 (.force 32 35 (.force 40 60 (.force 36 44 (.force 4 52 (.force 12 8 (.fork 48 16 24))))))))),
    (0xbffbfbfbbb090100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_128009_4e40000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_128009_40e40000,
     True.intro⟩

public theorem win_28009_4210004 : Winning 29 0x28009 0x4210004 :=
  nodePacked 31 1 false
    [(0xfff3ff7373507ff2, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x4000400040000, .force 7 11 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x808080000, .force 10 5 (.force 51 34 (.force 63 47 (.force 11 7 (.force 8 9 (.force 59 55 (.force 25 42 (.fork 12 4 38)))))))),
    (0x800000, .force 47 63 (.force 51 34 (.force 35 19 (.fork 39 27 43)))),
    (0x8000000000, .force 51 34 (.force 19 35 (.force 23 27 (.fork 63 43 47))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400010,
     True.intro⟩

public theorem win_28009_4250000 : Winning 29 0x28009 0x4250000 :=
  nodePacked 31 1 false
    [(0x7ff7777333107ff6, .force 63 47 (.force 23 43 (.force 27 19 (.fork 51 34 39)))),
    (0x8008888c08880000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_12700000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_12d00000,
     True.intro⟩

public theorem win_28009_4610000 : Winning 29 0x28009 0x4610000 :=
  nodePacked 31 1 false
    [(0xfff7ff7333007ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08080000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [18, 20, 23, 30] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_12700000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_32600000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_12620000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_12e00000,
     True.intro⟩

public theorem win_28009_4640000 : Winning 29 0x28009 0x4640000 :=
  nodePacked 30 1 false
    [(0x2, .force 7 11 (.force 10 5 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x4, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 45 60 (.force 49 33 (.force 51 34 (.force 50 48 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))))))))),
    (0x10000000000010, .force 10 5 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x20002000005760, .force 7 11 (.force 2 1 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x80, .force 51 34 (.force 60 45 (.force 2 1 (.force 10 5 (.force 27 39 (.force 19 35 (.force 6 14 (.force 9 12 (.force 11 8 (.force 43 59 (.fork 23 31 63))))))))))),
    (0x800, .force 2 1 (.force 10 5 (.force 14 6 (.force 46 62 (.force 45 60 (.force 47 44 (.force 51 34 (.force 35 19 (.fork 39 27 43))))))))),
    (0xffcfffdf3b082000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [16, 20, 23, 31] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1801009_12700000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1801009_22700000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1801009_2720000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1801009_2780000,
     True.intro⟩

public theorem win_28009_8210004 : Winning 29 0x28009 0x8210004 :=
  nodePacked 26 1 false
    [(0x202e000400040022, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xdfd0fdd9f3d87fd0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x1002200000000, .force 11 7 (.force 41 56 (.force 51 34 (.force 35 19 (.force 38 44 (.force 12 25 (.fork 14 13 50))))))),
    (0x20000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.fork 48 18 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_40640000 : Winning 29 0x28009 0x40640000 :=
  nodePacked 26 1 false
    [(0x6, .force 7 11 (.force 48 37 (.force 51 34 (.force 50 49 (.force 27 39 (.force 25 24 (.fork 38 12 14))))))),
    (0xbff0fbd0bb087ff0, .force 34 51 (.force 1 2 (.force 33 49 (.force 32 35 (.fork 48 16 37))))),
    (0x400f042f00010000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_22b00000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_2b20000,
     True.intro⟩

public theorem win_28009_44240000 : Winning 29 0x28009 0x44240000 :=
  nodePacked 22 1 false
    [(0x6, .force 5 10 (.force 41 60 (.force 7 11 (.force 6 4 (.force 38 54 (.force 35 44 (.fork 51 19 34))))))),
    (0xeeecdddd3b987770, .force 41 60 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 1 2 49))))),
    (0x880, .force 2 1 (.force 10 5 (.force 6 14 (.force 34 51 (.force 38 54 (.fork 42 46 62)))))),
    (0x1113222200000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241009_224a0000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241009_32420000,
     True.intro⟩

public theorem win_28009_80210004 : Winning 29 0x28009 0x80210004 :=
  nodePacked 26 1 false
    [(0x202e000400040022, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xdfd0fdd97bd87fd0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x1022200000000, .force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_80240004 : Winning 29 0x28009 0x80240004 :=
  nodePacked 48 1 false
    [(0xffd0ff0b70d90fd2, .force 26 37 (.force 51 34 (.force 50 49 (.force 27 39 (.force 25 24 (.fork 38 12 14)))))),
    (0x20003007007020, .force 16 32 (.force 7 11 (.force 51 34 (.force 50 49 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))))),
    (0x4008008000000, .force 34 51 (.force 26 37 (.force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 32 16 (.fork 33 35 49))))))))),
    (0x4000000000, .force 16 32 (.force 5 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 41 60 (.force 33 45 (.force 49 1 (.fork 51 34 50))))))))),
    (0xa000000000000, .force 16 32 (.force 5 10 (.force 7 11 (.force 6 4 (.force 37 26 (.force 22 52 (.force 38 54 (.force 36 39 (.fork 12 9 24)))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004600010_80000000800481,
     True.intro⟩

public theorem win_28009_80240800 : Winning 29 0x28009 0x80240800 :=
  nodePacked 26 1 false
    [(0x200000006, .force 48 37 (.force 51 34 (.force 50 49 (.force 27 39 (.force 38 14 (.fork 25 12 24)))))),
    (0xfff0ffd07bd877f0, .force 1 2 (.force 34 51 (.force 33 49 (.force 32 35 (.fork 48 16 37))))),
    (0x8000900010000, .force 37 48 (.force 1 2 (.force 49 33 (.force 13 25 (.fork 5 9 10))))),
    (0x400000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 38 50 (.force 37 48 (.force 39 36 (.force 51 27 (.fork 12 13 25)))))))),
    (0x7002000000000, .force 2 1 (.force 51 34 (.force 19 35 (.force 27 39 (.force 25 24 (.force 22 28 (.force 42 62 (.fork 10 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_80250000 : Winning 29 0x28009 0x80250000 :=
  nodePacked 26 1 false
    [(0x26, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xffd0ddd97bd87fd0, .force 1 2 (.force 49 33 (.force 48 37 (.fork 51 34 50)))),
    (0x2f222600000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_80610000 : Winning 29 0x28009 0x80610000 :=
  nodePacked 26 1 false
    [(0x4003042200040006, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 9 38))))))),
    (0xbffcfbdd7b087ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_32280000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_122a0000,
     True.intro⟩

public theorem win_28009_84240000 : Winning 29 0x28009 0x84240000 :=
  nodePacked 16 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 32 48 (.force 33 49 (.fork 34 35 51)))))))),
    (0xfff0fff03b987ff0, .force 1 2 (.force 32 48 (.force 33 49 (.fork 34 35 51)))),
    (0xf000f00000000, .force 2 1 (.force 10 5 (.force 11 7 (.force 9 8 (.fork 6 12 14)))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38009_84640000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38009_c4240000,
     True.intro⟩

public theorem win_28009_200700000 : Winning 29 0x28009 0x200700000 :=
  nodePacked 23 1 false
    [(0xfff7ff7077057ff6, .force 51 34 (.force 27 39 (.fork 19 31 35))),
    (0x8008d88080000, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_200e00000 : Winning 29 0x28009 0x200e00000 :=
  nodePacked 20 1 false
    [(0x1002, .force 51 34 (.force 7 11 (.force 5 10 (.force 4 6 (.force 39 27 (.force 36 52 (.force 38 37 (.force 40 60 (.force 44 32 (.fork 35 19 41)))))))))),
    (0x4, .force 10 5 (.force 11 7 (.force 8 9 (.force 34 51 (.force 40 60 (.force 24 56 (.force 16 28 (.force 48 32 (.fork 12 4 36))))))))),
    (0x4000040000000010, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x6ee0, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 60 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))))),
    (0xbffffbfdff0d0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_400010050 : Winning 29 0x28009 0x400010050 :=
  nodePacked 63 1 false
    [(0x7f77777377747726, .force 7 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x88888888880880, .force 5 10 (.force 21 42 (.force 37 53 (.force 25 29 (.force 13 49 (.fork 1 2 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_400210002 : Winning 29 0x28009 0x400210002 :=
  nodePacked 41 2 false
    [(0xeeeefdd93b987774, .force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))),
    (0x100000000000880, .force 10 5 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x1011000240440000, .force 11 7 (.force 10 5 (.force 26 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0x2000000000, .force 5 10 (.force 22 60 (.force 7 11 (.force 6 4 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_24800040002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_120800040002,
     True.intro⟩

public theorem win_28009_400210004 : Winning 29 0x28009 0x400210004 :=
  nodePacked 18 1 false
    [(0xeededdd03b987752, .force 11 7 (.force 48 33 (.force 26 37 (.force 22 30 (.fork 41 56 60))))),
    (0x1120222940400000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 33 48 49))))))]
    [5, 7, 11, 26, 31, 33, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_200480042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_200480012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_200480102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_202480002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_210480002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_600480002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61009_8000200480002,
     True.intro⟩

public theorem win_28009_400210020 : Winning 29 0x28009 0x400210020 :=
  nodePacked 37 1 false
    [(0x6000080040006, .force 26 48 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 33))))),
    (0xfff8ffd97bd87fd0, .force 1 2 (.force 33 49 (.fork 48 18 26))),
    (0x1000200000000, .force 2 1 (.force 7 11 (.force 22 52 (.force 62 42 (.force 60 41 (.force 61 63 (.force 45 30 (.force 13 29 (.force 12 14 (.force 25 49 (.fork 28 19 44)))))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202001009_24800040200,
     True.intro⟩

public theorem win_28009_400210040 : Winning 29 0x28009 0x400210040 :=
  nodePacked 26 1 false
    [(0x6000000044406, .force 37 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xfff8ffd9fbd83bb0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x2200000000, .force 11 7 (.force 2 1 (.force 41 56 (.force 22 60 (.force 42 62 (.fork 10 5 58)))))),
    (0x1000000000000, .force 7 11 (.force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_400210080 : Winning 29 0x28009 0x400210080 :=
  nodePacked 26 1 false
    [(0x4000000040006, .force 10 5 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 43 23 (.force 41 40 (.force 11 56 (.force 39 35 (.force 33 45 (.fork 27 51 59))))))))))),
    (0xfff8ffd9fbd87f70, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x3000200000000, .force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x2000000000, .force 1 2 (.force 5 10 (.force 33 49 (.force 18 48 (.force 22 30 (.force 41 60 (.force 9 13 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_400210200 : Winning 29 0x28009 0x400210200 :=
  nodePacked 26 1 false
    [(0x6000000000006, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))),
    (0xfff8ffd9fbd87df0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x1000200040000, .force 11 7 (.force 10 5 (.force 42 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))),
    (0x2000000000, .force 11 7 (.force 2 1 (.force 41 56 (.force 22 60 (.force 42 62 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_400210400 : Winning 29 0x28009 0x400210400 :=
  nodePacked 26 1 false
    [(0x6000000044046, .force 11 7 (.force 41 56 (.force 60 22 (.force 37 48 (.fork 45 30 33))))),
    (0xfff8ffd9fbd83bb0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x2200000000, .force 2 1 (.force 11 7 (.force 41 56 (.force 22 60 (.force 42 62 (.force 43 40 (.force 27 59 (.force 24 25 (.force 39 51 (.force 63 23 (.fork 47 31 35))))))))))),
    (0x1000000000000, .force 11 7 (.force 1 2 (.force 33 49 (.force 41 56 (.force 45 37 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_400210800 : Winning 29 0x28009 0x400210800 :=
  nodePacked 26 1 false
    [(0x4000000040006, .force 10 5 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 43 23 (.force 35 39 (.force 41 40 (.force 44 38 (.fork 45 33 46)))))))))),
    (0xfff8ffd9fbd877f0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x3000200000000, .force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x2000000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 22 30 (.force 41 60 (.force 5 10 (.force 9 13 (.force 25 57 (.force 27 24 (.force 51 39 (.fork 12 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_404210000 : Winning 29 0x28009 0x404210000 :=
  nodePacked 31 1 false
    [(0x7f77777373547776, .force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))),
    (0x80, .force 1 2 (.force 5 10 (.force 13 9 (.force 14 12 (.force 63 47 (.force 23 43 (.force 19 27 (.force 49 33 (.force 25 37 (.force 22 28 (.force 60 41 (.force 45 30 (.fork 61 29 62))))))))))))),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 7 4 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x8088888808880000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_480210000 : Winning 29 0x28009 0x480210000 :=
  nodePacked 26 1 false
    [(0x6, .force 11 7 (.force 41 56 (.force 60 22 (.force 37 48 (.fork 45 30 33))))),
    (0xfff8ffd97bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x7002200040000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_600201000 : Winning 29 0x28009 0x600201000 :=
  nodePacked 26 1 false
    [(0xeeeaddc0ba996772, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1000000000400004, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 58 (.force 25 59 (.force 24 27 (.fork 56 40 41))))))),
    (0x111001001000880, .force 10 5 (.force 42 58 (.force 2 1 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x4220040040000, .force 7 11 (.force 10 5 (.force 42 58 (.force 37 48 (.force 22 52 (.fork 2 1 62)))))),
    (0x2000000000, .force 11 7 (.force 2 1 (.force 41 56 (.force 22 60 (.force 18 30 (.force 42 62 (.fork 10 5 58)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_111002008000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_11102008000,
     True.intro⟩

public theorem win_28009_800210004 : Winning 29 0x28009 0x800210004 :=
  nodePacked 26 1 false
    [(0x202e000400040022, .force 11 7 (.force 37 48 (.force 41 56 (.force 60 22 (.fork 45 30 33))))),
    (0xdfd0fdd1fbd87fd0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x200000000, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1022000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 9 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_4200200010 : Winning 29 0x28009 0x4200200010 :=
  nodePacked 55 1 false
    [(0x7777333177557fe6, .force 51 34 (.force 35 19 (.force 63 59 (.force 39 27 (.fork 43 23 47))))),
    (0x8808cc8c88880000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000210004 : Winning 29 0x28009 0x8000210004 :=
  nodePacked 26 1 false
    [(0x202e005400040022, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xdfd0fd09fbd87fd0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x1002200000000, .force 11 7 (.force 41 56 (.force 51 34 (.force 35 19 (.force 38 44 (.force 12 25 (.fork 14 13 50))))))),
    (0x20000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.fork 48 18 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_10004210000 : Winning 29 0x28009 0x10004210000 :=
  nodePacked 31 1 false
    [(0xfff7fe7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_10080210000 : Winning 29 0x28009 0x10080210000 :=
  nodePacked 26 1 false
    [(0x3002200040006, .force 51 34 (.force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0xfffcfedd7bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_70000010000 : Winning 29 0x28009 0x70000010000 :=
  nodePacked 43 1 false
    [(0xfff73033f7f47ff6, .force 51 34 (.force 35 19 (.fork 39 27 47))),
    (0x8c0cc08080000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_70000040000 : Winning 29 0x28009 0x70000040000 :=
  nodePacked 43 1 false
    [(0x7ff7603377717ff6, .force 63 23 (.force 47 31 (.force 39 35 (.fork 51 27 34)))),
    (0x800890cc88880000, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
