module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_408000400000 : Winning 30 0x200003 0x408000400000 :=
  nodePacked 37 2 false
    [(0x7bde3b5f7b9e7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 3 2 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000000100 : Winning 30 0x200003 0x420000000100 :=
  nodePacked 37 2 false
    [(0x7bde39df7bde70dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000004000e20, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59)))))))),
    (0x8401840080010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000002000 : Winning 30 0x200003 0x420000002000 :=
  nodePacked 48 2 false
    [(0xa104e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff4adb0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000008000 : Winning 30 0x200003 0x420000008000 :=
  nodePacked 12 2 false
    [(0x777739bb5ddd6eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x80000000000110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))))))),
    (0x88088404a0020000, .force 3 2 (.force 6 9 (.force 4 8 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x2000000, .force 4 8 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))))),
    (0x4000000000, .force 8 4 (.force 2 3 (.force 42 63 (.force 25 59 (.force 17 29 (.force 22 62 (.force 19 28 (.force 18 16 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000100000 : Winning 30 0x200003 0x420000100000 :=
  nodePacked 15 2 false
    [(0x100000000007adc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xfeffbdfffbcf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420000800000 : Winning 30 0x200003 0x420000800000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0bdf0ff58fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 24 27 (.force 12 36 (.fork 51 34 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420008000000 : Winning 30 0x200003 0x420008000000 :=
  nodePacked 12 2 false
    [(0xe66c, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x910, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xffffbdfff7df0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420020000000 : Winning 30 0x200003 0x420020000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 32 47 (.fork 48 16 50))))))))),
    (0x910, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x10000000400a0a0, .force 4 8 (.force 3 2 (.force 38 55 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0xfeffbdffdbdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420080000000 : Winning 30 0x200003 0x420080000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0bdf07fd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_420100000000 : Winning 30 0x200003 0x420100000000 :=
  nodePacked 15 2 false
    [(0x7bde39de7bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842080010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_422000000000 : Winning 30 0x200003 0x422000000000 :=
  nodePacked 33 2 false
    [(0x50001000d000c, .force 17 49 (.force 25 29 (.force 51 34 (.force 42 63 (.force 12 38 (.fork 8 4 59)))))),
    (0xfff0ad90ffd0fff0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000020000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36)))))))))))),
    (0x104c00000000, .force 17 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000000000000, .force 17 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 25 29 (.force 26 31 (.force 24 27 (.force 42 63 (.force 12 36 (.fork 8 4 59))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_428000000000 : Winning 30 0x200003 0x428000000000 :=
  nodePacked 12 2 false
    [(0x7777b93bddddeeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8888044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440000000100 : Winning 30 0x200003 0x440000000100 :=
  nodePacked 25 2 false
    [(0xdfdd009bdddddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020bb2000002220, .force 3 2 (.force 17 29 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))),
    (0x2000020020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 28 19 (.force 16 24 (.force 48 32 (.force 18 33 (.fork 26 30 31)))))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000000800000,
     True.intro⟩

public theorem win_200003_440000002000 : Winning 30 0x200003 0x440000002000 :=
  nodePacked 38 2 false
    [(0x8000000000004, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x9ff309b3dd91cff0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 4 55 (.force 41 61 (.force 44 35 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 36 (.force 6 54 (.fork 7 5 37))))))))),
    (0x4004900c004e0000, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.fork 3 2 6)))))),
    (0x2000220020000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440000008000 : Winning 30 0x200003 0x440000008000 :=
  nodePacked 38 2 false
    [(0x400080000040000c, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))),
    (0x9ff309b3dd916ff0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0xc100c220e1000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0x2000220000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 17 29 (.fork 49 13 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440008000000 : Winning 30 0x200003 0x440008000000 :=
  nodePacked 38 2 false
    [(0x4004100c80cc000c, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x9ff309b35511eff0, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0x2008a20020020000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440020000000 : Winning 30 0x200003 0x440020000000 :=
  nodePacked 38 2 false
    [(0x4000000000400004, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.force 6 3 (.fork 5 7 13))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x80000000000110, .force 41 61 (.force 35 44 (.force 3 2 (.force 22 60 (.force 51 19 (.force 6 54 (.fork 12 9 25))))))),
    (0x1f7709b7dd97cee0, .force 41 61 (.force 4 55 (.force 3 2 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x2008200000002000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x900802080000, .force 41 61 (.force 4 55 (.force 3 2 (.force 22 60 (.force 6 54 (.fork 12 8 9)))))),
    (0x20000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 13 49 (.fork 15 10 14)))))))))]
    [12, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8000802100000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8000840100000000,
     True.intro⟩

public theorem win_200003_440100000000 : Winning 30 0x200003 0x440100000000 :=
  nodePacked 37 2 false
    [(0xdddd999adddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8880000000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8808000000800000,
     True.intro⟩

public theorem win_200003_448000000000 : Winning 30 0x200003 0x448000000000 :=
  nodePacked 38 2 false
    [(0x400000000040000c, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x9ff30933dd91eff0, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 20 23 (.force 7 5 (.fork 52 36 37)))))))),
    (0x200cb20c200e0000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000000100 : Winning 30 0x200003 0x480000000100 :=
  nodePacked 37 2 false
    [(0xddddb0dddddddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20040000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202030222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000002000 : Winning 30 0x200003 0x480000002000 :=
  nodePacked 48 2 false
    [(0xa008e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff43770ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480000008000 : Winning 30 0x200003 0x480000008000 :=
  nodePacked 25 2 false
    [(0xdddcb5ddd9dd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2223022204002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480008000000 : Winning 30 0x200003 0x480008000000 :=
  nodePacked 11 2 false
    [(0xc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x7bde33df73de3310, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x42084200000c4e0, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8001000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480020000000 : Winning 30 0x200003 0x480020000000 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x800000000000510, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x800a8a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0xf7ffb7ffd7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480080000000 : Winning 30 0x200003 0x480080000000 :=
  nodePacked 37 2 false
    [(0xdfdd95dd7ddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_480100000000 : Winning 30 0x200003 0x480100000000 :=
  nodePacked 25 2 false
    [(0xdddd31dcdddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222822200002220, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_482000000000 : Winning 30 0x200003 0x482000000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x80000000800a9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0xf7ffb7dff7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_488000000000 : Winning 30 0x200003 0x488000000000 :=
  nodePacked 35 2 false
    [(0xc, .force 41 61 (.force 38 44 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))))),
    (0x8000000000001110, .force 3 2 (.force 51 19 (.force 17 34 (.force 41 61 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))),
    (0x77f3b303ddd1eee0, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59))))))),
    (0x80c0434220e0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x4000000000, .force 3 2 (.force 19 51 (.force 41 61 (.force 22 60 (.force 25 28 (.force 17 29 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000000108 : Winning 30 0x200003 0x800000000108 :=
  nodePacked 51 2 false
    [(0x77773bbbddddeca4, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001050, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x422020200, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000002008 : Winning 30 0x200003 0x800000002008 :=
  nodePacked 51 2 false
    [(0x7f7703bb5d5d4ee4, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x7044a2829110, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x8080080000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000100100 : Winning 30 0x200003 0x800000100100 :=
  nodePacked 37 2 false
    [(0xdddd7dddddcddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000002000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020220022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000102000 : Winning 30 0x200003 0x800000102000 :=
  nodePacked 51 2 false
    [(0x7002a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xfff07fd1fdc0dff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000400100 : Winning 30 0x200003 0x800000400100 :=
  nodePacked 37 2 false
    [(0xcddd7ddddd9dded4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020220022008, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000002000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800000402000 : Winning 30 0x200003 0x800000402000 :=
  nodePacked 51 2 false
    [(0x4003088b000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0xbff47370ff90dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59)))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 53 57 (.fork 63 58 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800002000008 : Winning 30 0x200003 0x800002000008 :=
  nodePacked 51 2 false
    [(0xc27002100000004, .force 34 17 (.force 41 61 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0x41d01090fd99fcf0, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 63 42 (.fork 53 57 58)))))),
    (0x604e00060100, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x32000b0000400200, .force 17 34 (.force 49 33 (.force 48 50 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x8000040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800002100000 : Winning 30 0x200003 0x800002100000 :=
  nodePacked 48 2 false
    [(0x73de7bde79ce7edc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8c20042084008120, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800002400000 : Winning 30 0x200003 0x800002400000 :=
  nodePacked 37 2 false
    [(0x1000100010004, .force 5 53 (.force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x33de7bde69967ed8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8c20000000000120, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x4000040084008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1081000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1080001001000,
     True.intro⟩

public theorem win_200003_800008000004 : Winning 30 0x200003 0x800008000004 :=
  nodePacked 25 3 false
    [(0xdddd7dddd5dddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800008000008 : Winning 30 0x200003 0x800008000008 :=
  nodePacked 25 2 false
    [(0xdddd7dddd5ddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 43 40 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800008100000 : Winning 30 0x200003 0x800008100000 :=
  nodePacked 25 2 false
    [(0xdddd7dddd5cddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800008400000 : Winning 30 0x200003 0x800008400000 :=
  nodePacked 25 2 false
    [(0x77773bbbd59defec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888444400001010, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800020000008 : Winning 30 0x200003 0x800020000008 :=
  nodePacked 37 2 false
    [(0x7bde7bde5bde7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_82000000102,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_82000000104,
     True.intro⟩

public theorem win_200003_800020100000 : Winning 30 0x200003 0x800020100000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0xfff07ff0dfc8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800020400000 : Winning 30 0x200003 0x800020400000 :=
  nodePacked 37 2 false
    [(0xdfdd5dddcd95dddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 3 2 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x20022202120a2200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800080000004 : Winning 30 0x200003 0x800080000004 :=
  nodePacked 15 3 false
    [(0xf9d079d970dd1098, .force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))),
    (0x22e000402026760, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56))))))))),
    (0x2000000800, .force 5 10 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))))))),
    (0x40106020d000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800080000008 : Winning 30 0x200003 0x800080000008 :=
  nodePacked 15 2 false
    [(0xdfdd5ddd7ddd4094, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x420, .force 63 42 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.force 17 25 (.force 49 33 (.force 57 53 (.fork 51 34 54))))))))),
    (0x2023b40, .force 5 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))),
    (0x2022222200000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800080100000 : Winning 30 0x200003 0x800080100000 :=
  nodePacked 15 2 false
    [(0x18dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 37 52 (.force 48 26 (.fork 33 18 45))))))),
    (0xffff7fff7fcf4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800080400000 : Winning 30 0x200003 0x800080400000 :=
  nodePacked 15 2 false
    [(0x40000400000018dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 42 63 (.force 40 43 (.force 45 33 (.fork 60 20 30))))))))),
    (0xbfff7bff7f9f4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800100000008 : Winning 30 0x200003 0x800100000008 :=
  nodePacked 37 2 false
    [(0xcddd7ddcdd9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))))),
    (0x22022000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x3200020200400000, .force 63 42 (.force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 29 46 (.fork 25 17 49))))))),
    (0x2000000000000, .force 63 42 (.force 5 53 (.force 15 10 (.force 61 41 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 12 14 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 42 43 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800100100000 : Winning 30 0x200003 0x800100100000 :=
  nodePacked 37 2 false
    [(0xdddd7ddcddcddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 26 48 (.fork 11 7 56))))))),
    (0x2202020222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800100400000 : Winning 30 0x200003 0x800100400000 :=
  nodePacked 37 2 false
    [(0xdddd5ddedd9ddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_802000100000 : Winning 30 0x200003 0x802000100000 :=
  nodePacked 25 2 false
    [(0x77f73b9b5dcd6eec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800000080009110, .force 61 41 (.force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0x8404420020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 8 4 59))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400000011000,
     True.intro⟩

public theorem win_200003_808000000004 : Winning 30 0x200003 0x808000000004 :=
  nodePacked 37 3 false
    [(0xdddd7555dddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 42 63 (.fork 38 44 46))))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 16 32 (.force 3 18 (.force 22 60 (.fork 7 11 52)))))))))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20088800000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20880800000000,
     True.intro⟩

public theorem win_200003_808000000008 : Winning 30 0x200003 0x808000000008 :=
  nodePacked 51 2 false
    [(0x77773333ddddeda4, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001050, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 9 57 (.fork 13 5 37)))))),
    (0x422020200, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56)))))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800000008000808,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800080008000008,
     True.intro⟩

