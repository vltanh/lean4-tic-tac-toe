module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10c14608004_10480000401a0009 : Winning 24 0x10c14608004 0x10480000401a0009 :=
  nodePacked 57 1 false
    [(0x9b3a0b323043ff2, .force 16 31 (.force 42 62 (.force 41 43 (.fork 38 44 46)))),
    (0xe404440000004000, .force 32 33 (.force 44 36 (.force 41 38 (.force 25 9 (.force 24 27 (.fork 56 8 11)))))),
    (0x1a4088810000, .force 18 50 (.force 32 33 (.force 42 62 (.force 58 10 (.fork 37 47 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c14608004_12080000401a0009 : Winning 24 0x10c14608004 0x12080000401a0009 :=
  nodePacked 54 1 false
    [(0xadb7bab323046db2, .force 16 31 (.force 38 6 (.fork 42 46 62))),
    (0x4000444088801240, .force 37 48 (.force 52 7 (.fork 53 5 55))),
    (0x10000, .force 18 50 (.force 38 6 (.fork 42 46 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802401811_100124005200102 : Winning 24 0x11802401811 0x100124005200102 :=
  nodePacked 61 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000000000, .force 19 28 (.force 3 51 (.force 6 9 (.fork 7 5 15))))]
    [14, 16, 20, 31, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080822a1400_1208000078008021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080822a1400_1008000078108021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080822a1400_1008000078018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080822a1400_1008010078008021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080822a1400_1048000078008021,
     True.intro⟩

public theorem win_11802401811_100124005204100 : Winning 24 0x11802401811 0x100124005204100 :=
  nodePacked 50 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000000000, .force 19 28 (.force 3 51 (.force 6 9 (.fork 7 5 15))))]
    [1, 16, 20, 31, 61] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022081_120420024d0100,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022081_120420024d0004,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022081_120424024d0000,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022081_40120420024d0000,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022081_8120420024d0000,
     True.intro⟩

public theorem win_11802401811_100124005210100 : Winning 24 0x11802401811 0x100124005210100 :=
  nodePacked 31 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x100000, .force 28 19 (.force 29 30 (.force 63 46 (.force 47 15 (.force 43 39 (.force 3 23 (.force 6 9 (.force 7 5 (.force 37 52 (.force 42 32 (.fork 2 1 62))))))))))),
    (0x10000000000000, .force 28 19 (.force 30 29 (.force 60 20 (.force 15 45 (.force 5 10 (.fork 7 3 6)))))),
    (0x1000000000000000, .force 28 19 (.force 52 20 (.force 7 37 (.force 5 6 (.fork 15 3 10)))))]
    [1, 14, 50, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882401811_100124005210102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882401811_100124005214100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882401811_104124005210100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882401811_2100124005210100,
     True.intro⟩

public theorem win_11802401811_100124005300100 : Winning 24 0x11802401811 0x100124005300100 :=
  nodePacked 16 1 false
    [(0xdef3eca7e8862404, .force 19 28 (.force 3 51 (.force 6 9 (.fork 7 5 15)))),
    (0x82e8, .force 19 28 (.force 17 18 (.force 34 51 (.fork 32 33 48)))),
    (0x10000000, .force 32 48 (.force 34 33 (.force 51 17 (.force 3 19 (.force 6 9 (.fork 7 5 15)))))),
    (0x8000000000000, .force 19 28 (.force 18 17 (.force 48 32 (.force 3 33 (.force 1 2 (.force 6 9 (.fork 7 5 15)))))))]
    [1, 14, 19, 50, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_100124005300102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_100124005304100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_100124005380100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_104124005300100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_2100124005300100,
     True.intro⟩

public theorem win_11802401811_100124085200100 : Winning 24 0x11802401811 0x100124085200100 :=
  nodePacked 16 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 19 28 (.force 17 18 (.fork 51 3 34)))]
    [1, 14, 50, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_100124085200102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_100124085204100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_104124085200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411811_2100124085200100,
     True.intro⟩

public theorem win_11802401811_104124005200100 : Winning 24 0x11802401811 0x104124005200100 :=
  nodePacked 14 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 3 7 (.fork 19 28 51)))]
    [1, 16, 31, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405811_104124005200102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405811_104124005210100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405811_104124085200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405811_2104124005200100,
     True.intro⟩

public theorem win_11802401811_2100124005200100 : Winning 24 0x11802401811 0x2100124005200100 :=
  nodePacked 1 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 19 28 51))]
    [14, 16, 31, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802401813_2100124005204100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802401813_2100124005210100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802401813_2100124085200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802401813_2104124005200100,
     True.intro⟩

public theorem win_14002241409_408040044500104 : Winning 24 0x14002241409 0x408040044500104 :=
  nodePacked 62 1 false
    [(0xbbf6eaaca88aeaf2, .force 48 33 (.force 32 16 (.fork 36 24 44))),
    (0x1101311010000, .force 4 55 (.force 6 9 (.fork 5 7 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004630108_1800040082980001 : Winning 24 0x14004630108 0x1800040082980001 :=
  nodePacked 27 1 false
    [(0xe6bff8bf70046096, .force 56 24 (.force 11 41 (.force 9 10 (.fork 6 12 54)))),
    (0x8020, .force 56 24 (.force 6 54 (.force 11 41 (.fork 9 10 12)))),
    (0x140020001001e40, .force 18 30 (.force 48 33 (.force 50 14 (.force 51 49 (.fork 15 37 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004630108_180004008a180001 : Winning 24 0x14004630108 0x180004008a180001 :=
  nodePacked 23 1 false
    [(0xe4b7f0bf7004e0b6, .force 56 24 (.force 6 54 (.force 11 41 (.fork 9 10 12)))),
    (0x48000000001440, .force 56 24 (.force 55 4 (.force 11 41 (.fork 7 15 39)))),
    (0x300020001000a00, .force 43 63 (.force 54 6 (.force 55 4 (.force 7 39 (.fork 52 37 53)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004e30108_18000c008a180001,
     True.intro⟩

public theorem win_14004c01007_b0000e0000200048 : Winning 24 0x14004c01007 0xb0000e0000200048 :=
  nodePacked 62 4 false
    [(0xffbb0bfbb1bafb0, .force 14 50 (.fork 30 18 46)),
    (0x4400040044000, .force 25 51 (.force 19 28 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c08007_b0040e0000200008 : Winning 24 0x14004c08007 0xb0040e0000200008 :=
  nodePacked 62 4 false
    [(0xf9bf09ffb1f3b90, .force 10 5 (.fork 6 14 54)),
    (0x40000000004460, .force 37 48 (.force 39 36 (.fork 7 52 55))),
    (0x20002000000000, .force 6 54 (.fork 10 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004e00038_108004a100100081 : Winning 24 0x14004e00038 0x108004a100100081 :=
  nodePacked 47 1 false
    [(0x6f7e721e7b0e7f46, .force 63 43 (.fork 31 15 16)),
    (0x80008000, .force 6 54 (.force 12 9 (.force 63 43 (.force 29 46 (.fork 25 17 51))))),
    (0x8001080000000000, .force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.fork 25 12 28)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28107201c00_108852088008100,
     True.intro⟩

public theorem win_14004e00038_108084a000100081 : Winning 24 0x14004e00038 0x108084a000100081 :=
  nodePacked 32 1 false
    [(0xef7e4000bb0b7f46, .force 44 36 (.force 18 30 (.force 35 41 (.fork 33 34 48)))),
    (0x1000440048000, .force 44 36 (.force 31 16 (.force 35 41 (.fork 19 27 51)))),
    (0x321a00000000, .force 43 63 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_14004e30108_18000c008a180001,
     True.intro⟩

public theorem win_14008600303_9000e0002000824 : Winning 24 0x14008600303 0x9000e0002000824 :=
  nodePacked 26 3 false
    [(0xe0fff0bff10ff4d8, .fork 20 23 60),
    (0x1000000000900000, .fork 4 12 55)]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600303_b000e0002000824,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600303_d000e0002000824,
     True.intro⟩

public theorem win_14008600341_9400e0002000820 : Winning 24 0x14008600341 0x9400e0002000820 :=
  nodePacked 26 1 false
    [(0xe0bff0bff10ff49e, .fork 20 23 60),
    (0x1000000000900000, .fork 12 3 4)]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600341_b400e0002000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600341_d400e0002000820,
     True.intro⟩

public theorem win_14008689002_100000000610404d : Winning 24 0x14008689002 0x100000000610404d :=
  nodePacked 10 4 false
    [(0x900010808000b0, .force 41 61 (.force 35 44 (.force 43 42 (.fork 39 47 51)))),
    (0xef67fe2f71072b00, .force 23 31 (.force 55 4 (.fork 39 7 51))),
    (0x8008000000000, .force 31 23 (.force 41 61 (.force 63 47 (.force 46 29 (.fork 42 34 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c630008_1000040082980101 : Winning 24 0x1400c630008 0x1000040082980101 :=
  nodePacked 59 1 false
    [(0xe507f23f71047606, .force 4 55 (.force 11 43 (.force 6 54 (.fork 7 5 15)))),
    (0x2f00800000008e0, .force 50 14 (.force 18 30 (.force 48 33 (.force 51 49 (.fork 15 37 39))))),
    (0x8008000008000, .force 50 14 (.force 11 43 (.force 56 41 (.force 54 6 (.fork 58 57 62)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_26001a88050_81109012401080,
     True.intro⟩

public theorem win_1400c630008_1800040082980001 : Winning 24 0x1400c630008 0x1800040082980001 :=
  nodePacked 8 1 false
    [(0xe6bff8bf70046096, .force 56 24 (.force 11 41 (.force 9 10 (.fork 6 12 54)))),
    (0x8020, .force 56 24 (.force 6 54 (.force 11 41 (.fork 9 10 12)))),
    (0x140020001001e40, .force 18 30 (.force 48 33 (.force 50 14 (.force 51 49 (.fork 15 37 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14042201409_408040004540104 : Winning 24 0x14042201409 0x408040004540104 :=
  nodePacked 62 1 false
    [(0x3bf3babb9989aaf2, .force 46 14 (.fork 29 17 63)),
    (0x8000400020024000, .force 6 9 (.force 5 15 (.fork 4 7 55)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_10440c2101021_8000004e70410,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_10440c2101021_8000004ed0410,
     True.intro⟩

public theorem win_14084701001_1011101110810000 : Winning 24 0x14084701001 0x1011101110810000 :=
  nodePacked 56 1 false
    [(0xee6eeeae6b0eeeee, .fork 4 8 55),
    (0x80000000000110, .force 41 11 (.fork 42 43 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_14084701001_1101101110810000 : Winning 24 0x14084701001 0x1101101110810000 :=
  nodePacked 52 1 false
    [(0xee6eeeae6b0eeeee, .fork 4 8 55),
    (0x80000000000110, .force 14 50 (.force 15 13 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14086700800_e0011818008 : Winning 24 0x14086700800 0xe0011818008 :=
  nodePacked 63 0 false
    [(0x7777f0bf680e67e7, .force 55 4 (.fork 51 12 59)),
    (0x888000000001010, .force 14 50 (.force 30 18 (.force 62 46 (.fork 60 0 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14086700800_80000e0011818000 : Winning 24 0x14086700800 0x80000e0011818000 :=
  nodePacked 3 0 false
    [(0x7fb7f0bf680e65b7, .force 6 54 (.fork 12 9 51)),
    (0x40000000000240, .force 17 29 (.force 0 60 (.fork 51 12 34))),
    (0x8000000001000, .force 14 50 (.force 6 54 (.force 2 10 (.fork 0 1 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1420c200019_8880e0000040802 : Winning 24 0x1420c200019 0x8880e0000040802 :=
  nodePacked 63 2 false
    [(0x7677f0bdf0dbe6e4, .force 8 12 (.fork 24 25 56)),
    (0x100000000001100, .force 25 24 (.force 20 60 (.force 31 16 (.fork 23 19 22)))),
    (0x3000000, .force 8 12 (.force 20 60 (.force 23 22 (.fork 31 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1420c200019_88800e0000040802 : Winning 24 0x1420c200019 0x88800e0000040802 :=
  nodePacked 51 2 false
    [(0x7777f0bdf0dbe7e4, .fork 25 12 24),
    (0x1000, .force 17 34 (.fork 25 24 29)),
    (0x1000000, .force 17 34 (.fork 25 12 29)),
    (0x2000000, .force 8 12 (.force 31 16 (.fork 19 23 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14244204408_10042e2100008000 : Winning 24 0x14244204408 0x10042e2100008000 :=
  nodePacked 47 0 false
    [(0xeffa509cbb9b3bf7, .fork 18 22 48),
    (0x1000000440000, .force 4 55 (.force 2 6 (.force 0 1 (.force 12 8 (.force 46 62 (.force 31 16 (.fork 29 28 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14244204408_1004ae2000008000 : Winning 24 0x14244204408 0x1004ae2000008000 :=
  nodePacked 32 0 false
    [(0xeffa00143b9a3bf7, .force 31 16 (.fork 18 22 48)),
    (0x100000010000, .force 46 62 (.fork 18 22 48)),
    (0x8000440000, .force 35 34 (.force 2 6 (.force 0 1 (.fork 16 31 48)))),
    (0x1400000000000, .force 44 36 (.force 22 18 (.fork 6 2 54)))]
    [31, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14344204408_1004ae2080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14344204408_1004ae2800008000,
     True.intro⟩

public theorem win_14806601004_90e00000c0048 : Winning 24 0x14806601004 0x90e00000c0048 :=
  nodePacked 33 0 false
    [(0x7ff0f095d9110fb1, .force 17 29 (.force 14 50 (.force 49 1 (.fork 13 15 37)))),
    (0x202002e002, .force 16 31 (.force 4 55 (.force 0 8 (.fork 20 23 60)))),
    (0x2000000000000, .force 50 14 (.force 4 55 (.force 0 8 (.fork 20 23 60)))),
    (0x8000000000000000, .force 23 20 (.force 24 27 (.force 8 56 (.fork 4 0 55))))]
    [23, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14a06601004_90e00008c0048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14a06601004_d0e00000c0048,
     True.intro⟩

public theorem win_14806601004_90e0000880048 : Winning 24 0x14806601004 0x90e0000880048 :=
  nodePacked 63 0 false
    [(0x7ff2f0b13113afb3, .force 50 14 (.fork 18 30 34)),
    (0x4c0004000, .force 27 24 (.fork 29 17 46)),
    (0x8000000, .force 31 16 (.fork 29 17 46)),
    (0x200000000, .force 18 30 (.fork 50 14 34))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1066018404008_9000501007001040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1066018404008_d000101007001040,
     True.intro⟩

public theorem win_14806601004_d0e0000080048 : Winning 24 0x14806601004 0xd0e0000080048 :=
  nodePacked 49 0 false
    [(0x9800000040000101, .force 23 20 (.force 37 13 (.force 39 36 (.fork 7 52 55)))),
    (0x6770f0b7b903eea2, .force 18 30 (.force 4 55 (.force 0 8 (.fork 20 23 60)))),
    (0x80000000100010, .force 17 29 (.force 33 1 (.force 32 34 (.force 36 44 (.fork 37 13 39)))))]
    [18, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1016004602804_e000004d0c8,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1016004602804_e000084d088,
     True.intro⟩

public theorem win_15006400182_101000000010105d : Winning 24 0x15006400182 0x101000000010105d :=
  nodePacked 9 5 false
    [(0xeeefecafe8aea020, .force 56 24 (.fork 11 10 41)),
    (0x400, .force 14 50 (.fork 24 27 56)),
    (0x10000800, .force 44 32 (.fork 24 27 56)),
    (0x20001014000, .force 10 11 (.fork 42 58 59)),
    (0x100000000000, .force 28 19 (.fork 24 27 56))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400382_111000000010105d,
     True.intro⟩

public theorem win_15006400182_111000000010101d : Winning 24 0x15006400182 0x111000000010101d :=
  nodePacked 48 5 false
    [(0xeee6fe07e9a76c20, .force 28 19 (.fork 37 15 39)),
    (0x800080200, .force 6 54 (.fork 37 15 39)),
    (0x800a010008000, .force 44 32 (.force 42 59 (.fork 41 35 43)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_16105481002_100110001015000d,
     True.intro⟩

public theorem win_16005481002_100110001011000d : Winning 24 0x16005481002 0x100110001011000d :=
  nodePacked 32 4 false
    [(0xefe6ee9ce0a26770, .force 52 7 (.fork 25 27 51)),
    (0x200000880, .force 18 30 (.fork 25 27 51)),
    (0x1800000a008000, .force 56 8 (.force 42 47 (.fork 41 11 43)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105481002_100110001015000d,
     True.intro⟩

public theorem win_16804648000_90e0040800088 : Winning 24 0x16804648000 0x90e0040800088 :=
  nodePacked 63 0 false
    [(0x7f7070973b1a7f07, .force 55 4 (.fork 31 16 47)),
    (0x80000000000070, .force 39 36 (.fork 31 16 47)),
    (0x2800080010000, .force 50 14 (.force 34 2 (.force 32 33 (.fork 36 39 44))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_104e024480001_c001402228088,
     True.intro⟩

public theorem win_16804648000_d0e0040000088 : Winning 24 0x16804648000 0xd0e0040000088 :=
  nodePacked 49 0 false
    [(0x1420000000100421, .force 25 13 (.force 19 28 (.fork 17 16 29))),
    (0x6bd0f097bb0b7b56, .force 5 53 (.force 0 10 (.fork 20 23 60))),
    (0x8000000000000000, .force 23 20 (.force 25 13 (.force 16 31 (.fork 19 17 28))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_104e024480800_c001402228088,
     True.intro⟩

public theorem win_1710e200000_9168001080010 : Winning 24 0x1710e200000 0x9168001080010 :=
  nodePacked 60 0 false
    [(0x8401, .force 53 5 (.force 49 13 (.force 61 57 (.force 62 63 (.force 31 16 (.force 14 50 (.force 30 46 (.fork 29 17 28)))))))),
    (0x6bd4080600c05bc6, .force 49 13 (.force 29 17 (.force 0 20 (.force 5 53 (.force 15 10 (.force 30 45 (.fork 31 16 28))))))),
    (0x20000000010020, .force 50 14 (.force 49 13 (.force 20 0 (.force 22 23 (.force 18 30 (.force 17 29 (.force 34 2 (.fork 33 1 35)))))))),
    (0x2000000002000, .force 50 14 (.force 29 17 (.force 0 20 (.force 5 53 (.force 15 10 (.force 30 45 (.fork 31 16 28))))))),
    (0x2000f0060000, .force 50 14 (.force 53 5 (.force 49 13 (.force 61 57 (.force 62 63 (.force 54 58 (.force 22 6 (.force 7 52 (.fork 20 0 23))))))))),
    (0x8400c00000100000, .force 50 14 (.force 53 5 (.force 29 17 (.force 13 49 (.force 45 61 (.force 30 15 (.fork 31 16 28)))))))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_22e46400001_8002244180048008,
     transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_22e46400001_2a44180048008,
     True.intro⟩

public theorem win_2080ea18000_8088880081080008 : Winning 24 0x2080ea18000 0x8088880081080008 :=
  nodePacked 59 0 false
    [(0x707775f7705675f7, .force 56 11 (.fork 57 9 58)),
    (0x700000000000a00, .force 29 17 (.force 61 1 (.force 13 45 (.fork 37 48 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080ea18000_8808880081080008 : Winning 24 0x2080ea18000 0x8808880081080008 :=
  nodePacked 55 0 false
    [(0x777765b770567fe7, .fork 38 4 44),
    (0x104000000010, .force 7 39 (.force 22 20 (.fork 37 48 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814200b01_10800000a488408 : Winning 24 0x20814200b01 0x10800000a488408 :=
  nodePacked 39 1 false
    [(0xeef7ed37619060e6, .force 31 16 (.force 12 4 (.fork 44 38 60))),
    (0x1010, .force 38 44 (.force 43 47 (.fork 42 40 63))),
    (0x1000104000070000, .force 12 4 (.force 43 47 (.fork 42 40 63)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20c1420a202_20080000024b0029,
     True.intro⟩

public theorem win_20814200b01_108008002488408 : Winning 24 0x20814200b01 0x108008002488408 :=
  nodePacked 27 1 false
    [(0xeef7ed37e19760e6, .force 12 4 (.fork 44 38 60)),
    (0x1010, .force 38 44 (.force 42 63 (.fork 43 40 59))),
    (0x1000104000000000, .force 12 4 (.force 43 59 (.fork 42 40 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201241_1048004002480028 : Winning 24 0x20814201241 0x1048004002480028 :=
  nodePacked 57 1 false
    [(0xecb7fdb7e997e086, .force 8 4 (.fork 11 10 56)),
    (0x100000000000d10, .force 16 31 (.force 48 32 (.fork 24 20 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201241_1048004002480408 : Winning 24 0x20814201241 0x1048004002480408 :=
  nodePacked 57 1 false
    [(0xedb6fda66006e9b6, .force 16 31 (.force 48 32 (.fork 24 20 36))),
    (0x1001189910000, .force 4 8 (.force 1 61 (.fork 5 7 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201241_1048004003480008 : Winning 24 0x20814201241 0x1048004003480008 :=
  nodePacked 57 1 false
    [(0xecb7fdb7e897e0a6, .force 8 4 (.fork 11 10 56)),
    (0x100000000000d10, .force 31 16 (.force 29 30 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201241_1048014002480008 : Winning 24 0x20814201241 0x1048014002480008 :=
  nodePacked 57 1 false
    [(0xecb7fcb7e997e0a6, .force 8 4 (.fork 11 10 56)),
    (0x100000000000d10, .force 16 31 (.force 24 20 (.fork 48 32 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814b10001_10480000814a0008 : Winning 24 0x20814b10001 0x10480000814a0008 :=
  nodePacked 57 1 false
    [(0x6037f1b762047336, .force 56 11 (.force 58 59 (.fork 42 10 63))),
    (0x8400040000000040, .force 38 44 (.force 9 25 (.force 11 56 (.force 8 10 (.fork 4 12 55))))),
    (0x980080008008c80, .force 63 42 (.force 48 32 (.force 53 58 (.fork 61 1 49))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_100481d210040_80200821c1208,
     True.intro⟩

public theorem win_20814b10001_12080000814a0008 : Winning 24 0x20814b10001 0x12080000814a0008 :=
  nodePacked 54 1 false
    [(0x9b3a9b72a04bbf6, .force 38 44 (.force 50 14 (.force 58 62 (.fork 42 10 63)))),
    (0x8400040000000400, .force 48 32 (.force 38 44 (.force 55 4 (.force 53 52 (.fork 37 5 15))))),
    (0x6004504040004000, .force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2090c201c00_1088ca080008000 : Winning 24 0x2090c201c00 0x1088ca080008000 :=
  nodePacked 63 0 false
    [(0x7cf7700670df60ff, .force 25 24 (.fork 9 8 57)),
    (0x200010000000300, .force 29 46 (.fork 25 17 24)),
    (0x1003000000, .force 38 44 (.force 8 9 (.fork 4 0 55)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_1042008805058_808800d000208280,
     True.intro⟩

public theorem win_2090c201c00_1088ce000008000 : Winning 24 0x2090c201c00 0x1088ce000008000 :=
  nodePacked 36 0 false
    [(0x7ef6310270df63ff, .fork 24 25 48),
    (0x400003000000, .force 34 33 (.force 8 9 (.force 0 4 (.fork 16 31 48)))),
    (0x8001000000000000, .force 31 16 (.force 9 8 (.fork 25 24 57)))]
    [31, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2190c201c00_1088ce080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2190c201c00_1088ce400008000,
     True.intro⟩

public theorem win_20914260004_d00020009000b : Winning 24 0x20914260004 0xd00020009000b :=
  nodePacked 49 4 false
    [(0xddd0ddd4c9d0cd90, .force 25 29 (.force 57 9 (.force 53 61 (.fork 37 5 13)))),
    (0x2220202022003260, .force 22 30 (.force 42 62 (.force 40 43 (.fork 44 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20986220004_900022009000b : Winning 24 0x20986220004 0x900022009000b :=
  nodePacked 18 4 false
    [(0xfff2edb059d0bff0, .force 50 34 (.fork 38 14 44)),
    (0x104400004000, .force 9 57 (.force 11 56 (.force 8 10 (.force 22 30 (.fork 42 59 62)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20986260004_d00022009000b,
     True.intro⟩

public theorem win_20986220004_b00002009000b : Winning 24 0x20986220004 0xb00002009000b :=
  nodePacked 50 4 false
    [(0xfff0fdf059d0fff0, .fork 34 18 33),
    (0x40000, .force 33 34 (.fork 38 14 44)),
    (0x200000000, .force 18 34 (.fork 38 14 44)),
    (0x400000000, .fork 38 14 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_20986220004_d00002009000b : Winning 24 0x20986220004 0xd00002009000b :=
  nodePacked 49 4 false
    [(0xfff0ddd059d4dff0, .force 33 34 (.fork 37 13 45)),
    (0x202400002000, .force 24 27 (.force 56 11 (.force 44 38 (.fork 40 8 36))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1000268111009_117e60000,
     True.intro⟩

public theorem win_20a12210041_90000010e1208 : Winning 24 0x20a12210041 0x90000010e1208 :=
  nodePacked 36 1 false
    [(0xfff0eca0ecd0edb6, .force 44 38 (.fork 32 34 40)),
    (0x114500000000, .force 26 31 (.force 37 45 (.force 5 53 (.force 10 15 (.fork 42 58 63)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21a12210041_b0000010e1208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21a12210041_d0000010e1208,
     True.intro⟩

public theorem win_20a12210041_b0000000e1208 : Winning 24 0x20a12210041 0xb0000000e1208 :=
  nodePacked 50 1 false
    [(0xfff0fdf560c0edb6, .force 24 20 (.fork 26 27 31)),
    (0x8c100000, .force 32 34 (.force 37 45 (.fork 42 47 63)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2006001204843_100120000b2a8,
     True.intro⟩

public theorem win_20a12210041_d0000000e1208 : Winning 24 0x20a12210041 0xd0000000e1208 :=
  nodePacked 49 1 false
    [(0xfff0ddc0ecd0cdb6, .force 34 32 (.fork 37 13 45)),
    (0x203100002000, .force 24 20 (.fork 26 27 31))]
    [24, 34] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20060012040c3_100120000ba28,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20060012040c3_100100000be28,
     True.intro⟩

public theorem win_20a14228001_b0001000d0808 : Winning 24 0x20a14228001 0xb0001000d0808 :=
  nodePacked 50 1 false
    [(0xfff0edb4ebd037f6, .fork 38 14 44),
    (0x104000004000, .force 37 45 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a14228001_b0081000d0008 : Winning 24 0x20a14228001 0xb0081000d0008 :=
  nodePacked 50 1 false
    [(0xfff0ed34ebd03ff6, .fork 38 14 44),
    (0x104000004000, .force 10 5 (.fork 42 58 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a86220001_b0001200d0008 : Winning 24 0x20a86220001 0xb0001200d0008 :=
  nodePacked 50 1 false
    [(0xfff0edb459d0bff6, .fork 38 14 44),
    (0x104000004000, .force 24 27 (.force 56 11 (.force 40 8 (.fork 42 43 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c16240010_80000000b1309 : Winning 24 0x20c16240010 0x80000000b1309 :=
  nodePacked 6 1 false
    [(0x80104000000002, .force 2 50 (.force 5 7 (.force 37 53 (.fork 33 32 45)))),
    (0xdf76edb2e9d0e0a4, .force 1 61 (.fork 38 44 55)),
    (0x400, .force 11 56 (.fork 38 44 55)),
    (0x2001000000000000, .force 32 33 (.fork 38 44 55))]
    [11, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240050_80000000b1b09,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240050_80001000b1309,
     True.intro⟩

public theorem win_20c16240010_80001000b1109 : Winning 24 0x20c16240010 0x80001000b1109 :=
  nodePacked 48 1 false
    [(0xff72edb2e9d0eca2, .force 2 50 (.fork 38 44 55)),
    (0x80104000000004, .force 1 61 (.force 9 57 (.force 13 5 (.fork 37 15 49)))),
    (0x4000000000040, .force 9 57 (.fork 38 44 55))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c16240010_80001000b1309,
     True.intro⟩

public theorem win_20c16240040_80000000b1219 : Winning 24 0x20c16240040 0x80000000b1219 :=
  nodePacked 8 1 false
    [(0x2, .force 2 50 (.force 22 30 (.fork 42 59 62))),
    (0xd7f6a9b2e9d0eca4, .force 1 61 (.force 38 44 (.fork 42 46 59))),
    (0x2801544000000000, .force 32 33 (.force 56 11 (.fork 24 27 40)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240140_80001000b1219,
     True.intro⟩

end TicTacToe.Qubic
