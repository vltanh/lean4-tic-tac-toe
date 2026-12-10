module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_601021_64c : Winning 28 0x601021 0x64c :=
  nodePacked 14 1 false
    [(0x7f4ff74fff0f2002, .force 20 23 (.force 37 53 (.force 52 7 (.fork 4 8 36)))),
    (0x8000080000800010, .force 13 15 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))),
    (0xb000b000108880, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605021_74c,
     True.intro⟩

public theorem win_601021_748 : Winning 28 0x601021 0x748 :=
  nodePacked 11 1 false
    [(0x6e4ef64ffe0fa002, .force 20 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 40 56)))))),
    (0x1b108b001000090, .force 63 42 (.force 20 23 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 60 40 44)))))),
    (0x1000010000900000, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 28 19 (.force 31 30 (.fork 15 14 47))))))))]
    [2, 14, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601821_74c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601821_4748,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601821_8000000000000748,
     True.intro⟩

public theorem win_601021_4648 : Winning 28 0x601021 0x4648 :=
  nodePacked 2 1 false
    [(0x3ffffbffff9fa092, .fork 42 62 63),
    (0x800, .force 8 4 (.fork 42 62 63)),
    (0xc000040000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 8 38)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601025_4748,
     True.intro⟩

public theorem win_601021_200000044c : Winning 28 0x601021 0x200000044c :=
  nodePacked 14 1 false
    [(0x7775bb9bfd9d8082, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88a004402022b10, .force 20 23 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 40 61))))),
    (0x8000440000000000, .force 4 8 (.force 23 20 (.force 38 55 (.force 26 50 (.force 31 16 (.force 19 27 (.fork 25 28 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_2000004448 : Winning 28 0x601021 0x2000004448 :=
  nodePacked 2 1 false
    [(0x3ffffbdfff9fab92, .fork 42 62 63),
    (0x40000000000, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))),
    (0x4000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_44420000040 : Winning 28 0x601021 0x44420000040 :=
  nodePacked 46 1 false
    [(0xff4fbb0bdf0fee0e, .force 20 23 (.force 37 53 (.force 52 7 (.fork 4 8 36)))),
    (0xb000b000900190, .force 15 10 (.force 14 13 (.force 30 62 (.force 26 18 (.force 31 16 (.force 47 63 (.fork 45 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_444020000040 : Winning 28 0x601021 0x444020000040 :=
  nodePacked 34 1 false
    [(0xf7cfbb8bdd0fee0e, .force 4 8 (.force 20 23 (.force 37 53 (.fork 52 7 36)))),
    (0x810001002900190, .force 15 10 (.force 14 13 (.force 17 51 (.force 37 53 (.force 26 48 (.force 18 30 (.fork 16 19 31))))))),
    (0x20002000000000, .force 10 15 (.force 51 17 (.force 8 4 (.force 9 11 (.force 1 13 (.force 3 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1000000140048 : Winning 28 0x601021 0x1000000140048 :=
  nodePacked 33 1 false
    [(0x7776bbbddd89ee86, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888444022020110, .force 37 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 15 10 14))))),
    (0x8000000000000000, .force 4 8 (.force 15 10 (.force 38 55 (.force 51 25 (.force 39 27 (.fork 37 36 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1000200100048 : Winning 28 0x601021 0x1000200100048 :=
  nodePacked 18 1 false
    [(0x7bdef3fdbb0b6b96, .force 26 30 (.force 42 63 (.fork 10 15 58))),
    (0x4200c0044808400, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.fork 19 16 28))))),
    (0x8000000000000000, .force 4 8 (.force 26 30 (.force 38 55 (.force 14 50 (.fork 15 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601021_1000a000800080 : Winning 28 0x601021 0x1000a000800080 :=
  nodePacked 55 1 false
    [(0xff6fff0fff1fee4e, .fork 4 8 38),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.fork 51 38 59))))]
    [36, 38] (by decide +kernel)
    ⟨moveForcesPacked 38 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000208419_7264),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204480009_b000400020002,
     True.intro⟩

public theorem win_601028_8000000080008201 : Winning 28 0x601028 0x8000000080008201 :=
  nodePacked 47 1 false
    [(0x7b0e7f1f7f0f6d06, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xc000c000800050, .force 60 41 (.force 44 28 (.force 37 53 (.force 32 42 (.force 52 7 (.force 48 56 (.fork 36 24 40))))))),
    (0x80, .force 37 53 (.force 32 42 (.force 41 60 (.force 45 33 (.force 44 46 (.force 38 35 (.fork 36 39 40))))))),
    (0x431002000100000, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 4 7 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601028_80000000a0008040 : Winning 28 0x601028 0x80000000a0008040 :=
  nodePacked 47 0 false
    [(0x6000040100010007, .force 20 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))),
    (0xbde79de0f9e6f90, .force 37 53 (.force 42 32 (.force 2 62 (.force 1 0 (.fork 41 60 61))))),
    (0x421002000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 8 4 (.force 28 44 (.force 42 62 (.fork 25 19 59)))))))),
    (0x1000020000000000, .force 20 23 (.force 37 53 (.force 42 32 (.force 52 7 (.force 4 36 (.force 0 8 (.fork 2 1 62)))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104401408_1000011010041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104401408_1000001110041,
     True.intro⟩

public theorem win_601028_80000000a0008200 : Winning 28 0x601028 0x80000000a0008200 :=
  nodePacked 47 0 false
    [(0x7b0e7f1f0f0f6d07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xd000c0009000d0, .force 37 53 (.force 42 32 (.force 2 62 (.force 1 0 (.fork 41 60 61))))),
    (0x421002000000000, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 4 7 55))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104401408_1000011010201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104401408_1000001110201,
     True.intro⟩

public theorem win_601028_8000004080008001 : Winning 28 0x601028 0x8000004080008001 :=
  nodePacked 47 1 false
    [(0x3000020000002002, .force 6 9 (.force 7 4 (.fork 37 52 53))),
    (0x4fff7dbf7f9f4d94, .force 9 6 (.force 1 13 (.fork 41 60 61))),
    (0x240, .force 20 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601028_8000800000008201 : Winning 28 0x601028 0x8000800000008201 :=
  nodePacked 31 1 false
    [(0x6df76d7f65076dd6, .force 60 41 (.force 23 20 (.force 19 27 (.fork 28 25 44)))),
    (0x1000120010080000, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x20800800a900000, .force 26 16 (.force 30 18 (.force 28 29 (.fork 60 41 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601028_8000800020008040 : Winning 28 0x601028 0x8000800020008040 :=
  nodePacked 31 0 false
    [(0x7ff7773745076f97, .force 23 20 (.force 19 27 (.force 51 35 (.fork 25 28 38)))),
    (0x808c81a980000, .force 37 53 (.force 60 41 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 16 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601028_8000800020008200 : Winning 28 0x601028 0x8000800020008200 :=
  nodePacked 31 0 false
    [(0x7ff7773745076dd7, .force 23 20 (.force 19 27 (.force 51 35 (.fork 25 28 38)))),
    (0x808c81a980000, .force 41 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 0 8 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601028_8000804000008001 : Winning 28 0x601028 0x8000804000008001 :=
  nodePacked 31 1 false
    [(0x7fcf7f9f7f9f6d06, .force 6 9 (.force 7 4 (.fork 37 52 53))),
    (0x300020000002d0, .force 23 20 (.force 60 41 (.force 19 27 (.fork 28 25 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601041_400000a202 : Winning 28 0x601041 0x400000a202 :=
  nodePacked 5 2 false
    [(0xffffffbfff9f4c0c, .fork 4 7 8),
    (0x190, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 63 42 (.fork 29 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601041_400000a220 : Winning 28 0x601041 0x400000a220 :=
  nodePacked 1 2 false
    [(0xc00004000000088c, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))),
    (0x3ffffbbfff9f4510, .force 2 3 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_601041_400400c200 : Winning 28 0x601041 0x400400c200 :=
  nodePacked 50 1 false
    [(0xffeaff0ffb0f200e, .force 20 23 (.force 4 8 (.force 52 36 (.fork 7 5 37)))),
    (0x10009000000db0, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x900000, .force 42 63 (.force 2 62 (.force 34 18 (.force 8 4 (.force 25 59 (.fork 17 29 51))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206011001_1001000080440008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206011001_1020080440008,
     True.intro⟩

public theorem win_601041_400400000c200 : Winning 28 0x601041 0x400400000c200 :=
  nodePacked 26 1 false
    [(0xffebff0ffb0f200e, .force 4 8 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0x1000b000900db0, .force 31 16 (.force 30 18 (.force 63 42 (.fork 29 28 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601041_8000004082008000 : Winning 28 0x601041 0x8000004082008000 :=
  nodePacked 47 1 false
    [(0x320002000000020e, .force 4 8 (.force 7 5 (.force 52 37 (.fork 20 23 36)))),
    (0x4dff7dbf7d9f6db0, .force 3 9 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601041_8000804002008000 : Winning 28 0x601041 0x8000804002008000 :=
  nodePacked 31 1 false
    [(0x320002000000020e, .force 4 8 (.force 7 5 (.force 52 37 (.fork 20 23 36)))),
    (0x4dff7dbf7d9f6db0, .force 3 9 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601048_8000000800211 : Winning 28 0x601048 0x8000000800211 :=
  nodePacked 17 1 false
    [(0xeff7edffcd15eda6, .force 25 29 (.force 60 41 (.fork 28 19 44))),
    (0x12080000, .force 41 60 (.force 1 61 (.force 33 49 (.force 37 45 (.force 48 18 (.force 15 26 (.fork 7 11 52))))))),
    (0x1000120000000000, .force 25 29 (.force 19 28 (.force 18 16 (.force 48 33 (.force 24 36 (.fork 26 27 30))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_621048_8000020800211,
     True.intro⟩

public theorem win_601088_80044400000010 : Winning 28 0x601088 0x80044400000010 :=
  nodePacked 46 0 false
    [(0x7f7fb3bbdf0fef67, .force 63 29 (.fork 23 20 43)),
    (0x8000080020900000, .force 15 11 (.force 14 13 (.force 30 62 (.fork 60 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_80444000000010 : Winning 28 0x601088 0x80444000000010 :=
  nodePacked 34 0 false
    [(0x10000000008801, .force 9 6 (.force 41 60 (.force 25 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))))),
    (0x20002000006766, .force 11 15 (.force 23 20 (.force 43 63 (.force 41 60 (.force 26 56 (.force 31 16 (.fork 27 19 59))))))),
    (0xff4fbb9bff9f0000, .force 6 9 (.force 15 11 (.force 14 13 (.force 10 2 (.force 5 0 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601101_4070010 : Winning 28 0x601101 0x4070010 :=
  nodePacked 19 1 false
    [(0x77fffbffe990eeee, .force 42 63 (.fork 25 28 59)),
    (0x12000000, .force 20 23 (.force 42 63 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x8800040000000000, .force 20 23 (.force 60 40 (.fork 28 25 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601101_40b0010 : Winning 28 0x601101 0x40b0010 :=
  nodePacked 18 1 false
    [(0x333bbbbf990eeea, .force 42 63 (.force 2 62 (.force 25 59 (.force 34 50 (.fork 38 46 51))))),
    (0x40000000004, .force 20 23 (.force 60 40 (.force 41 3 (.force 44 28 (.force 38 35 (.force 51 25 (.fork 54 6 57))))))),
    (0xeccc404402000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 1 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x1000000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601410_2004008021 : Winning 28 0x601410 0x2004008021 :=
  nodePacked 48 1 false
    [(0xffeeffcffa0f6bce, .force 20 23 (.fork 36 24 52)),
    (0x10001000900000, .force 38 55 (.force 54 6 (.force 51 25 (.force 60 57 (.force 44 28 (.fork 41 3 35)))))),
    (0x1000000, .force 38 55 (.force 20 23 (.force 52 36 (.force 60 56 (.force 44 28 (.fork 41 3 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601410_1002000008021 : Winning 28 0x601410 0x1002000008021 :=
  nodePacked 26 1 false
    [(0xff30ff9efb9e2b8a, .force 38 55 (.force 14 50 (.fork 6 2 54))),
    (0xce004100004044, .force 16 31 (.force 18 30 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2608280_8004000081048,
     True.intro⟩

public theorem win_601410_80002000008021 : Winning 28 0x601410 0x80002000008021 :=
  nodePacked 26 1 false
    [(0x7f0e7f4f62066b4e, .force 16 31 (.force 20 23 (.force 36 52 (.fork 24 28 48)))),
    (0x8071809099990080, .force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200c_2000200020000003 : Winning 28 0x60200c 0x2000200020000003 :=
  nodePacked 12 4 false
    [(0xdfffdfffdf9f09b0, .force 6 9 (.fork 14 10 15)),
    (0xc640, .force 20 23 (.force 60 41 (.force 28 44 (.force 16 24 (.force 26 31 (.force 18 30 (.fork 19 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200c_2000220020000001 : Winning 28 0x60200c 0x2000220020000001 :=
  nodePacked 37 1 false
    [(0xdf0fdd8fdf0f5b02, .force 53 5 (.force 20 23 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0xe0005000000470, .force 20 23 (.force 62 42 (.force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.fork 14 12 46))))))),
    (0x10000000908080, .force 5 53 (.force 9 1 (.force 6 12 (.force 10 14 (.force 8 11 (.force 42 62 (.fork 25 49 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200c_2000220220000000 : Winning 28 0x60200c 0x2000220220000000 :=
  nodePacked 37 0 false
    [(0xc0000c0000900001, .force 5 53 (.force 7 52 (.force 9 1 (.fork 6 4 12)))),
    (0x1fffd1dddf0fdff2, .force 23 20 (.force 63 43 (.fork 42 0 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200c_2000222020000000 : Winning 28 0x60200c 0x2000222020000000 :=
  nodePacked 33 0 false
    [(0xc000040000000003, .force 18 48 (.force 20 23 (.force 26 30 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))),
    (0x1fffd9dddf9fdff0, .force 0 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_60200c_2000240020000002 : Winning 28 0x60200c 0x2000240020000002 :=
  nodePacked 38 0 false
    [(0xdfbfdbbfdf9f09b1, .force 6 54 (.force 12 9 (.fork 14 10 15))),
    (0x4000000000d640, .force 23 20 (.force 55 4 (.force 63 43 (.force 51 59 (.force 35 19 (.fork 41 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_623 : Winning 28 0x602048 0x623 :=
  nodePacked 15 2 false
    [(0xef2ffe2fff0f4004, .force 23 20 (.force 38 54 (.force 55 4 (.fork 7 11 39)))),
    (0xd000d000801110, .force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))),
    (0x1000010000100080, .force 14 12 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_605021_74c,
     True.intro⟩

public theorem win_602048_722 : Winning 28 0x602048 0x722 :=
  nodePacked 11 0 false
    [(0xeefefcddba9b5015, .force 15 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))),
    (0x1101032245040080, .force 23 20 (.force 38 54 (.force 43 63 (.force 27 59 (.force 19 31 (.force 51 35 (.fork 25 12 28)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602848_8722,
     True.intro⟩

public theorem win_602048_b22 : Winning 28 0x602048 0xb22 :=
  nodePacked 10 0 false
    [(0xc8000c0000000001, .force 14 2 (.force 12 15 (.force 20 23 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))),
    (0x8004004, .force 23 20 (.force 43 63 (.force 38 54 (.force 55 4 (.force 39 7 (.force 35 47 (.fork 41 44 60))))))),
    (0x37fff3fff70f9090, .force 2 14 (.force 23 20 (.force 63 43 (.fork 42 0 62)))),
    (0x900000, .force 2 14 (.force 42 62 (.force 0 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_e22 : Winning 28 0x602048 0xe22 :=
  nodePacked 8 0 false
    [(0x7f0ff3bfff0f4084, .force 23 20 (.force 38 54 (.force 4 55 (.force 0 12 (.fork 63 42 43))))),
    (0xf0004000001010, .force 23 20 (.force 60 41 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x80000c0000900000, .force 41 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 12 25 (.fork 4 0 55))))))]
    [0, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602148_e23,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602148_8e22,
     True.intro⟩

public theorem win_602048_8622 : Winning 28 0x602048 0x8622 :=
  nodePacked 0 2 false
    [(0xeffffcffff0f5094, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 63 42 (.force 38 54 (.force 55 4 (.force 51 59 (.force 19 35 (.fork 25 12 28))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602049_8722,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602049_8e22,
     True.intro⟩

public theorem win_602048_4000100222 : Winning 28 0x602048 0x4000100222 :=
  nodePacked 37 0 false
    [(0xe002010222020001, .force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0xffddc9ddd8ddd94, .force 41 60 (.force 45 33 (.force 29 61 (.fork 25 17 49)))),
    (0x1000220000000000, .force 7 52 (.force 15 11 (.force 25 49 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_4000800222 : Winning 28 0x602048 0x4000800222 :=
  nodePacked 37 0 false
    [(0xffddd9ddd1ddd95, .force 41 60 (.force 45 33 (.force 29 61 (.fork 25 17 49)))),
    (0xe002000222020000, .force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x1000220000000000, .force 25 49 (.force 17 29 (.force 19 28 (.force 18 16 (.force 48 33 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_44000000222 : Winning 28 0x602048 0x44000000222 :=
  nodePacked 26 0 false
    [(0xeeeeb999bb9b5515, .force 41 60 (.force 11 56 (.force 15 7 (.force 18 30 (.fork 48 33 37))))),
    (0x1111022200008880, .force 30 18 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0x40040000, .force 41 60 (.force 23 20 (.force 31 16 (.force 11 56 (.force 15 7 (.fork 63 43 47))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1488009_8088000010110000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1488009_8808000010110000,
     True.intro⟩

public theorem win_602048_2002002020002 : Winning 28 0x602048 0x2002002020002 :=
  nodePacked 33 0 false
    [(0xff0dff9dfd9d0505, .force 38 54 (.force 4 55 (.force 7 5 (.force 15 11 (.fork 12 9 14))))),
    (0xf000400000dab0, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_2002202000002 : Winning 28 0x602048 0x2002202000002 :=
  nodePacked 17 0 false
    [(0xf0000d0000900005, .force 38 54 (.force 4 55 (.force 7 5 (.force 15 11 (.fork 12 9 14))))),
    (0xffdd0ddfd0ddfb0, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x200000000000, .force 41 60 (.force 12 9 (.force 15 14 (.force 7 11 (.force 4 5 (.fork 38 54 55))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_622048_2022202000002,
     True.intro⟩

public theorem win_602048_400400000d000 : Winning 28 0x602048 0x400400000d000 :=
  nodePacked 26 0 false
    [(0xcff3cdbf099a0fb5, .force 31 16 (.force 41 60 (.force 61 1 (.force 29 45 (.fork 30 18 28))))),
    (0x2000f0050002, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x3000120000000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1488009_800800e001000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1488009_800c00e000000,
     True.intro⟩

public theorem win_602048_1000004000000222 : Winning 28 0x602048 0x1000004000000222 :=
  nodePacked 63 0 false
    [(0x6ffff7bfff0fdd95, .fork 23 20 43),
    (0x100000, .force 43 23 (.force 42 0 (.force 40 41 (.force 2 62 (.force 14 10 (.force 15 12 (.force 47 31 (.force 37 32 (.fork 7 11 52))))))))),
    (0x80000800000, .force 42 0 (.force 2 62 (.force 14 10 (.force 15 12 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_2202002002000000 : Winning 28 0x602048 0x2202002002000000 :=
  nodePacked 53 0 false
    [(0xdd15ff9dfd9dcd05, .force 9 12 (.force 5 1 (.force 4 7 (.fork 38 54 55)))),
    (0xc80042000210b2, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 10 14 (.fork 58 26 48)))))),
    (0x200, .force 41 60 (.force 23 20 (.force 63 43 (.force 48 58 (.force 18 33 (.force 26 30 (.force 0 42 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_4000004000000222 : Winning 28 0x602048 0x4000004000000222 :=
  nodePacked 26 0 false
    [(0xbfffffbf0100dd95, .force 30 18 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0xba9b0000, .force 41 60 (.force 11 56 (.force 15 7 (.force 18 30 (.fork 48 33 37))))),
    (0x40040000, .force 23 20 (.force 31 16 (.force 63 43 (.force 15 47 (.force 11 7 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_8000004000000222 : Winning 28 0x602048 0x8000004000000222 :=
  nodePacked 25 0 false
    [(0x7fffbfbf4000cd95, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x40000d951000, .force 60 41 (.force 29 17 (.force 45 61 (.force 30 15 (.fork 28 19 31))))),
    (0xb00a0000, .force 20 23 (.force 41 60 (.force 37 49 (.force 33 45 (.force 7 52 (.force 15 11 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_d044 : Winning 28 0x602088 0xd044 :=
  nodePacked 10 0 false
    [(0xcf0ffddfff9f0911, .force 37 52 (.force 5 53 (.force 1 9 (.fork 41 60 61)))),
    (0xf0022000000222, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))),
    (0x1000000000000000, .force 37 52 (.force 5 53 (.force 1 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000000000000000, .force 37 52 (.force 5 53 (.force 1 9 (.force 41 60 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_d440 : Winning 28 0x602088 0xd440 :=
  nodePacked 2 0 false
    [(0x2, .force 23 20 (.force 63 43 (.fork 42 0 62))),
    (0x3ffffbffff9f0b30, .force 0 1 (.fork 42 62 63)),
    (0xc000040000000000, .force 41 60 (.fork 1 0 61))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60208c_d441,
     True.intro⟩

public theorem win_602088_2000200070000000 : Winning 28 0x602088 0x2000200070000000 :=
  nodePacked 31 0 false
    [(0x5fff57ff0e0e5777, .force 15 11 (.force 23 20 (.fork 63 43 47))),
    (0x8000880001918800, .force 60 41 (.force 37 52 (.force 5 53 (.force 9 1 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_20002000b0000000 : Winning 28 0x602088 0x20002000b0000000 :=
  nodePacked 30 0 false
    [(0x4eff5dff0b9b5777, .force 26 18 (.force 11 15 (.fork 41 56 60))),
    (0x9100820004048800, .force 37 52 (.force 5 53 (.force 9 1 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_2000222000000002 : Winning 28 0x602088 0x2000222000000002 :=
  nodePacked 33 0 false
    [(0xdc3fdd9df99f0005, .force 15 11 (.force 12 14 (.force 6 9 (.force 4 5 (.fork 38 54 55))))),
    (0x3c0004000005f70, .force 20 23 (.force 18 48 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))))),
    (0x6008000, .force 23 20 (.force 48 18 (.force 55 39 (.force 38 4 (.force 54 6 (.force 63 43 (.fork 53 52 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_2000222020000000 : Winning 28 0x602088 0x2000222020000000 :=
  nodePacked 33 0 false
    [(0xdc3fdd9dd99f0007, .force 15 11 (.force 12 14 (.force 6 9 (.force 4 5 (.fork 38 54 55))))),
    (0x3c0004002005770, .force 18 48 (.force 23 20 (.force 63 43 (.force 15 11 (.force 26 30 (.fork 31 16 47)))))),
    (0x4008800, .force 23 20 (.force 48 18 (.force 55 39 (.force 38 4 (.force 54 6 (.force 63 43 (.fork 53 52 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_2022200020000000 : Winning 28 0x602088 0x2022200020000000 :=
  nodePacked 57 0 false
    [(0xdd1ddfbfdf9f0007, .force 15 11 (.force 12 14 (.force 6 9 (.force 4 5 (.fork 38 54 55))))),
    (0xc000400000df70, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_2202200020000000 : Winning 28 0x602088 0x2202200020000000 :=
  nodePacked 53 0 false
    [(0xddcddfdfdf9fdf57, .fork 37 5 52),
    (0x10002000000020, .force 15 11 (.force 12 14 (.force 6 9 (.force 38 54 (.force 23 20 (.fork 55 4 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_603001_4002000070 : Winning 28 0x603001 0x4002000070 :=
  nodePacked 7 1 false
    [(0xc00404000400cc0e, .force 20 23 (.force 52 37 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 48 36 56)))))),
    (0x3ffbfbbff99f0300, .force 15 14 (.force 3 11 (.force 2 1 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_603001_40020000b0 : Winning 28 0x603001 0x40020000b0 :=
  nodePacked 6 1 false
    [(0xce0e, .force 20 23 (.force 60 40 (.force 63 42 (.force 61 62 (.fork 29 45 46))))),
    (0xffffffbffd9f0100, .force 14 15 (.force 2 10 (.fork 3 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_605001_4000008070 : Winning 28 0x605001 0x4000008070 :=
  nodePacked 7 1 false
    [(0xfffb0bf9f0f2f0e, .force 20 23 (.force 60 40 (.force 63 42 (.force 46 29 (.fork 62 30 61))))),
    (0x900000, .force 42 63 (.force 2 62 (.force 3 1 (.force 52 37 (.force 60 41 (.force 48 56 (.force 32 16 (.force 33 18 (.force 28 44 (.force 35 34 (.fork 19 25 51))))))))))),
    (0xe0004c0060000000, .force 20 23 (.force 52 37 (.force 60 40 (.force 28 44 (.force 16 24 (.fork 48 32 56)))))),
    (0x1000030000000000, .force 20 23 (.force 37 52 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.force 16 31 (.force 24 28 (.fork 48 32 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605001_40000080d0 : Winning 28 0x605001 0x40000080d0 :=
  nodePacked 5 1 false
    [(0x3000030000900006, .force 53 37 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.force 16 31 (.fork 48 32 58))))))),
    (0x4fefb0abff0f2700, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x10481400000000, .force 42 63 (.force 2 62 (.force 3 1 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 20 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 19 25 (.force 18 17 (.fork 26 30 31)))))))]
    [3, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605021_40000080d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605021_40000088d0,
     True.intro⟩

end TicTacToe.Qubic
