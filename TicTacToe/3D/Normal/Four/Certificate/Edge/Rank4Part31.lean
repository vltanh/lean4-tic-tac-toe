module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200019_842001000000 : Winning 29 0x200019 0x842001000000 :=
  nodePacked 32 1 false
    [(0x6, .force 48 16 (.force 33 18 (.force 34 35 (.force 38 55 (.force 12 8 (.fork 51 17 25)))))),
    (0x90001000200f7e0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xf6ff7adefcdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_842080000000 : Winning 29 0x200019 0x842080000000 :=
  nodePacked 32 1 false
    [(0x6, .force 12 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x8000000020077e0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x77ff7bde7ddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [15, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210109_888040002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210109_8880040002000000,
     True.intro⟩

public theorem win_200019_1000001001080 : Winning 29 0x200019 0x1000001001080 :=
  nodePacked 36 1 false
    [(0x6eeef3cffe0fef66, .force 20 52 (.force 63 42 (.fork 23 22 43))),
    (0x1010002000500000, .force 1 2 (.force 38 55 (.force 41 61 (.force 44 35 (.force 40 32 (.fork 42 43 63)))))),
    (0x81000c0000800000, .force 1 2 (.force 41 61 (.force 20 52 (.fork 60 22 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_1001000001080 : Winning 29 0x200019 0x1001000001080 :=
  nodePacked 24 1 false
    [(0x7010000000500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.force 25 26 (.fork 17 29 34)))))))),
    (0xfeef0cffe8fef60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd2000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 16 (.force 19 25 (.force 35 51 (.fork 38 44 55)))))))),
    (0x20000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 60 22 (.force 40 20 (.force 42 43 (.force 51 19 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_1002800008000 : Winning 29 0x200019 0x1002800008000 :=
  nodePacked 26 1 false
    [(0x6, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0xff70ff97fbdf28a0, .force 2 1 (.force 12 8 (.force 38 55 (.force 14 50 (.fork 6 9 10))))),
    (0x8e004000005740, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_1004000800004 : Winning 29 0x200019 0x1004000800004 :=
  nodePacked 41 1 false
    [(0x2000000000400002, .force 8 12 (.force 42 63 (.force 25 59 (.force 9 57 (.force 40 43 (.force 11 10 (.fork 56 24 26))))))),
    (0xffeb9bbff1fffe0, .force 61 1 (.force 63 42 (.fork 60 22 62))),
    (0xd000440400000000, .force 1 61 (.force 12 8 (.force 9 6 (.force 13 5 (.force 25 57 (.force 17 29 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_1102000008000 : Winning 29 0x200019 0x1102000008000 :=
  nodePacked 26 1 false
    [(0x6, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0xff70ef9ffbdf28a0, .force 2 1 (.force 38 55 (.force 14 50 (.force 6 10 (.fork 12 8 9))))),
    (0x8e004000005740, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2002002800000 : Winning 29 0x200019 0x2002002800000 :=
  nodePacked 13 1 false
    [(0x6, .force 12 8 (.force 15 14 (.force 7 11 (.fork 5 6 10)))),
    (0x1360, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xfffdffdffd5fcc80, .force 1 2 (.force 9 5 (.fork 12 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_4004004800000 : Winning 29 0x200019 0x4004004800000 :=
  nodePacked 14 1 false
    [(0xfffbffbffb5f0006, .force 12 8 (.force 6 9 (.force 15 13 (.fork 5 7 10)))),
    (0xbfe0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_4042100000000 : Winning 29 0x200019 0x4042100000000 :=
  nodePacked 47 1 false
    [(0x404086, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 29 17 (.force 41 57 (.force 44 35 (.fork 46 45 63)))))))),
    (0x810000002009f60, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf7eb7bdefd9f2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_4842000000000 : Winning 29 0x200019 0x4842000000000 :=
  nodePacked 32 1 false
    [(0xa088e000e0006, .force 12 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff07350ffd0ffe0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1000000010000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000008808000 : Winning 29 0x200019 0x8000008808000 :=
  nodePacked 39 1 false
    [(0xf0000f0000500006, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 38 36 55))))),
    (0xff7f07f77077fe0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_2002002020002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_2002202000002,
     True.intro⟩

public theorem win_200019_80000b0000000 : Winning 29 0x200019 0x80000b0000000 :=
  nodePacked 30 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 12 8 (.force 38 55 (.fork 6 9 54)))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xfff7ffff0fdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000d0000000 : Winning 29 0x200019 0x80000d0000000 :=
  nodePacked 29 1 false
    [(0x7ff7bbff0fdfeee6, .force 12 8 (.fork 63 42 46)),
    (0x8000440000001100, .force 1 2 (.force 25 17 (.force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.fork 7 6 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000e0000000 : Winning 29 0x200019 0x80000e0000000 :=
  nodePacked 28 1 false
    [(0xeff7ecb70f0feee6, .force 12 8 (.force 60 44 (.force 22 41 (.fork 20 23 40)))),
    (0x1100, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x1000134800d00000, .force 12 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000700000000 : Winning 29 0x200019 0x8000700000000 :=
  nodePacked 35 1 false
    [(0x200000002dfe6, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 55 (.fork 41 44 60))))),
    (0xfff5fff0ffdd2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000b00000000 : Winning 29 0x200019 0x8000b00000000 :=
  nodePacked 34 1 false
    [(0x7777bbb0ffdfffe6, .force 38 55 (.fork 42 46 63)),
    (0x8880444000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000d00000000 : Winning 29 0x200019 0x8000d00000000 :=
  nodePacked 33 1 false
    [(0x6, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xdfe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfff7fff0ffdf2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8008000808000 : Winning 29 0x200019 0x8008000808000 :=
  nodePacked 27 1 false
    [(0x6000000000000086, .force 55 38 (.force 42 63 (.force 8 12 (.force 25 59 (.force 29 17 (.force 24 26 (.force 40 56 (.force 41 43 (.fork 60 20 22))))))))),
    (0xf77f07ff70f7f60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000090000100000, .force 1 2 (.force 12 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))),
    (0x400000, .force 1 2 (.force 8 12 (.force 41 61 (.force 42 63 (.force 43 40 (.fork 59 11 25)))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 42 63 (.force 22 62 (.fork 38 54 55)))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))),
    (0x1000000000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4004404000004,
     True.intro⟩

public theorem win_200019_b000000800000 : Winning 29 0x200019 0xb000000800000 :=
  nodePacked 50 1 false
    [(0x200020006, .force 12 8 (.force 6 9 (.force 38 55 (.force 14 26 (.force 15 13 (.fork 5 7 10)))))),
    (0x7350bbb9ff59ffe0, .force 2 1 (.force 34 18 (.force 42 63 (.fork 38 46 55)))),
    (0x8ca0444400040000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b000080000000 : Winning 29 0x200019 0xb000080000000 :=
  nodePacked 50 1 false
    [(0x200020006, .force 63 42 (.force 23 43 (.force 22 20 (.force 12 8 (.force 38 55 (.fork 6 9 54)))))),
    (0x7770bbb97fd9ffe0, .force 2 1 (.force 34 18 (.force 38 55 (.fork 42 46 63)))),
    (0x8880444400040000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d000000800000 : Winning 29 0x200019 0xd000000800000 :=
  nodePacked 49 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 13 25 (.fork 15 10 14)))))),
    (0x400400f7e0, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xfff0ffbffb5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d000080000000 : Winning 29 0x200019 0xd000080000000 :=
  nodePacked 49 1 false
    [(0x6, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 8 (.fork 6 9 54)))))),
    (0xdfe0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xfff0ffff7fdf2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10000000401080 : Winning 29 0x200019 0x10000000401080 :=
  nodePacked 37 1 false
    [(0x7b0e7bdebb9a6b46, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x84c1800144058400, .force 53 5 (.force 1 2 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29)))))),
    (0x40000000000, .force 5 53 (.force 55 38 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 19 27 (.fork 51 35 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10002000001080 : Winning 29 0x200019 0x10002000001080 :=
  nodePacked 22 1 false
    [(0xc000040000000006, .force 20 23 (.fork 60 40 41)),
    (0x3feffbdfff9fef60, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10002000400020 : Winning 29 0x200019 0x10002000400020 :=
  nodePacked 7 1 false
    [(0x3f6f701eff1fff42, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x40008b8100800004, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80004000000000, .force 1 2 (.force 8 12 (.force 11 15 (.force 9 10 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x40000000000, .force 11 15 (.force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61))))))),
    (0x8000000000000000, .force 1 2 (.force 11 15 (.force 12 8 (.force 9 6 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10002000401000 : Winning 29 0x200019 0x10002000401000 :=
  nodePacked 7 1 false
    [(0xffefffdfff9f6306, .force 15 11 (.fork 5 6 10)),
    (0x8c60, .force 63 42 (.force 23 43 (.fork 55 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10002800000080 : Winning 29 0x200019 0x10002800000080 :=
  nodePacked 22 1 false
    [(0x7feff3d7ff0fff66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10040004000400 : Winning 29 0x200019 0x10040004000400 :=
  nodePacked 58 1 false
    [(0x2000000000004046, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x4107f9bff9dfa8a0, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x9a00000000000300, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x1000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x4002000000, .force 8 12 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 48 53 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x20000000000, .force 12 8 (.force 1 2 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 61 57 (.force 36 39 (.fork 48 24 63))))))))))),
    (0xe8000000000000, .force 12 8 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10102000000080 : Winning 29 0x200019 0x10102000000080 :=
  nodePacked 22 1 false
    [(0x7fefe3dfff0fff66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10400040004000 : Winning 29 0x200019 0x10400040004000 :=
  nodePacked 62 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 61)))),
    (0x3fefbbffbf9fbfe0, .force 2 1 (.fork 42 22 63)),
    (0x8000040000400000, .force 38 55 (.force 1 2 (.force 12 8 (.force 6 9 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10444000000000 : Winning 29 0x200019 0x10444000000000 :=
  nodePacked 34 1 false
    [(0x6, .force 17 51 (.force 25 29 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))),
    (0xffe23b90ffd0ffe0, .force 51 17 (.force 35 19 (.force 33 32 (.force 2 1 (.fork 18 48 50))))),
    (0xd800b000f0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x2000000000, .force 51 17 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10700000000000 : Winning 29 0x200019 0x10700000000000 :=
  nodePacked 47 1 false
    [(0x7fef0bbb7fdf7306, .force 63 42 (.force 15 31 (.force 7 11 (.fork 5 6 10)))),
    (0x4480008ce0, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_10d00000000000 : Winning 29 0x200019 0x10d00000000000 :=
  nodePacked 45 1 false
    [(0x4000000000000086, .force 38 55 (.force 12 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))),
    (0x4000f760, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xbfef0fffbfdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20000000801002 : Winning 29 0x200019 0x20000000801002 :=
  nodePacked 15 2 false
    [(0xffdfffffff5f6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 55 38 (.force 63 42 (.force 31 47 (.force 26 16 (.force 51 59 (.force 27 39 (.force 25 24 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20004004004000 : Winning 29 0x200019 0x20004004004000 :=
  nodePacked 50 1 false
    [(0x4000000000000002, .force 12 8 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x1000020000500004, .force 12 8 (.force 6 9 (.force 7 5 (.force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 48 49 (.force 16 32 (.force 17 34 (.force 46 29 (.fork 18 19 33))))))))))))),
    (0x2adaa8b7bb0fb7e0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000000000800800, .force 1 2 (.force 41 61 (.force 12 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))))),
    (0x501550840000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 12 8 (.force 6 9 (.fork 7 5 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20007000000000 : Winning 29 0x200019 0x20007000000000 :=
  nodePacked 39 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 7 55 (.force 6 5 (.fork 12 8 9))))),
    (0xdddf10fff0fffe0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf2020e0000d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2000d000000000 : Winning 29 0x200019 0x2000d000000000 :=
  nodePacked 37 1 false
    [(0x6, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.fork 7 6 11)))))),
    (0x400000400f7e0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xffdbff0ffbdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2000e000000000 : Winning 29 0x200019 0x2000e000000000 :=
  nodePacked 36 1 false
    [(0x7fcf3002ff0fffe6, .force 63 42 (.force 23 43 (.fork 20 22 52))),
    (0x8010cf0d00d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20042100000000 : Winning 29 0x200019 0x20042100000000 :=
  nodePacked 47 1 false
    [(0x86, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x80000000200f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf7df7bdefddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20400040004000 : Winning 29 0x200019 0x20400040004000 :=
  nodePacked 62 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 61)))),
    (0x3fdfbbffbf9fbfe0, .force 2 1 (.fork 42 22 63)),
    (0x8000040000400000, .force 38 55 (.force 1 2 (.force 12 8 (.force 6 9 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20700000000000 : Winning 29 0x200019 0x20700000000000 :=
  nodePacked 47 1 false
    [(0x775703337757ff66, .force 63 42 (.force 43 23 (.force 35 39 (.force 51 19 (.fork 55 38 59))))),
    (0x88880ccc88880080, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 14 15 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20840100000000 : Winning 29 0x200019 0x20840100000000 :=
  nodePacked 37 1 false
    [(0x86, .force 38 55 (.force 12 8 (.force 25 51 (.force 13 49 (.force 15 14 (.force 48 26 (.fork 36 24 39))))))),
    (0x80000000200df60, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 7 36))))),
    (0xf7df7bdefddf2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20842000000000 : Winning 29 0x200019 0x20842000000000 :=
  nodePacked 32 1 false
    [(0x6, .force 12 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x80000000200f7e0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xf7df7bdefddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20d00000000000 : Winning 29 0x200019 0x20d00000000000 :=
  nodePacked 45 1 false
    [(0x6, .force 38 55 (.force 12 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))),
    (0xdfe0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xffdf0fffffdf2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20e00000000000 : Winning 29 0x200019 0x20e00000000000 :=
  nodePacked 44 1 false
    [(0x20d0024800000006, .force 12 8 (.force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0xdf0f0db7ffdfffe0, .force 1 2 (.force 38 55 (.fork 41 35 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_24004004000000 : Winning 29 0x200019 0x24004004000000 :=
  nodePacked 14 1 false
    [(0xffdbffbffbdf0006, .force 12 8 (.force 6 9 (.force 5 7 (.fork 15 10 13)))),
    (0xbfe0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_4000000000b000 : Winning 29 0x200019 0x4000000000b000 :=
  nodePacked 14 1 false
    [(0x40000000006, .force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))))),
    (0x4fbff0ffff0f0fe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x30000b0000d00000, .force 2 1 (.force 10 6 (.force 38 55 (.force 26 50 (.fork 42 58 63))))),
    (0x8000000000000000, .force 2 1 (.force 10 6 (.force 38 55 (.force 26 50 (.force 42 58 (.force 62 22 (.fork 46 30 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_4000000000d000 : Winning 29 0x200019 0x4000000000d000 :=
  nodePacked 13 1 false
    [(0x20000006, .force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 39 (.force 37 52 (.fork 5 6 53))))))),
    (0x2bbb38ff1f0f0fe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd404c500c0d00000, .force 1 2 (.force 5 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 5 9 (.force 6 7 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 38 (.fork 63 42 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_40042100000000 : Winning 29 0x200019 0x40042100000000 :=
  nodePacked 47 1 false
    [(0x86, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.fork 41 57 60))))))))),
    (0x80000000200f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf7bf7bdefddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_40842000000000 : Winning 29 0x200019 0x40842000000000 :=
  nodePacked 32 1 false
    [(0x6, .force 12 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x80000000200f7e0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xf7bf7bdefddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_50040000000002 : Winning 29 0x200019 0x50040000000002 :=
  nodePacked 51 2 false
    [(0xf707fbbffddfeee4, .force 12 8 (.fork 38 25 55)),
    (0x800000002000100, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.force 7 11 (.fork 5 6 10)))))))),
    (0x20000000001000, .force 55 38 (.force 19 35 (.force 63 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))),
    (0x4000000000, .force 35 19 (.force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_400d0000002,
     True.intro⟩

public theorem win_200019_50040000000004 : Winning 29 0x200019 0x50040000000004 :=
  nodePacked 22 1 false
    [(0xef0ff8ffff0fffe2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55))))),
    (0x1020030000000000, .force 55 38 (.force 12 8 (.force 6 9 (.force 7 5 (.fork 23 20 39)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_d0040000000004,
     True.intro⟩

public theorem win_200019_60040000000002 : Winning 29 0x200019 0x60040000000002 :=
  nodePacked 22 2 false
    [(0xef0ff8ffff0fffe4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55))))),
    (0x1010030000000000, .force 55 38 (.force 12 8 (.force 6 9 (.force 23 20 (.fork 7 5 39)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_e0040000000002,
     True.intro⟩

public theorem win_200019_80000000001082 : Winning 29 0x200019 0x80000000001082 :=
  nodePacked 48 2 false
    [(0x7b5e7b5e7b5e6f44, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x420802184018020, .force 63 42 (.force 23 43 (.force 20 22 (.force 52 36 (.fork 60 40 56))))),
    (0x8000040000000000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_211009_1000080880002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_211009_1000088080002,
     True.intro⟩

public theorem win_200019_80000000401080 : Winning 29 0x200019 0x80000000401080 :=
  nodePacked 37 1 false
    [(0x7b0e7b4f7a1e6b46, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x8451801085018400, .force 53 5 (.force 1 2 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29)))))),
    (0x40000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.force 36 38 (.force 25 24 (.force 17 29 (.force 49 13 (.fork 1 2 33)))))))))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_200000044c,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_2000004448,
     True.intro⟩

public theorem win_200019_80000000801080 : Winning 29 0x200019 0x80000000801080 :=
  nodePacked 39 1 false
    [(0xf6ff05fff0fef60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x10002000500000, .force 1 2 (.force 42 63 (.force 41 61 (.force 43 40 (.force 35 47 (.force 51 19 (.force 34 17 (.fork 38 44 46)))))))),
    (0x8000080000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 38 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))),
    (0x2000000000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.force 50 34 (.force 26 30 (.fork 16 31 32))))))))))),
    (0x4000000000000000, .force 1 2 (.force 42 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))]
    [1, 2, 40, 41, 42, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_4000800222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_4000100222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_4000004000000222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_8000004000000222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_1000004000000222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_44000000222,
     True.intro⟩

public theorem win_200019_80000070000000 : Winning 29 0x200019 0x80000070000000 :=
  nodePacked 31 1 false
    [(0x777f7b7f0d5f6006, .force 12 8 (.force 6 9 (.force 5 7 (.force 63 42 (.fork 15 10 47))))),
    (0x8800848002809fe0, .force 16 26 (.force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000080800080 : Winning 29 0x200019 0x80000080800080 :=
  nodePacked 39 1 false
    [(0x2000020000000006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49))))))))),
    (0xf6ff05f7707ff60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d2000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_200020222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_2000200000222,
     True.intro⟩

public theorem win_200019_800000b0000000 : Winning 29 0x200019 0x800000b0000000 :=
  nodePacked 30 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 18 (.force 41 60 (.force 11 56 (.force 12 8 (.force 7 15 (.fork 6 5 9))))))))),
    (0xf7e0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff7fffff0fdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_800000d0000000 : Winning 29 0x200019 0x800000d0000000 :=
  nodePacked 29 1 false
    [(0x7f7fbbff0fdfeee6, .force 12 8 (.fork 63 42 46)),
    (0x8000440000001100, .force 1 2 (.force 25 17 (.force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.fork 7 6 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_800000e0000000 : Winning 29 0x200019 0x800000e0000000 :=
  nodePacked 28 1 false
    [(0xef7fecb70f0feee6, .force 12 8 (.force 60 44 (.force 22 41 (.fork 20 23 40)))),
    (0x801100, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x1000134800500000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000100800080 : Winning 29 0x200019 0x80000100800080 :=
  nodePacked 39 1 false
    [(0x2000020000000006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49))))))))),
    (0xf6ff05eff0fff60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d2000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000800800080 : Winning 29 0x200019 0x80000800800080 :=
  nodePacked 39 1 false
    [(0x2000020000000006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49))))))))),
    (0xf6ff057ff0fff60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d2000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
