module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200a600200_1020001001028 : Winning 27 0x200a600200 0x1020001001028 :=
  nodePacked 36 0 false
    [(0xfffefdcd6402edd7, .force 23 20 (.fork 19 28 31)),
    (0x90090000, .force 20 23 (.fork 52 4 7)),
    (0x900000, .force 13 49 (.force 28 19 (.force 29 17 (.force 30 31 (.force 45 61 (.force 15 60 (.fork 39 38 51)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2242600040_1004001041028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2242600040_1005000041028,
     True.intro⟩

public theorem win_200a600200_1020001001048 : Winning 27 0x200a600200 0x1020001001048 :=
  nodePacked 36 0 false
    [(0xfffefdcd6402edb7, .force 23 20 (.fork 19 28 31)),
    (0x90990000, .force 13 49 (.fork 5 1 53))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2242600040_1004001041208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2242600040_1005000041208,
     True.intro⟩

public theorem win_200a600200_100020004001028 : Winning 27 0x200a600200 0x100020004001028 :=
  nodePacked 11 0 false
    [(0xfefffddf6107e5d7, .force 23 20 (.fork 19 28 31)),
    (0x90980000, .force 8 10 (.fork 59 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600200_100020004001048 : Winning 27 0x200a600200 0x100020004001048 :=
  nodePacked 11 0 false
    [(0xfefffddf6107e5b7, .force 23 20 (.fork 19 28 31)),
    (0x90980000, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600400_4000c0004800008 : Winning 27 0x200a600400 0x4000c0004800008 :=
  nodePacked 63 0 false
    [(0x5bddd0ddd11dd9d5, .force 13 49 (.force 29 17 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x2002200220022202, .force 53 5 (.force 52 7 (.force 55 54 (.force 51 59 (.fork 38 4 12))))),
    (0x20000000000020, .force 13 49 (.force 29 17 (.force 12 46 (.force 15 14 (.fork 51 38 39)))))]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004600408_2000e0000001240,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004600408_e0002001240,
     True.intro⟩

public theorem win_200a600400_8400040004800008 : Winning 27 0x200a600400 0x8400040004800008 :=
  nodePacked 43 0 false
    [(0x7054f3dff11fd0d5, .force 11 59 (.force 13 49 (.force 9 8 (.fork 5 1 53)))),
    (0x1000000000002, .force 53 5 (.force 11 59 (.force 9 8 (.force 57 41 (.fork 49 13 61))))),
    (0x20, .force 7 52 (.force 11 59 (.force 13 49 (.force 29 17 (.force 45 61 (.force 9 8 (.fork 41 33 57))))))),
    (0x988000000000b00, .force 53 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x2000000000000, .force 11 59 (.force 53 5 (.force 28 19 (.force 52 7 (.force 55 54 (.force 4 38 (.force 36 20 (.force 8 9 (.force 12 0 (.force 60 44 (.fork 48 24 56))))))))))),
    (0x200000000000000, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))]
    [13, 53] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004600600_e0000011048,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004600600_e0000801048,
     True.intro⟩

public theorem win_200a601000_8020004800801 : Winning 27 0x200a601000 0x8020004800801 :=
  nodePacked 56 1 false
    [(0xeee6ed97c115e776, .force 17 29 (.force 28 19 (.force 60 44 (.fork 52 7 48)))),
    (0x10000800080088, .force 53 5 (.force 49 13 (.force 57 61 (.force 58 59 (.force 63 48 (.fork 29 17 46)))))),
    (0x1001104030000000, .force 7 52 (.force 5 53 (.force 6 4 (.force 9 3 (.fork 13 1 49)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_3802608000_8021124000100000,
     True.intro⟩

public theorem win_200a601000_8020004820001 : Winning 27 0x200a601000 0x8020004820001 :=
  nodePacked 34 1 false
    [(0x8002000800082006, .force 5 53 (.force 7 52 (.force 6 4 (.force 3 9 (.force 11 15 (.force 59 43 (.force 42 8 (.fork 38 46 54)))))))),
    (0x208, .force 5 53 (.force 7 52 (.force 6 4 (.force 13 49 (.force 14 15 (.force 2 10 (.force 42 62 (.fork 38 46 54)))))))),
    (0x80081000100050, .force 28 19 (.force 49 13 (.force 53 5 (.force 60 44 (.force 61 57 (.force 63 62 (.force 48 58 (.fork 52 7 56)))))))),
    (0x60000000000020, .force 7 52 (.force 13 49 (.force 15 14 (.force 28 19 (.force 60 44 (.force 30 45 (.force 31 29 (.force 47 63 (.force 42 32 (.force 59 8 (.fork 11 3 43))))))))))),
    (0x80, .force 5 53 (.force 13 49 (.force 15 14 (.force 28 19 (.force 60 44 (.force 30 45 (.force 29 31 (.force 46 63 (.force 38 42 (.force 6 54 (.fork 9 1 3))))))))))),
    (0x7e05f5c3f105c500, .force 5 53 (.force 7 52 (.force 6 4 (.force 9 3 (.fork 13 1 49))))),
    (0x10000000000000, .force 28 19 (.force 49 13 (.force 53 5 (.force 60 44 (.force 61 57 (.force 63 62 (.force 46 29 (.force 38 42 (.force 6 54 (.force 36 39 (.fork 48 24 58)))))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240a601000_8020004820801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240a601000_108020004820001,
     True.intro⟩

public theorem win_200a601000_108020004800001 : Winning 27 0x200a601000 0x108020004800001 :=
  nodePacked 11 1 false
    [(0xeee0fddfd11d0776, .force 17 29 (.force 7 52 (.force 13 49 (.fork 15 3 14)))),
    (0x8, .force 13 49 (.force 43 59 (.force 17 29 (.force 19 28 (.force 7 52 (.force 5 53 (.force 6 4 (.force 14 15 (.force 2 10 (.force 18 16 (.force 50 34 (.force 54 38 (.fork 62 42 58))))))))))))),
    (0x101000002000c080, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.fork 59 42 43))))),
    (0x7000000002000, .force 5 53 (.force 17 29 (.force 28 19 (.force 7 52 (.force 60 44 (.force 3 15 (.fork 6 4 9)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a601800_108020004820001,
     True.intro⟩

public theorem win_200a601000_1048100014000000 : Winning 27 0x200a601000 0x1048100014000000 :=
  nodePacked 57 0 false
    [(0xcd95efdfe19fcfdf, .force 53 5 (.fork 49 13 61)),
    (0x2022000000002020, .force 29 17 (.force 63 46 (.force 23 20 (.force 9 41 (.fork 3 6 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601000_1208100014000000 : Winning 27 0x200a601000 0x1208100014000000 :=
  nodePacked 54 0 false
    [(0xed07efdfe19fef5f, .force 53 5 (.fork 52 7 55)),
    (0xb00000000000a0, .force 29 17 (.force 63 46 (.force 23 20 (.force 6 38 (.fork 3 9 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a604000_900100b000 : Winning 27 0x200a604000 0x900100b000 :=
  nodePacked 48 0 false
    [(0xeffeef4f64060fff, .force 19 28 (.fork 23 20 31)),
    (0x1000100090990000, .force 17 29 (.force 53 5 (.force 63 58 (.force 0 42 (.force 51 34 (.force 55 59 (.fork 52 7 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a604000_100800100b000 : Winning 27 0x200a604000 0x100800100b000 :=
  nodePacked 36 0 false
    [(0xfffeff4f64060fff, .force 23 20 (.fork 19 28 31)),
    (0x90990000, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 62 42 (.force 30 46 (.force 26 18 (.fork 38 50 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a604000_700c004000000 : Winning 27 0x200a604000 0x700c004000000 :=
  nodePacked 51 0 false
    [(0xfff0ff1f6107bfff, .force 23 20 (.fork 19 28 31)),
    (0x90980000, .force 53 5 (.force 17 29 (.force 52 7 (.force 55 54 (.force 63 59 (.fork 0 34 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a604000_e00c004000000 : Winning 27 0x200a604000 0xe00c004000000 :=
  nodePacked 48 0 false
    [(0xfff0ff1f6107bfff, .force 23 20 (.fork 19 28 31)),
    (0x90980000, .force 53 5 (.force 63 58 (.force 42 0 (.force 62 2 (.force 46 30 (.fork 29 12 17))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_9100000b : Winning 27 0x200a610000 0x9100000b :=
  nodePacked 2 4 false
    [(0xf0000000900060, .force 42 62 (.force 47 32 (.force 59 8 (.force 43 11 (.force 39 35 (.force 38 36 (.fork 51 12 15))))))),
    (0xff0fff1f040eed00, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x40001200, .force 29 17 (.force 5 53 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))),
    (0x4000000000, .force 7 52 (.force 23 20 (.force 39 55 (.force 42 62 (.force 47 32 (.force 43 35 (.fork 59 8 11))))))),
    (0x8000000000, .force 5 53 (.force 7 52 (.force 6 4 (.force 13 49 (.force 14 10 (.force 12 15 (.fork 38 51 54)))))))]
    [4, 7, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610004_9100001b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610004_9100008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610004_b100000b,
     True.intro⟩

public theorem win_200a610000_9100000d : Winning 27 0x200a610000 0x9100000d :=
  nodePacked 1 4 false
    [(0xdff5dddb449cdff0, .force 29 17 (.force 13 49 (.fork 61 41 45))),
    (0x200a220400022000, .force 5 53 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610002_b100000d,
     True.intro⟩

public theorem win_200a610000_b1000009 : Winning 27 0x200a610000 0xb1000009 :=
  nodePacked 30 1 false
    [(0xd0008000900090, .force 18 26 (.force 17 19 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))),
    (0x4000001260, .force 7 52 (.force 23 20 (.force 26 18 (.force 39 55 (.fork 15 48 51))))),
    (0xff0fff1f040eed00, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x20000000000000, .force 13 49 (.force 20 23 (.force 26 18 (.force 52 7 (.force 36 4 (.force 39 38 (.fork 15 48 51)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204a610000_808c1011,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204a610000_808c1101,
     True.intro⟩

public theorem win_200a610000_400e0880000 : Winning 27 0x200a610000 0x400e0880000 :=
  nodePacked 28 0 false
    [(0xfffffbdf0006ffff, .fork 24 20 26),
    (0x100000, .force 13 49 (.force 26 24 (.force 15 48 (.force 12 14 (.fork 51 38 39))))),
    (0x5000000, .force 5 53 (.force 7 52 (.force 6 4 (.force 13 49 (.force 9 1 (.force 3 12 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_9000014100020 : Winning 27 0x200a610000 0x9000014100020 :=
  nodePacked 3 0 false
    [(0xcff4dddd018cddd5, .force 49 13 (.force 17 29 (.force 1 33 (.fork 41 60 61)))),
    (0x2000220200002202, .force 7 52 (.force 11 15 (.force 17 29 (.force 19 18 (.force 43 59 (.fork 23 31 63)))))),
    (0xe0020000, .force 7 52 (.force 11 15 (.force 43 59 (.force 63 23 (.force 0 42 (.force 1 2 (.fork 41 60 61))))))),
    (0x1000000000000000, .force 17 29 (.force 19 18 (.force 49 13 (.force 1 33 (.force 0 2 (.force 63 42 (.fork 23 31 43)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a610008_b000014100020,
     True.intro⟩

public theorem win_200a610000_b000014100000 : Winning 27 0x200a610000 0xb000014100000 :=
  nodePacked 50 0 false
    [(0x4800ff1f0100ff0f, .force 5 53 (.force 17 29 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 19 18 31))))))),
    (0x10, .force 17 29 (.force 18 19 (.force 2 34 (.force 42 62 (.force 59 8 (.force 43 11 (.force 41 40 (.force 3 60 (.fork 0 1 63))))))))),
    (0x4f00040000000e0, .force 17 29 (.force 18 19 (.force 2 34 (.force 42 62 (.force 63 0 (.force 59 8 (.force 43 11 (.force 3 23 (.fork 41 40 60))))))))),
    (0xe00e0000, .force 53 5 (.force 52 7 (.force 54 55 (.force 6 38 (.force 62 58 (.force 42 2 (.force 59 8 (.force 43 11 (.force 41 40 (.force 9 57 (.fork 3 12 60))))))))))),
    (0xb300008000800000, .force 53 5 (.force 52 7 (.force 17 29 (.force 18 19 (.force 2 34 (.force 62 42 (.fork 54 55 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a640000_1000204008088 : Winning 27 0x200a640000 0x1000204008088 :=
  nodePacked 11 0 false
    [(0xfffeffdd61037777, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c009800_b004002002000 : Winning 27 0x200c009800 0xb004002002000 :=
  nodePacked 50 0 false
    [(0xeee0dd9db1bd4775, .force 41 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))),
    (0x1110220240020002, .force 3 7 (.force 9 6 (.force 10 8 (.force 42 58 (.force 47 32 (.force 63 31 (.fork 0 5 21))))))),
    (0x400088, .force 41 56 (.force 43 59 (.force 42 40 (.force 47 32 (.force 63 31 (.force 0 21 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c009800_d004002002000 : Winning 27 0x200c009800 0xd004002002000 :=
  nodePacked 49 0 false
    [(0xeee0dd9db1bf4777, .force 41 56 (.force 45 33 (.force 3 7 (.fork 60 22 30)))),
    (0x400088, .force 41 56 (.force 43 59 (.force 42 40 (.force 47 32 (.force 63 31 (.force 0 21 (.fork 10 5 58))))))),
    (0x1110220240000000, .force 3 7 (.force 9 6 (.force 10 8 (.force 42 58 (.force 47 32 (.force 63 31 (.fork 0 5 21)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c018008_1840100200001 : Winning 27 0x200c018008 0x1840100200001 :=
  nodePacked 63 1 false
    [(0x77fe73def35e7776, .force 11 7 (.fork 43 23 59)),
    (0x800080000800880, .force 25 24 (.force 13 49 (.force 12 14 (.fork 51 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c108800_1008000e00080 : Winning 27 0x200c108800 0x1008000e00080 :=
  nodePacked 55 0 false
    [(0x7730f70ff00f073f, .force 25 24 (.force 13 49 (.force 12 14 (.force 51 38 (.fork 59 43 63))))),
    (0x804e005003007040, .force 41 56 (.force 45 33 (.force 60 30 (.force 43 59 (.fork 40 0 42))))),
    (0x800080000000000, .force 41 56 (.force 45 33 (.force 60 30 (.force 25 24 (.force 13 49 (.force 12 14 (.force 57 9 (.fork 51 38 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c280100_800060002010200 : Winning 27 0x200c280100 0x800060002010200 :=
  nodePacked 57 0 false
    [(0xf54ff00f6006fc0f, .force 5 53 (.force 23 31 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x9000d0115000d0, .force 48 15 (.force 23 31 (.force 53 5 (.force 49 61 (.force 51 50 (.force 63 58 (.fork 3 35 43))))))),
    (0x20000080800020, .force 15 48 (.force 51 39 (.force 60 54 (.force 30 45 (.force 3 35 (.force 7 11 (.fork 22 18 52)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014840004_22784000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014840004_27a4000,
     True.intro⟩

public theorem win_200c280100_800070002010000 : Winning 27 0x200c280100 0x800070002010000 :=
  nodePacked 43 0 false
    [(0x61def0df71167cd7, .force 53 5 (.force 23 31 (.force 63 3 (.fork 48 15 58)))),
    (0x8001000000008008, .force 5 53 (.force 23 31 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x1420000000400020, .force 15 48 (.force 51 39 (.force 23 31 (.fork 3 35 63)))),
    (0x80800000, .force 5 53 (.force 15 48 (.force 0 10 (.force 12 4 (.force 14 13 (.force 38 50 (.fork 39 36 51)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014060004_22784000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014060004_22e84000,
     True.intro⟩

public theorem win_200c280100_8000e0002010000 : Winning 27 0x200c280100 0x8000e0002010000 :=
  nodePacked 40 0 false
    [(0x1001000000008001, .force 5 53 (.force 23 31 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x61def0df710678de, .force 5 53 (.force 15 48 (.force 0 10 (.force 23 31 (.fork 20 22 60))))),
    (0x8420000000000420, .force 23 31 (.force 56 24 (.force 20 22 (.force 60 0 (.fork 48 15 52))))),
    (0x80d00000, .force 5 53 (.force 15 48 (.force 0 10 (.force 4 12 (.force 39 51 (.fork 38 36 55))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2454200004_4000444000410040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2454200004_4040444000410000,
     True.intro⟩

public theorem win_200c280100_a00060002010000 : Winning 27 0x200c280100 0xa00060002010000 :=
  nodePacked 9 0 false
    [(0x1000100008c01, .force 5 53 (.force 23 31 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xf0def0def1d670de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x20000000000020, .force 11 10 (.force 15 48 (.force 3 7 (.fork 51 35 39))))]
    [40, 43, 56, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c280300_a00070002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c280300_a000e0002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c280300_b00060002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c280300_e00060002010000,
     True.intro⟩

public theorem win_200c600008_200000208b000 : Winning 27 0x200c600008 0x200000208b000 :=
  nodePacked 14 0 false
    [(0xeff0dd8db0930ff7, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x1005221241040000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c604008_200400208b000,
     moveForcesPacked 38 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6003602001_700000401d000),
     True.intro⟩

public theorem win_200c600008_200000208e000 : Winning 27 0x200c600008 0x200000208e000 :=
  nodePacked 12 0 false
    [(0xdd0dffdff1970d07, .force 5 53 (.force 7 52 (.fork 6 4 9))),
    (0x22f00000000002f0, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600008_8000020002840200 : Winning 27 0x200c600008 0x8000020002840200 :=
  nodePacked 57 0 false
    [(0x7deefddff11b7577, .force 7 52 (.fork 15 11 48)),
    (0x10000000000080, .force 31 16 (.force 15 48 (.force 39 51 (.force 38 36 (.force 54 6 (.force 50 14 (.force 5 53 (.force 58 62 (.fork 10 0 42))))))))),
    (0x800, .force 7 52 (.force 15 48 (.force 39 51 (.force 38 36 (.force 6 54 (.fork 5 4 53)))))),
    (0x1000000000000, .force 7 52 (.force 15 11 (.force 39 51 (.force 38 36 (.force 6 54 (.fork 5 4 53))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6002248040_8044401021,
     True.intro⟩

public theorem win_200c600008_8000020002848000 : Winning 27 0x200c600008 0x8000020002848000 :=
  nodePacked 4 0 false
    [(0x7dcf7ddf711b7d07, .force 7 52 (.fork 5 6 53)),
    (0x20800000000060, .force 31 16 (.force 52 7 (.force 36 20 (.fork 38 39 55)))),
    (0x80, .force 38 55 (.force 39 36 (.force 6 54 (.force 14 50 (.force 2 10 (.force 0 1 (.fork 12 8 9))))))),
    (0x10000000000000, .force 5 53 (.force 6 7 (.fork 38 54 55)))]
    [9, 31, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600018_8000020002848200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600018_8000020082848000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600018_8200020002848000,
     True.intro⟩

public theorem win_200c600008_8200020002840000 : Winning 27 0x200c600008 0x8200020002840000 :=
  nodePacked 9 0 false
    [(0x7deefddff11b7577, .force 7 52 (.fork 15 11 48)),
    (0x11000000008880, .force 6 12 (.force 38 54 (.force 14 50 (.force 2 10 (.force 1 0 (.fork 5 13 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600040_10004010008021 : Winning 27 0x200c600040 0x10004010008021 :=
  nodePacked 10 1 false
    [(0xbbeffb9fe39f3b9a, .force 42 58 (.fork 2 14 62)),
    (0x4400040000004004, .force 31 16 (.fork 23 19 20))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600040_10004011008001 : Winning 27 0x200c600040 0x10004011008001 :=
  nodePacked 41 1 false
    [(0x20ea200202023202, .force 11 56 (.force 16 31 (.force 23 20 (.force 43 59 (.fork 3 60 63))))),
    (0xdd05dd9de08c4d9c, .force 5 53 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x10000, .force 20 23 (.force 5 53 (.force 1 61 (.force 9 13 (.fork 3 12 60))))),
    (0x100000, .force 16 31 (.force 1 61 (.force 33 45 (.force 17 49 (.fork 18 19 30))))),
    (0x200000000000000, .force 5 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6026400400_4040000031048,
     True.intro⟩

public theorem win_200c600080_1000c002088000 : Winning 27 0x200c600080 0x1000c002088000 :=
  nodePacked 12 0 false
    [(0x800840180010101, .force 18 30 (.force 5 53 (.force 6 4 (.force 3 9 (.force 33 48 (.fork 41 45 60)))))),
    (0x620e7b1e71966e0e, .force 5 53 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))))),
    (0x4e0000000000070, .force 20 23 (.force 16 31 (.force 28 24 (.force 60 44 (.force 0 40 (.force 32 48 (.fork 42 47 63))))))),
    (0x8001000000000000, .force 5 53 (.force 4 6 (.force 0 8 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 16 24 31))))))),
    (0x1100000000000000, .force 16 31 (.force 20 23 (.force 24 28 (.force 48 36 (.force 53 5 (.force 63 58 (.fork 0 32 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600080_1000c002808000 : Winning 27 0x200c600080 0x1000c002808000 :=
  nodePacked 12 0 false
    [(0x800840180010101, .force 5 53 (.force 6 4 (.force 3 9 (.force 18 30 (.force 33 48 (.fork 41 45 60)))))),
    (0x620e7b1e711e6e0e, .force 5 53 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))))),
    (0xe0000000000070, .force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.force 41 3 (.force 33 45 (.force 61 1 (.force 63 62 (.force 11 56 (.force 43 59 (.fork 42 0 40))))))))))),
    (0x8501000000000000, .force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.force 5 53 (.force 6 4 (.fork 3 9 41))))))),
    (0x1000000000000000, .force 5 53 (.force 4 6 (.force 0 8 (.force 30 18 (.force 31 16 (.force 29 28 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600080_1100c002800000 : Winning 27 0x200c600080 0x1100c002800000 :=
  nodePacked 12 0 false
    [(0x8001, .force 5 53 (.force 6 4 (.force 9 3 (.force 1 13 (.force 41 61 (.force 16 31 (.force 18 30 (.force 17 19 (.fork 33 45 49))))))))),
    (0x620efb1ff11f6a0e, .force 5 53 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))),
    (0x8ce0040000000570, .force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.force 45 15 (.fork 41 3 33))))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c601080_11100c002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c601080_101100c002800000,
     True.intro⟩

public theorem win_200c600100_800048002800080 : Winning 27 0x200c600100 0x800048002800080 :=
  nodePacked 55 0 false
    [(0xf70ffb1ff11ffe0f, .force 53 5 (.force 54 52 (.fork 38 4 6))),
    (0x70004000000070, .force 18 30 (.force 16 31 (.force 48 15 (.force 3 33 (.force 0 32 (.force 1 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600400_800d002008000 : Winning 27 0x200c600400 0x800d002008000 :=
  nodePacked 12 0 false
    [(0xfff7ff0f71066bff, .force 31 16 (.fork 23 19 20)),
    (0x80990000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c601000_100c002080080 : Winning 27 0x200c601000 0x100c002080080 :=
  nodePacked 42 0 false
    [(0x1, .force 30 18 (.force 62 2 (.force 46 14 (.force 29 63 (.fork 31 16 28))))),
    (0x6ffeba1c0100ef76, .force 23 20 (.force 30 18 (.force 63 0 (.force 29 46 (.fork 31 16 28))))),
    (0x10004103f0170008, .force 2 62 (.force 10 58 (.force 14 6 (.force 15 13 (.fork 5 0 53))))),
    (0x8000000000000000, .force 2 62 (.force 10 58 (.force 53 5 (.force 6 14 (.force 3 9 (.force 1 0 (.fork 41 60 61)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24002648000_1000002204030002,
     True.intro⟩

public theorem win_200c601000_b00c002000000 : Winning 27 0x200c601000 0xb00c002000000 :=
  nodePacked 50 0 false
    [(0xfff0ff1f7106efff, .force 23 20 (.fork 31 16 19)),
    (0x80990000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c601000_d00c002000000 : Winning 27 0x200c601000 0xd00c002000000 :=
  nodePacked 49 0 false
    [(0xfff0ff1f7106efff, .force 23 20 (.fork 31 16 19)),
    (0x80990000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c601000_100100c002080000 : Winning 27 0x200c601000 0x100100c002080000 :=
  nodePacked 41 0 false
    [(0x1d0030001, .force 5 53 (.force 1 61 (.force 9 13 (.force 6 3 (.fork 7 4 52))))),
    (0x2002200020002202, .force 5 53 (.force 11 56 (.force 52 7 (.force 23 20 (.force 43 59 (.force 63 3 (.fork 42 0 40))))))),
    (0xceecdd1c0190cdd4, .force 31 16 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 30 18 28))))),
    (0x200040008, .force 5 53 (.force 1 61 (.force 13 9 (.force 15 14 (.force 0 10 (.force 63 42 (.fork 31 16 47))))))),
    (0x20, .force 1 61 (.force 11 56 (.force 52 7 (.force 23 20 (.force 43 59 (.force 63 3 (.fork 42 0 40))))))),
    (0x10000000000000, .force 56 11 (.force 5 53 (.force 31 16 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 30 18 28))))))),
    (0x100000000000000, .force 52 7 (.force 5 53 (.force 31 16 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 30 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c604000_c00200b000 : Winning 27 0x200c604000 0xc00200b000 :=
  nodePacked 51 0 false
    [(0xfff7ff1f71060fff, .force 23 20 (.fork 31 16 19)),
    (0x80990000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 42 0 (.force 10 58 (.fork 2 6 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c604000_200400200b000 : Winning 27 0x200c604000 0x200400200b000 :=
  nodePacked 51 0 false
    [(0xfff5ff9f71060fff, .force 23 20 (.fork 31 16 19)),
    (0x80990000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 42 0 (.force 10 58 (.fork 2 6 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200d008800_100d002001000 : Winning 27 0x200d008800 0x100d002001000 :=
  nodePacked 51 0 false
    [(0xeee6dd0db0bb6777, .force 41 56 (.force 45 33 (.force 60 30 (.fork 3 7 22)))),
    (0x88, .force 41 56 (.force 33 45 (.force 43 59 (.force 42 40 (.force 32 47 (.force 34 35 (.force 0 17 (.fork 10 5 58)))))))),
    (0x1110220240440000, .force 43 59 (.force 3 7 (.force 23 63 (.fork 19 31 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200d008800_9001002003000 : Winning 27 0x200d008800 0x9001002003000 :=
  nodePacked 38 0 false
    [(0xeee0dd8db0bf4777, .force 3 7 (.force 41 56 (.force 45 33 (.fork 60 22 30)))),
    (0x2200240400088, .force 50 14 (.force 43 59 (.force 41 56 (.force 35 44 (.force 47 39 (.fork 42 32 40)))))),
    (0x1110020000000000, .force 3 7 (.force 43 59 (.force 63 23 (.force 31 47 (.force 21 16 (.force 5 53 (.fork 0 10 42)))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600b001100_b00800400c000,
     True.intro⟩

public theorem win_200d208000_100d002001000 : Winning 27 0x200d208000 0x100d002001000 :=
  nodePacked 51 0 false
    [(0x8420840000000421, .force 16 31 (.force 20 28 (.force 22 23 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))))),
    (0x7bd67b0f70de6bde, .force 5 53 (.force 31 16 (.force 0 10 (.fork 63 42 47)))),
    (0x80010000, .force 5 53 (.force 0 10 (.force 63 42 (.force 59 55 (.force 11 43 (.force 41 56 (.force 1 61 (.fork 3 2 7))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e202000_3840021000000 : Winning 27 0x200e202000 0x3840021000000 :=
  nodePacked 38 0 false
    [(0x1908f5001, .force 36 39 (.force 5 53 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xff787b0e40408f6e, .force 50 14 (.force 31 16 (.force 23 19 (.force 55 4 (.fork 39 7 36))))),
    (0x4000000000010, .force 51 12 (.force 36 39 (.force 5 53 (.force 9 1 (.force 31 16 (.force 19 23 (.force 28 22 (.force 35 3 (.fork 41 44 57))))))))),
    (0x80, .force 31 16 (.force 4 55 (.force 23 19 (.force 36 39 (.fork 20 22 52))))),
    (0x9000100000, .force 12 51 (.force 50 14 (.force 5 53 (.force 9 1 (.force 6 3 (.fork 4 7 55)))))),
    (0x80000000000000, .force 5 53 (.force 9 1 (.force 12 51 (.force 50 14 (.force 6 3 (.force 7 4 (.fork 22 52 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e210000_40081c00004 : Winning 27 0x200e210000 0x40081c00004 :=
  nodePacked 62 0 false
    [(0xbf74fb0f701e0f7b, .force 15 48 (.force 51 39 (.force 13 49 (.fork 12 14 38)))),
    (0x8900d00000d080, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x2000000002000, .force 17 29 (.force 5 53 (.force 15 48 (.force 0 10 (.fork 51 34 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e210000_4000040081c00000 : Winning 27 0x200e210000 0x4000040081c00000 :=
  nodePacked 2 0 false
    [(0xbff0bb1f301e0ffb, .force 13 49 (.force 15 48 (.force 12 14 (.fork 51 38 39)))),
    (0xd40c04000d000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2000000002000, .force 48 15 (.force 0 32 (.force 3 1 (.force 17 29 (.fork 18 19 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2016800002_1712000 : Winning 27 0x2016800002 0x1712000 :=
  nodePacked 41 0 false
    [(0x8d300d1108000989, .force 33 45 (.force 49 17 (.force 57 9 (.force 48 15 (.force 51 50 (.force 12 38 (.fork 60 44 54))))))),
    (0x62cef0cee00e4674, .force 11 56 (.force 15 48 (.force 3 7 (.force 43 63 (.force 59 27 (.fork 42 8 40)))))),
    (0x1000, .force 9 57 (.force 11 56 (.force 8 10 (.force 45 33 (.force 59 42 (.force 27 43 (.force 31 19 (.force 30 29 (.fork 15 48 60))))))))),
    (0x1001000000008000, .force 9 57 (.force 11 56 (.force 8 10 (.force 33 45 (.force 17 49 (.force 59 42 (.force 43 27 (.force 63 3 (.force 51 55 (.force 0 34 (.fork 12 4 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2016800002_2000001710000 : Winning 27 0x2016800002 0x2000001710000 :=
  nodePacked 12 0 false
    [(0xc004100006001, .force 48 15 (.force 60 44 (.force 56 52 (.force 41 11 (.force 33 45 (.force 3 18 (.fork 9 6 57))))))),
    (0xfff0ff9ee80e0ffc, .force 15 48 (.force 14 13 (.fork 38 50 51))),
    (0x1000000008000, .force 44 60 (.force 38 51 (.force 50 14 (.force 41 35 (.force 45 33 (.force 47 46 (.force 32 42 (.fork 36 39 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2018009001_140007002000 : Winning 27 0x2018009001 0x140007002000 :=
  nodePacked 59 1 false
    [(0xb0000000b32, .force 51 39 (.force 63 55 (.force 29 46 (.fork 31 30 47)))),
    (0xf7ffe0dfe0ff40cc, .force 10 5 (.force 11 43 (.fork 8 4 9)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2502308000_b000000810021,
     True.intro⟩

public theorem win_2018009008_47042000 : Winning 27 0x2018009008 0x47042000 :=
  nodePacked 22 0 false
    [(0xefffeddfa0bb4ff7, .fork 60 41 44),
    (0x1000120000000000, .fork 7 11 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_2018009008_47402000 : Winning 27 0x2018009008 0x47402000 :=
  nodePacked 18 0 false
    [(0x77777357203b4677, .force 11 7 (.force 39 51 (.force 43 59 (.force 47 35 (.fork 63 23 31))))),
    (0x88808c0080800980, .force 33 48 (.force 39 51 (.force 38 36 (.force 41 45 (.fork 44 35 60))))),
    (0x8008800000000, .force 11 7 (.force 33 48 (.force 41 45 (.force 43 59 (.force 42 40 (.force 47 32 (.fork 63 23 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201800c008_6482080 : Winning 27 0x201800c008 0x6482080 :=
  nodePacked 30 0 false
    [(0x2fff8fdf01960f77, .force 29 31 (.force 60 45 (.force 12 44 (.fork 46 62 63)))),
    (0x5000500000011000, .force 31 29 (.force 63 47 (.force 43 23 (.force 59 11 (.fork 51 39 55))))),
    (0x80000000a0200000, .force 39 51 (.force 38 36 (.force 45 60 (.force 41 33 (.force 44 35 (.fork 46 47 62)))))),
    (0x200000000000, .force 39 51 (.force 38 36 (.force 46 62 (.force 42 34 (.force 47 32 (.fork 31 29 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201800c008_6482800 : Winning 27 0x201800c008 0x6482800 :=
  nodePacked 41 0 false
    [(0xfff0ddd019117f7, .force 45 33 (.force 30 60 (.force 31 29 (.force 47 63 (.fork 46 44 62))))),
    (0xd000400080220000, .force 33 45 (.force 39 51 (.force 38 36 (.force 35 44 (.force 47 43 (.fork 32 34 42)))))),
    (0x2000a00220000000, .force 39 51 (.force 38 36 (.force 44 35 (.force 12 60 (.force 6 9 (.force 10 2 (.force 5 0 (.force 4 7 (.fork 21 53 55))))))))),
    (0x100000000000, .force 45 33 (.force 30 60 (.force 31 29 (.force 47 63 (.force 42 32 (.force 39 51 (.fork 43 35 40)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6020019100_8e202010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6020019100_87202010,
     True.intro⟩

public theorem win_201800c008_64c2000 : Winning 27 0x201800c008 0x64c2000 :=
  nodePacked 30 0 false
    [(0xfff8bdf01b00ff3, .force 60 45 (.force 12 44 (.force 46 62 (.fork 29 31 63)))),
    (0x7000700000001004, .force 11 7 (.force 43 59 (.force 63 23 (.fork 31 29 47)))),
    (0xa0000000, .force 11 7 (.force 43 59 (.force 63 23 (.force 62 46 (.fork 60 45 61))))),
    (0x8000040000000000, .force 7 11 (.force 29 31 (.force 60 45 (.force 12 44 (.force 6 9 (.force 5 4 (.fork 10 0 2)))))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2048089800_17410080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2048089800_17500080,
     True.intro⟩

public theorem win_201800c008_46482000 : Winning 27 0x201800c008 0x46482000 :=
  nodePacked 18 0 false
    [(0x7777731721330677, .force 11 7 (.force 39 51 (.force 43 59 (.force 47 35 (.fork 63 23 31))))),
    (0x88808c0080801980, .force 51 39 (.force 48 33 (.force 50 49 (.force 2 34 (.force 10 6 (.fork 0 1 5)))))),
    (0x800c800000000, .force 11 7 (.force 33 48 (.force 41 45 (.force 43 59 (.force 42 40 (.force 47 32 (.fork 63 23 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201800c008_8006482000 : Winning 27 0x201800c008 0x8006482000 :=
  nodePacked 63 0 false
    [(0x777ff75fa1331777, .force 11 7 (.fork 43 23 59)),
    (0x880000000800880, .force 31 47 (.force 30 29 (.force 62 46 (.fork 60 45 61)))),
    (0x80000000000, .force 47 31 (.force 7 11 (.force 42 32 (.force 21 0 (.force 5 53 (.force 6 4 (.force 12 9 (.force 46 29 (.fork 44 45 60)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000400204109_404044004020010,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000400204109_4044004020410,
     True.intro⟩

end TicTacToe.Qubic
