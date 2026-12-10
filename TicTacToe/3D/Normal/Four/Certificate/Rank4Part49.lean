module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208048_c01010 : Winning 29 0x208048 0xc01010 :=
  nodePacked 0 1 false
    [(0x4006, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xffffffffff1f2b80, .force 2 1 (.fork 10 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_c01020 : Winning 29 0x208048 0xc01020 :=
  nodePacked 26 0 false
    [(0x420000100000511, .force 31 16 (.force 11 7 (.force 63 47 (.force 41 56 (.force 61 1 (.force 60 62 (.force 45 30 (.fork 37 33 48)))))))),
    (0x7bde7bde7b1e6a86, .force 31 16 (.force 63 47 (.force 42 0 (.force 58 10 (.fork 48 37 53))))),
    (0x8001800080010000, .force 11 7 (.force 41 56 (.force 1 61 (.force 2 0 (.force 10 14 (.force 8 9 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))))),
    (0x40000000000, .force 31 16 (.force 11 7 (.force 63 47 (.force 37 48 (.force 41 56 (.force 61 1 (.force 45 33 (.fork 60 30 62))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_611008_1000000014000011,
     True.intro⟩

public theorem win_208048_c01080 : Winning 29 0x208048 0xc01080 :=
  nodePacked 37 0 false
    [(0x7f5e7b4e7a1e6b16, .force 26 48 (.force 31 16 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x20000000000020, .force 26 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 2 1 (.force 14 10 (.force 38 50 (.force 55 4 (.force 51 59 (.fork 39 27 36)))))))))),
    (0x1001010400, .force 53 5 (.force 48 26 (.force 63 58 (.force 42 0 (.fork 47 31 32))))),
    (0x8001800184000000, .force 5 53 (.force 0 10 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))))]
    [0, 39, 42, 55] (by decide +kernel)
    ⟨moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004218018_1004080400023)),
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_202200009_1020000000222,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_202200009_1024000000202,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_202200009_1020000002202,
     True.intro⟩

public theorem win_208048_c01100 : Winning 29 0x208048 0xc01100 :=
  nodePacked 0 1 false
    [(0xffffffffff1f6006, .force 5 10 (.fork 7 4 11)),
    (0xeb0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_c01400 : Winning 29 0x208048 0xc01400 :=
  nodePacked 37 0 false
    [(0xffdfffdfff1f6307, .force 5 53 (.fork 7 4 11)),
    (0x20000000000030, .force 11 7 (.force 26 48 (.force 31 16 (.force 63 47 (.force 41 56 (.force 1 61 (.fork 0 2 42))))))),
    (0x880, .force 53 5 (.force 48 26 (.force 63 58 (.force 42 0 (.fork 47 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_c01800 : Winning 29 0x208048 0xc01800 :=
  nodePacked 0 1 false
    [(0x4006, .force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xffffffffff1f2390, .force 2 1 (.fork 10 5 14)),
    (0x420, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_22000021 : Winning 29 0x208048 0x22000021 :=
  nodePacked 22 1 false
    [(0xff3fff3fdd0f6606, .force 7 11 (.force 38 54 (.force 55 4 (.fork 23 20 39)))),
    (0xc000c000901110, .force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x880, .force 23 20 (.force 38 54 (.force 55 4 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 51 39 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_22000081 : Winning 29 0x208048 0x22000081 :=
  nodePacked 22 1 false
    [(0x6002242000007726, .force 23 20 (.force 38 54 (.force 63 43 (.force 31 47 (.force 19 27 (.force 35 51 (.fork 41 44 60))))))),
    (0xdfdd0dfdd0f0010, .force 12 9 (.force 14 13 (.force 2 10 (.force 23 20 (.force 43 63 (.force 42 62 (.fork 41 40 60))))))),
    (0x9000090000900800, .force 12 9 (.force 14 13 (.force 10 2 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37))))))),
    (0x200020000000000, .force 9 12 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_22000801 : Winning 29 0x208048 0x22000801 :=
  nodePacked 22 1 false
    [(0xff0fff8fdd0f7706, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb0001000900090, .force 12 9 (.force 14 13 (.force 38 54 (.force 26 50 (.force 30 18 (.fork 60 41 45)))))),
    (0x40006000000020, .force 12 9 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_22020020 : Winning 29 0x208048 0x22020020 :=
  nodePacked 63 0 false
    [(0xc02040204007707, .force 7 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x73fdfbfdd9dd0890, .force 0 42 (.force 2 1 (.force 14 10 (.fork 12 9 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_40000c01000 : Winning 29 0x208048 0x40000c01000 :=
  nodePacked 37 0 false
    [(0xbfdffbdfff1f6703, .force 7 11 (.fork 5 4 53)),
    (0x20000000000030, .force 11 7 (.force 26 48 (.force 31 16 (.force 63 47 (.force 41 56 (.force 45 33 (.force 61 1 (.fork 60 30 62)))))))),
    (0x800, .force 5 53 (.force 10 0 (.force 4 7 (.force 38 55 (.force 39 36 (.force 27 51 (.force 26 48 (.force 24 25 (.fork 14 2 50)))))))))]
    [2, 7, 62] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_202200009_1024800000200,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_202200009_1024000000202,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_202200009_1124000000200,
     True.intro⟩

public theorem win_208048_8000040000000021 : Winning 29 0x208048 0x8000040000000021 :=
  nodePacked 22 1 false
    [(0x7f3ffb3fff0f6606, .force 7 11 (.force 38 54 (.force 55 4 (.fork 23 20 39)))),
    (0xc000c000901110, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x880, .force 12 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_8000040000000081 : Winning 29 0x208048 0x8000040000000081 :=
  nodePacked 22 1 false
    [(0x65b7e9b7fd976c36, .force 12 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x1a08120802080100, .force 38 54 (.force 55 4 (.force 12 9 (.force 14 13 (.force 26 50 (.force 18 30 (.fork 48 33 37))))))),
    (0x40004000001200, .force 23 20 (.force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208048_8000040000000801 : Winning 29 0x208048 0x8000040000000801 :=
  nodePacked 22 1 false
    [(0x7707fb8fff0f7706, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x8b00030009000b0, .force 60 41 (.force 12 9 (.force 28 44 (.force 38 54 (.fork 25 19 51))))),
    (0x48004000000000, .force 9 12 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 7 52 (.fork 5 4 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002000000018 : Winning 29 0x208081 0x1002000000018 :=
  nodePacked 51 1 false
    [(0x7776fb5d77537f66, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x80008008880000, .force 5 10 (.force 17 34 (.force 29 25 (.force 63 42 (.force 46 12 (.force 47 31 (.force 45 44 (.force 60 30 (.fork 61 13 62))))))))),
    (0x8800000080000000, .force 5 10 (.force 39 27 (.force 23 55 (.force 20 22 (.force 17 34 (.force 60 40 (.force 25 29 (.force 12 38 (.force 13 14 (.force 9 1 (.fork 57 41 54))))))))))),
    (0x40000000000, .force 39 27 (.force 23 55 (.force 20 22 (.force 17 34 (.force 29 25 (.force 60 40 (.force 30 45 (.force 28 31 (.force 12 44 (.force 46 63 (.fork 14 13 62)))))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_4218040,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_84208040,
     True.intro⟩

public theorem win_208081_1002000000804 : Winning 29 0x208081 0x1002000000804 :=
  nodePacked 12 1 false
    [(0xfffeffdfffdf600a, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002000000810 : Winning 29 0x208081 0x1002000000810 :=
  nodePacked 60 1 false
    [(0x4200b0000d0000e, .force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.fork 61 13 62)))))),
    (0x2bdef0dfff0f7760, .force 42 63 (.force 20 40 (.force 22 23 (.force 2 62 (.fork 3 1 41))))),
    (0xc000040000000000, .force 5 10 (.force 20 40 (.force 22 23 (.force 30 45 (.force 26 18 (.force 31 16 (.force 28 29 (.force 12 44 (.force 13 14 (.force 9 1 (.fork 3 6 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002000000820 : Winning 29 0x208081 0x1002000000820 :=
  nodePacked 51 1 false
    [(0x7776f35f7757775e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x88088880000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880040000000000, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 31 16 (.force 19 23 (.force 3 35 (.force 1 2 (.force 41 61 (.fork 22 28 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002000000840 : Winning 29 0x208081 0x1002000000840 :=
  nodePacked 51 1 false
    [(0x7776735ef75f773e, .force 39 27 (.force 63 42 (.fork 55 23 59))),
    (0x800888108800000, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8000040000000000, .force 39 27 (.force 55 23 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002000000900 : Winning 29 0x208081 0x1002000000900 :=
  nodePacked 4 1 false
    [(0xfffeffdfffdf700e, .fork 5 6 10),
    (0x60, .force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))),
    (0x200, .force 10 5 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208091_1002000000d00,
     True.intro⟩

public theorem win_208081_1002000000a00 : Winning 29 0x208081 0x1002000000a00 :=
  nodePacked 4 1 false
    [(0xfffeffdfffdf700e, .fork 5 6 10),
    (0x420, .force 8 12 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x140, .force 10 5 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002000000c00 : Winning 29 0x208081 0x1002000000c00 :=
  nodePacked 4 1 false
    [(0x7776f31f7757706e, .force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))),
    (0x200, .force 8 12 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x8808008088080000, .force 6 5 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.fork 12 8 9))))))),
    (0x80084000800000, .force 6 5 (.force 63 42 (.force 47 31 (.force 12 8 (.force 9 3 (.force 14 13 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))))),
    (0x40000000000, .force 6 5 (.force 12 8 (.force 9 3 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 41 57 (.fork 61 1 45)))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208091_1002000000d00,
     True.intro⟩

public theorem win_208081_1002000004800 : Winning 29 0x208081 0x1002000004800 :=
  nodePacked 51 1 false
    [(0x7776f35f7757377e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x8000c8088880000, .force 17 34 (.force 25 29 (.force 38 12 (.force 4 55 (.fork 5 6 10))))),
    (0x8080000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 5 6 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1002002002000 : Winning 29 0x208081 0x1002002002000 :=
  nodePacked 49 1 false
    [(0x70002b003018080a, .force 63 42 (.force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.fork 51 27 59)))))),
    (0x400004, .force 3 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0xffcd0dfcd875770, .force 3 11 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x8000040000000000, .force 5 10 (.force 3 11 (.force 1 2 (.force 17 33 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1006000000800 : Winning 29 0x208081 0x1006000000800 :=
  nodePacked 39 1 false
    [(0x7776f31f7757777e, .force 51 27 (.force 55 23 (.fork 63 42 59))),
    (0x808000008080000, .force 23 55 (.force 63 42 (.force 47 31 (.fork 43 3 35)))),
    (0x80000080800000, .force 5 10 (.force 4 6 (.force 8 12 (.force 51 27 (.force 17 34 (.force 25 29 (.fork 42 59 63))))))),
    (0xc0000000000, .force 10 5 (.force 23 55 (.force 27 51 (.force 31 19 (.force 16 26 (.force 20 22 (.force 28 24 (.force 30 29 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 23 55 (.force 22 20 (.force 51 27 (.force 17 34 (.force 25 29 (.force 19 28 (.force 3 35 (.force 1 2 (.fork 41 60 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_100b000000000 : Winning 29 0x208081 0x100b000000000 :=
  nodePacked 38 1 false
    [(0xff7eff0ffedf6b0e, .force 5 10 (.fork 4 6 55)),
    (0x80000000000470, .force 42 63 (.force 3 11 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401018_800d000008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401018_800d008000000,
     True.intro⟩

public theorem win_208081_100e000000000 : Winning 29 0x208081 0x100e000000000 :=
  nodePacked 36 1 false
    [(0x80a, .force 5 10 (.force 63 42 (.force 47 31 (.force 4 6 (.force 20 52 (.force 60 40 (.force 45 30 (.force 46 44 (.fork 12 8 29))))))))),
    (0x4, .force 42 63 (.force 10 5 (.force 11 3 (.force 8 9 (.force 59 25 (.force 43 27 (.force 41 40 (.fork 26 56 58)))))))),
    (0x3770, .force 42 63 (.force 3 11 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffeff0fffdf4000, .force 5 10 (.force 6 4 (.force 3 11 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1022200000000 : Winning 29 0x208081 0x1022200000000 :=
  nodePacked 45 1 false
    [(0x3776, .force 3 11 (.force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0x100000004000800, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0xfefeddddfbdf4000, .force 3 11 (.force 5 10 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001808_1000222000008000,
     True.intro⟩

public theorem win_208081_1042000000800 : Winning 29 0x208081 0x1042000000800 :=
  nodePacked 4 1 false
    [(0xfffe7bdeffdf730e, .fork 5 6 10),
    (0x60, .force 12 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63))))))))),
    (0x400, .force 6 5 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208091_1042100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208091_1842000000800,
     True.intro⟩

public theorem win_208081_1042100000000 : Winning 29 0x208081 0x1042100000000 :=
  nodePacked 47 1 false
    [(0x80a, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 31 59)))))),
    (0x4, .force 63 31 (.force 3 11 (.force 23 43 (.force 55 39 (.force 5 10 (.fork 4 6 38)))))),
    (0x400001005003670, .force 63 31 (.force 3 11 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0xfbfe7bcefadf4100, .force 5 10 (.force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1222000000000 : Winning 29 0x208081 0x1222000000000 :=
  nodePacked 33 1 false
    [(0x100000004003b0a, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0x474, .force 3 11 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 51 17 19))))))),
    (0xfefeddddfbdf4000, .force 3 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_3002000002000 : Winning 29 0x208081 0x3002000002000 :=
  nodePacked 25 1 false
    [(0xff70ff9ffddf0a0a, .force 5 10 (.force 4 6 (.force 38 55 (.fork 12 8 51)))),
    (0x80004000005574, .force 3 11 (.force 29 17 (.force 63 42 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 31 30 47)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605008_888004000000010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605008_8088004000000010,
     True.intro⟩

public theorem win_208081_3002002000000 : Winning 29 0x208081 0x3002002000000 :=
  nodePacked 13 1 false
    [(0xe2e, .force 63 42 (.force 12 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0xfff0ffdffddf5150, .force 3 11 (.force 1 2 (.fork 5 9 10)))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a081_7002002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a081_b002002000000,
     True.intro⟩

public theorem win_208081_7002000000000 : Winning 29 0x208081 0x7002000000000 :=
  nodePacked 51 1 false
    [(0x7770fb5f75575f7e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x8880048088880000, .force 5 10 (.force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13)))))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_800d008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_800000d008000,
     True.intro⟩

public theorem win_208081_9002000000800 : Winning 29 0x208081 0x9002000000800 :=
  nodePacked 12 1 false
    [(0xfff0ffdfffdf600e, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 14 13 (.force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.fork 30 60 62))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_b002000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_d002000000800,
     True.intro⟩

public theorem win_208081_b000000100000 : Winning 29 0x208081 0xb000000100000 :=
  nodePacked 50 1 false
    [(0x2003a0e, .force 63 42 (.force 31 47 (.force 26 16 (.force 38 14 (.force 4 55 (.fork 5 6 10)))))),
    (0x2000004470, .force 3 11 (.force 2 1 (.force 18 34 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 30 26 45))))))),
    (0xfff0ffdffdcf0100, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_b002000000000 : Winning 29 0x208081 0xb002000000000 :=
  nodePacked 50 1 false
    [(0xa0a, .force 5 10 (.force 4 6 (.force 38 55 (.force 14 26 (.fork 12 8 13))))),
    (0x4, .force 63 42 (.force 3 11 (.force 23 43 (.force 55 39 (.force 5 10 (.fork 4 6 38)))))),
    (0x1570, .force 63 42 (.force 3 11 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0xfff0ffdffddf4000, .force 3 11 (.force 5 10 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202501000_1000222040000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202501000_1000222000008000,
     True.intro⟩

public theorem win_208081_d000000100000 : Winning 29 0x208081 0xd000000100000 :=
  nodePacked 49 1 false
    [(0x400040a0a, .force 5 10 (.force 4 6 (.force 37 53 (.force 13 25 (.fork 12 8 14))))),
    (0x4004, .force 5 10 (.force 6 4 (.force 3 11 (.force 9 12 (.force 13 1 (.fork 37 25 53)))))),
    (0x3470, .force 63 42 (.force 3 11 (.force 1 2 (.force 33 17 (.force 41 61 (.force 22 60 (.fork 37 45 52))))))),
    (0xfff0fffbffcb0100, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_d002000000000 : Winning 29 0x208081 0xd002000000000 :=
  nodePacked 49 1 false
    [(0x6, .force 63 42 (.force 5 10 (.force 3 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x8, .force 5 10 (.force 63 42 (.force 47 31 (.force 4 6 (.force 12 8 (.force 14 13 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))))),
    (0x400047670, .force 42 63 (.force 3 11 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff0ffdbffdb0100, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_205200001_1222008000000,
     True.intro⟩

public theorem win_208081_10000007000000 : Winning 29 0x208081 0x10000007000000 :=
  nodePacked 27 1 false
    [(0x73677b5e60177a7e, .force 63 42 (.force 31 47 (.force 23 19 (.fork 39 51 55)))),
    (0x400000000000500, .force 3 11 (.force 39 51 (.force 23 55 (.force 31 19 (.fork 63 42 43))))),
    (0x888880a190c80000, .force 3 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 3 11 (.force 39 51 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000000e000000 : Winning 29 0x208081 0x1000000e000000 :=
  nodePacked 24 1 false
    [(0x79000b0080d8080e, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 12 36 (.fork 4 6 8))))))),
    (0x6eff0ff70077770, .force 42 63 (.force 3 11 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000040000000000, .force 10 5 (.force 11 3 (.force 8 9 (.force 12 4 (.force 40 56 (.force 20 60 (.force 48 36 (.fork 16 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_10002002002000 : Winning 29 0x208081 0x10002002002000 :=
  nodePacked 49 1 false
    [(0x30002b003010080a, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0x480004, .force 5 10 (.force 3 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x4fedd0dfcd875770, .force 42 63 (.force 3 11 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))),
    (0x8000040000000000, .force 3 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 48 50 (.force 33 18 (.fork 17 1 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_12002002000000 : Winning 29 0x208081 0x12002002000000 :=
  nodePacked 13 1 false
    [(0xe2e, .force 63 42 (.force 12 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0xffedffdffddf5150, .force 3 11 (.force 1 2 (.fork 5 9 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_20004002001000 : Winning 29 0x208081 0x20004002001000 :=
  nodePacked 51 1 false
    [(0x7757bb3bf05f6e7e, .force 39 27 (.force 63 42 (.fork 55 23 59))),
    (0x800440400000100, .force 3 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x808000800d800000, .force 5 10 (.force 17 34 (.force 3 11 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_28004002000000 : Winning 29 0x208081 0x28004002000000 :=
  nodePacked 12 1 false
    [(0xffd7ffbffddf6a0e, .force 5 10 (.fork 4 6 8)),
    (0x570, .force 3 11 (.force 1 2 (.force 14 13 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_81002000000800 : Winning 29 0x208081 0x81002000000800 :=
  nodePacked 12 1 false
    [(0xff7effdfffdf600e, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 14 13 (.force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.fork 30 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_111000002000000 : Winning 29 0x208081 0x111000002000000 :=
  nodePacked 60 1 false
    [(0xeeeefcfffc0f7676, .force 20 40 (.force 22 23 (.fork 3 11 41))),
    (0x30001d00908, .force 5 10 (.force 4 6 (.force 38 55 (.force 45 30 (.force 42 63 (.force 46 34 (.force 47 44 (.fork 37 32 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_111002000000000 : Winning 29 0x208081 0x111002000000000 :=
  nodePacked 60 1 false
    [(0x200002000000080e, .force 5 10 (.force 20 40 (.force 23 22 (.force 55 39 (.fork 4 6 38))))),
    (0xceeefddfff9f7770, .force 3 11 (.force 41 22 (.fork 1 2 61))),
    (0x400000, .force 5 10 (.force 6 4 (.force 3 11 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_801002000000800 : Winning 29 0x208081 0x801002000000800 :=
  nodePacked 51 1 false
    [(0xf776f79ff5df200a, .force 5 10 (.force 4 6 (.force 38 55 (.fork 12 8 25)))),
    (0x4000004674, .force 63 42 (.force 47 31 (.force 39 27 (.force 43 35 (.fork 23 3 55))))),
    (0x80080000000100, .force 27 39 (.force 17 34 (.force 10 5 (.force 25 29 (.force 26 24 (.fork 42 58 63)))))),
    (0x2001000, .force 5 10 (.force 4 6 (.force 55 38 (.fork 39 23 27))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_222000004008000,
     True.intro⟩

public theorem win_208081_1000000000000418 : Winning 29 0x208081 0x1000000000000418 :=
  nodePacked 22 1 false
    [(0x6bee7bde7b9e7b66, .force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 52)))),
    (0x1002100010000, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47))))),
    (0x400840084000000, .force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.force 38 12 (.fork 37 36 52))))))),
    (0x10000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.force 28 29 (.force 19 25 (.fork 23 20 27))))))),
    (0x8000000000000000, .force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 37 49 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000000004000410 : Winning 29 0x208081 0x1000000004000410 :=
  nodePacked 51 1 false
    [(0x6377fb7f70577b6e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x400000000080000, .force 42 63 (.force 27 39 (.force 17 34 (.force 11 3 (.force 25 29 (.fork 59 8 43)))))),
    (0x888000808b800000, .force 3 11 (.force 19 35 (.force 1 2 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_1011040000000040,
     True.intro⟩

public theorem win_208081_1000001000100010 : Winning 29 0x208081 0x1000001000100010 :=
  nodePacked 52 1 false
    [(0xefcfffcfff8f7b4e, .force 5 10 (.fork 37 22 53)),
    (0x20002000400420, .force 3 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000002000000018 : Winning 29 0x208081 0x1000002000000018 :=
  nodePacked 23 1 false
    [(0x6d37795677177f66, .force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47)))),
    (0x80080000, .force 10 5 (.force 22 20 (.force 39 55 (.force 42 63 (.force 26 58 (.force 18 30 (.force 51 27 (.force 34 17 (.fork 2 50 62))))))))),
    (0x8000000, .force 22 20 (.force 55 39 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 47))))))))),
    (0x2c8808900000000, .force 10 5 (.force 22 20 (.force 42 63 (.force 26 58 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))))),
    (0x20000000000, .force 22 20 (.force 55 39 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))),
    (0x40000000000, .force 10 5 (.force 22 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.force 38 12 (.force 6 54 (.force 14 2 (.force 26 50 (.force 18 30 (.fork 19 16 28)))))))))))),
    (0x8000000000000000, .force 5 10 (.force 22 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 1 9 (.force 19 28 (.force 16 18 (.force 49 33 (.fork 48 32 50)))))))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501018_8000004000200081,
     True.intro⟩

public theorem win_208081_1000002000000048 : Winning 29 0x208081 0x1000002000000048 :=
  nodePacked 12 1 false
    [(0x6737f11f77176e26, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x80000000000110, .force 10 5 (.force 14 13 (.force 42 63 (.force 26 58 (.force 38 50 (.force 34 46 (.fork 51 17 25))))))),
    (0x848088088880000, .force 4 8 (.force 10 5 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x4000000000, .force 42 63 (.force 10 5 (.force 8 4 (.force 11 9 (.force 25 59 (.force 26 58 (.force 24 27 (.fork 56 40 41)))))))),
    (0x40000000000, .force 4 8 (.force 5 10 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0x8000000000000000, .force 4 8 (.force 10 5 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.force 34 46 (.fork 51 17 25))))))))]
    [22, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1000002000400048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1000022000000048,
     True.intro⟩

public theorem win_208081_1000002000000810 : Winning 29 0x208081 0x1000002000000810 :=
  nodePacked 51 1 false
    [(0x6777f35f7757776e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x880088088880000, .force 34 17 (.force 10 5 (.force 42 63 (.force 38 46 (.force 12 25 (.force 26 58 (.fork 14 13 50))))))),
    (0x40000000000, .force 5 10 (.force 17 34 (.force 25 29 (.force 38 12 (.force 27 39 (.force 26 24 (.force 50 14 (.force 48 49 (.fork 16 31 32))))))))),
    (0x8000000000000000, .force 5 10 (.force 17 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 16 31 (.force 48 32 (.force 50 49 (.fork 38 12 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000002000000840 : Winning 29 0x208081 0x1000002000000840 :=
  nodePacked 51 1 false
    [(0x6777735ef75f773e, .force 39 27 (.force 63 42 (.fork 55 23 59))),
    (0x800888108800000, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8000040000000000, .force 39 27 (.force 55 23 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000002002002000 : Winning 29 0x208081 0x1000002002002000 :=
  nodePacked 49 1 false
    [(0x6535701e75574676, .force 3 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x2008b0100000908, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0x8c800c000801000, .force 3 11 (.force 1 2 (.force 33 17 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))))),
    (0x88080000, .force 5 10 (.force 4 6 (.force 3 11 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0x8000040000000000, .force 5 10 (.force 4 6 (.force 3 11 (.force 2 1 (.force 55 38 (.force 39 23 (.force 51 27 (.force 50 48 (.fork 34 17 18)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000002004000400 : Winning 29 0x208081 0x1000002004000400 :=
  nodePacked 51 1 false
    [(0x6377fb5f70577b7e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x480008089880000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800000002000000, .force 3 11 (.force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_1011040000008000,
     True.intro⟩

public theorem win_208081_1000006000000008 : Winning 29 0x208081 0x1000006000000008 :=
  nodePacked 41 1 false
    [(0x4000000007056, .force 10 5 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x4000800, .force 5 10 (.force 4 6 (.force 1 61 (.force 8 12 (.force 9 13 (.force 25 57 (.fork 42 59 63))))))),
    (0xffbfd0ffbdf0000, .force 1 61 (.force 5 10 (.force 13 9 (.force 12 14 (.fork 4 6 8))))),
    (0x4000000000000000, .force 5 10 (.force 63 42 (.force 1 61 (.force 13 9 (.force 12 14 (.fork 4 6 8))))))]
    [5, 8, 9, 10, 36, 39, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_1044000008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_1044000008002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_1044000008020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_1044000008200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_1044400008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_1444000008000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405008_11044000008000,
     moveForcesPacked 61 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08401_8040004200028),
     True.intro⟩

public theorem win_208081_1000006000000800 : Winning 29 0x208081 0x1000006000000800 :=
  nodePacked 3 1 false
    [(0x2776, .force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x1000, .force 2 1 (.force 10 5 (.force 6 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 62))))))))),
    (0xefffff0fffdf4000, .force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208089_1000007000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208089_100000e000000800,
     True.intro⟩

public theorem win_208081_1000007000000000 : Winning 29 0x208081 0x1000007000000000 :=
  nodePacked 39 1 false
    [(0x6777fb0f77577f7e, .force 51 27 (.force 55 23 (.fork 63 42 59))),
    (0x8888040088880000, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_100000e000000000 : Winning 29 0x208081 0x100000e000000000 :=
  nodePacked 36 1 false
    [(0x3302, .force 3 11 (.force 63 42 (.force 23 43 (.force 20 22 (.force 4 52 (.fork 5 6 10)))))),
    (0x44, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.force 48 32 (.force 12 24 (.force 8 4 (.fork 11 3 9)))))))),
    (0x8, .force 5 10 (.force 4 6 (.force 12 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))))),
    (0x10, .force 10 5 (.force 3 11 (.force 2 1 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 62))))))))),
    (0x20, .force 63 42 (.force 47 31 (.force 3 11 (.force 23 43 (.force 20 22 (.force 4 52 (.force 12 8 (.force 46 29 (.force 44 45 (.force 48 24 (.fork 32 16 40))))))))))),
    (0x400, .force 3 11 (.force 63 42 (.force 23 43 (.force 20 22 (.force 4 52 (.force 6 5 (.fork 12 8 9))))))),
    (0x800, .force 5 10 (.force 4 6 (.force 8 12 (.force 20 52 (.force 22 23 (.force 42 63 (.force 25 59 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))))))),
    (0xefffff0fffdf4000, .force 5 10 (.force 6 4 (.force 3 11 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1000022000000004 : Winning 29 0x208081 0x1000022000000004 :=
  nodePacked 22 1 false
    [(0x6effd1ddfb0f7772, .force 3 11 (.force 23 20 (.fork 63 42 43))),
    (0x81000c0004000808, .force 5 10 (.force 23 20 (.force 55 39 (.fork 4 6 38)))),
    (0x900000, .force 3 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601018_8000044400000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601018_8000444000000002,
     True.intro⟩

public theorem win_208081_1000022000000008 : Winning 29 0x208081 0x1000022000000008 :=
  nodePacked 22 1 false
    [(0xef7fdd0dff0f7b06, .force 5 10 (.force 23 20 (.force 55 39 (.fork 4 6 38)))),
    (0x5000000470, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47))))),
    (0x80008000900000, .force 63 42 (.force 5 10 (.force 4 6 (.force 12 8 (.force 14 13 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601018_8000044400000001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601018_8000444000000001,
     True.intro⟩

end TicTacToe.Qubic