public theorem win_200003_808000100000 : Winning 30 0x200003 0x808000100000 :=
  nodePacked 35 2 false
    [(0x12440000204c220c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0xcdb35d73dd81ddf0, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x8000402020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x2000220000000000, .force 42 63 (.force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_808000400000 : Winning 30 0x200003 0x808000400000 :=
  nodePacked 35 2 false
    [(0x57770937d51d6e6c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0x8800004000009110, .force 3 2 (.force 51 19 (.force 17 34 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x2080720008800080, .force 42 63 (.force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))))),
    (0x40020020000, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))),
    (0x2000000, .force 3 2 (.force 19 51 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 38 (.force 12 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))))))))),
    (0x8000000000000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 38 (.force 36 32 (.force 12 28 (.force 8 4 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_808800000000 : Winning 30 0x200003 0x808800000000 :=
  nodePacked 43 2 false
    [(0x80000c, .force 41 61 (.fork 42 40 63)),
    (0x7fff7377ff5ffff0, .force 3 2 (.fork 63 23 42)),
    (0x40000000000, .force 41 61 (.force 3 2 (.force 22 60 (.fork 23 20 63)))),
    (0x8000000000000000, .force 41 61 (.force 3 2 (.force 60 22 (.fork 40 20 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820000000100 : Winning 30 0x200003 0x820000000100 :=
  nodePacked 17 2 false
    [(0x3000b0005000c, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff47df0ffd8fef0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x8000400000000, .force 2 3 (.force 33 49 (.force 25 29 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820000002000 : Winning 30 0x200003 0x820000002000 :=
  nodePacked 48 2 false
    [(0x7bde70de7bde5bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x84200d0084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820000100000 : Winning 30 0x200003 0x820000100000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff07df0ffc8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820000800000 : Winning 30 0x200003 0x820000800000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0xfff07df0ff58fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820002000000 : Winning 30 0x200003 0x820002000000 :=
  nodePacked 17 2 false
    [(0x2008, .force 63 42 (.force 49 33 (.force 51 34 (.force 48 50 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0xfdf47dd1fdd0ddf0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x3002200010000, .force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 34 51 (.force 38 46 (.force 6 54 (.force 14 10 (.fork 50 18 26))))))))),
    (0x40000, .force 49 33 (.force 51 34 (.force 48 50 (.force 2 3 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))),
    (0x8000800080000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58)))))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))))]
    [2, 9, 57] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20400000008008,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400000008088,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400000008808,
     True.intro⟩

public theorem win_200003_820008000000 : Winning 30 0x200003 0x820008000000 :=
  nodePacked 51 2 false
    [(0x777739bbd5ddefec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444022001010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_820020000000 : Winning 30 0x200003 0x820020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0xfff07df0dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4020004000000004,
     True.intro⟩

end TicTacToe.Qubic
