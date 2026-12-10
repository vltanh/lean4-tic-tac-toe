module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200023_800000004404 : Winning 29 0x200023 0x800000004404 :=
  nodePacked 6 3 false
    [(0x1198, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 4 7 (.force 38 55 (.force 41 61 (.force 22 54 (.force 60 3 (.fork 20 23 40)))))),
    (0xffff7fffffdf8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_842000020000 : Winning 29 0x200023 0x842000020000 :=
  nodePacked 32 2 false
    [(0x400000000040505c, .force 41 61 (.force 16 48 (.force 26 31 (.force 11 56 (.force 9 13 (.fork 10 8 15)))))),
    (0xbffd7bdefd9d0080, .force 3 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2000002002300, .force 3 2 (.force 16 48 (.force 26 31 (.force 41 61 (.force 22 60 (.force 15 10 (.fork 11 7 56))))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x8800, .force 3 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_1000000040018 : Winning 29 0x200023 0x1000000040018 :=
  nodePacked 33 2 false
    [(0xdfdeddddffdbffc4, .force 41 61 (.fork 37 45 53)),
    (0x2020222000000000, .force 13 9 (.force 15 10 (.force 17 49 (.force 25 29 (.force 12 14 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4020000400008 : Winning 29 0x200023 0x4020000400008 :=
  nodePacked 60 2 false
    [(0x6bda71defb1e7bd4, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x4008400, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 63 42 62)))))),
    (0x421882100810000, .force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.fork 63 42 62))))),
    (0x8000040000000000, .force 40 20 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 15 10 (.fork 45 30 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10000000000444 : Winning 29 0x200023 0x10000000000444 :=
  nodePacked 14 3 false
    [(0xdd0ddddddddd9998, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39)))))))),
    (0x2e2002202020000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x2000220020000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 13 9 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10000000004404 : Winning 29 0x200023 0x10000000004404 :=
  nodePacked 6 3 false
    [(0x3398, .force 41 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0xffefffffffdf8800, .force 9 13 (.force 12 3 (.fork 4 7 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10000000100410 : Winning 29 0x200023 0x10000000100410 :=
  nodePacked 36 2 false
    [(0xfcf60ceff4ffbc4, .force 42 63 (.force 41 61 (.force 40 43 (.force 32 44 (.fork 37 47 53))))),
    (0x2000000000000008, .force 37 53 (.force 38 39 (.force 13 9 (.force 49 25 (.force 17 33 (.force 34 51 (.fork 42 46 63))))))),
    (0xd0009f0100800000, .force 37 53 (.force 38 39 (.force 3 2 (.force 13 9 (.force 25 49 (.force 17 29 (.fork 51 12 34))))))),
    (0x2000000000, .force 3 2 (.force 63 42 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))),
    (0x20000000000000, .force 3 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 63 42 (.force 12 46 (.force 48 24 (.force 33 18 (.fork 17 25 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10000004100010 : Winning 29 0x200023 0x10000004100010 :=
  nodePacked 36 2 false
    [(0xde0dddcfd9cdd5cc, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x100200022022a00, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.fork 40 43 44))))),
    (0x20002000000000, .force 3 2 (.force 13 9 (.force 61 41 (.force 45 29 (.force 15 10 (.force 60 30 (.fork 63 42 62))))))),
    (0x20c2020000000000, .force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 10 15 (.force 12 24 (.fork 9 6 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10040000100010 : Winning 29 0x200023 0x10040000100010 :=
  nodePacked 36 2 false
    [(0xdd0dd9cdfdcdddcc, .force 41 61 (.force 37 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002200, .force 3 2 (.force 15 10 (.force 41 61 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x22c2220202020000, .force 15 10 (.force 13 9 (.force 12 14 (.force 48 24 (.fork 37 26 53))))),
    (0x2000000000, .force 3 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10040004000400 : Winning 29 0x200023 0x10040004000400 :=
  nodePacked 58 2 false
    [(0xd90dd9ddd9ddd9dc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x22c0220022002200, .force 3 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x22002200020000, .force 9 13 (.force 3 2 (.force 6 12 (.force 41 61 (.force 22 60 (.force 4 7 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10041000000010 : Winning 29 0x200023 0x10041000000010 :=
  nodePacked 20 2 false
    [(0x1000030000c0000c, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0xefeff8efff0fffc0, .force 3 2 (.force 22 23 (.fork 60 40 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10070000000000 : Winning 29 0x200023 0x10070000000000 :=
  nodePacked 43 2 false
    [(0xc, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x4000000000403b50, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 3 2 23)))))),
    (0xbfeff0ffff9f4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 3 2 (.force 63 23 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100e0000000000 : Winning 29 0x200023 0x100e0000000000 :=
  nodePacked 40 2 false
    [(0x10110c010c050cc, .force 60 20 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 15 10 (.fork 45 30 61))))))),
    (0x1000000000100010, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0xee2ee03fef0f0d00, .force 20 60 (.force 9 13 (.force 22 23 (.force 3 2 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))),
    (0x2200, .force 37 53 (.force 15 10 (.force 60 20 (.force 26 48 (.force 16 31 (.force 30 45 (.force 18 22 (.force 17 19 (.force 34 51 (.fork 2 3 50)))))))))),
    (0xc0000000008000, .force 20 60 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.force 24 56 (.force 48 36 (.fork 16 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20020000000410 : Winning 29 0x200023 0x20020000000410 :=
  nodePacked 17 2 false
    [(0xffddddddddddd9cc, .force 25 29 (.force 49 33 (.fork 13 9 37))),
    (0x202022002200, .force 34 51 (.force 3 2 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 25 29 (.force 9 13 (.force 3 2 (.force 51 34 (.fork 12 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20040000000410 : Winning 29 0x200023 0x20040000000410 :=
  nodePacked 26 2 false
    [(0x5000800c5044404c, .force 13 9 (.force 16 31 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.fork 48 15 32))))))),
    (0x8fde79d00b9abb80, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.fork 41 60 61)))))),
    (0x1a0010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 22 60 (.force 18 30 (.force 15 7 (.fork 48 33 37))))))),
    (0x1002200000000, .force 16 31 (.force 13 9 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))))))),
    (0x2000020000000000, .force 16 31 (.force 13 9 (.force 3 2 (.force 48 32 (.force 37 15 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20060000000010 : Winning 29 0x200023 0x20060000000010 :=
  nodePacked 48 2 false
    [(0xffde70de7bde7bcc, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x802084008400, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 9 13 (.force 25 29 (.force 12 6 (.fork 51 34 38)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221003_70020010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221003_e0020010000,
     True.intro⟩

public theorem win_200023_40000000000700 : Winning 29 0x200023 0x40000000000700 :=
  nodePacked 11 2 false
    [(0xde9efcde7ade70dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 37 15 53))))),
    (0x121002185018000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x2000030000000000, .force 37 53 (.force 3 2 (.force 42 63 (.force 15 7 (.force 32 47 (.fork 48 16 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000000000e00 : Winning 29 0x200023 0x40000000000e00 :=
  nodePacked 8 2 false
    [(0x300003400050404c, .force 37 53 (.force 42 63 (.force 25 59 (.force 49 13 (.fork 17 29 33))))),
    (0x4fbff0bfff8fb090, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x80000c0000000000, .force 3 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40002004008000 : Winning 29 0x200023 0x40002004008000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 12 4 (.force 24 36 (.fork 40 43 56))))))))),
    (0xffb4ffd0bb907fd0, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000f400f0000, .force 41 61 (.force 3 2 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40040004000400 : Winning 29 0x200023 0x40040004000400 :=
  nodePacked 58 2 false
    [(0xd90dd9ddd9ddd9dc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2290220022002200, .force 3 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x22002200020000, .force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 39 (.force 59 51 (.fork 57 25 56)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80002004008000 : Winning 29 0x200023 0x80002004008000 :=
  nodePacked 48 2 false
    [(0xf000f0004, .force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 56 52 (.fork 8 24 59)))))))),
    (0x8, .force 32 16 (.force 9 13 (.force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 36 44 (.force 56 52 (.fork 24 8 12))))))))),
    (0xff74ffd0bb907fd0, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000040400000, .force 3 2 (.force 16 32 (.force 18 33 (.force 17 19 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80040000002400 : Winning 29 0x200023 0x80040000002400 :=
  nodePacked 26 2 false
    [(0xff5efbde7bde5bdc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21000100008000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))),
    (0x2080010000, .force 3 2 (.force 41 61 (.force 22 60 (.force 11 56 (.force 7 15 (.force 6 4 (.force 38 54 (.force 35 44 (.force 12 9 (.fork 51 19 25))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80040004000400 : Winning 29 0x200023 0x80040004000400 :=
  nodePacked 58 2 false
    [(0xd90dd9ddd9ddd9dc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x252200222022200, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 53 37 48)))))),
    (0x2000000000, .force 9 13 (.force 3 2 (.force 41 61 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0x2000020000000000, .force 3 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_18c008000_1a00000010001,
     True.intro⟩

public theorem win_200023_100000000000444 : Winning 29 0x200023 0x100000000000444 :=
  nodePacked 14 3 false
    [(0x2022222200000008, .force 13 9 (.force 12 15 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0xdeddddddfddd8090, .force 37 53 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2023b00, .force 41 61 (.force 37 53 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 30 (.force 48 26 (.fork 32 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100000000004404 : Winning 29 0x200023 0x100000000004404 :=
  nodePacked 6 3 false
    [(0x1198, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 41 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0xfeffffffffdf8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100020004020000 : Winning 29 0x200023 0x100020004020000 :=
  nodePacked 11 2 false
    [(0xfefffdfffbdd50dc, .force 9 13 (.fork 10 8 15)),
    (0xa700, .force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100040000400004 : Winning 29 0x200023 0x100040000400004 :=
  nodePacked 62 3 false
    [(0x9cddd9dfdd9dddd8, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x200020002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x222002002020000, .force 61 41 (.force 60 63 (.force 15 10 (.force 45 30 (.fork 13 9 29))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_200042100000000 : Winning 29 0x200023 0x200042100000000 :=
  nodePacked 47 2 false
    [(0x4, .force 13 9 (.force 41 61 (.force 15 10 (.force 31 63 (.force 26 16 (.force 11 56 (.force 14 12 (.force 38 50 (.force 4 55 (.fork 7 3 6)))))))))),
    (0x20000000018d8, .force 61 41 (.force 15 10 (.force 63 31 (.force 60 62 (.force 45 30 (.fork 13 9 29)))))),
    (0xb9fd7bdef99f4100, .force 9 13 (.force 15 10 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x2002200, .force 15 10 (.force 3 2 (.force 11 7 (.force 31 63 (.force 26 16 (.fork 41 56 61)))))),
    (0x4000400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x8000, .force 41 61 (.force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))),
    (0x4400000000400000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_220040000000010 : Winning 29 0x200023 0x220040000000010 :=
  nodePacked 17 2 false
    [(0xfdddfbddddddddcc, .force 49 33 (.force 13 9 (.fork 25 29 37))),
    (0x2022002200, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x2000200000000, .force 61 41 (.force 13 9 (.force 25 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400040000000410 : Winning 29 0x200023 0x400040000000410 :=
  nodePacked 26 2 false
    [(0xfbdefbde7bde7bcc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x1000180018000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x20002000000000, .force 13 9 (.force 3 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400040000010400 : Winning 29 0x200023 0x400040000010400 :=
  nodePacked 26 2 false
    [(0x59dcd9ddf9dcd0dc, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x8002200202022300, .force 41 61 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 37 48 53))))),
    (0x21002000000800, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.fork 38 54 55))))))),
    (0x2200020000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400040000020008 : Winning 29 0x200023 0x400040000020008 :=
  nodePacked 26 2 false
    [(0xfbdefbdffbdd7bd4, .force 15 10 (.fork 37 48 53)),
    (0x1002000008400, .force 16 31 (.force 9 13 (.force 41 61 (.force 25 57 (.force 24 27 (.force 20 28 (.force 23 22 (.force 40 60 (.fork 56 8 11))))))))),
    (0x20000000000000, .force 16 31 (.force 15 10 (.fork 48 32 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400040000040400 : Winning 29 0x200023 0x400040000040400 :=
  nodePacked 26 2 false
    [(0xfbdefbde7bda7bdc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x180018000, .force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x21002000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_400040000100400 : Winning 29 0x200023 0x400040000100400 :=
  nodePacked 26 2 false
    [(0xfbdefbde7bce7bdc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x1000180018000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x20002000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 41 61 (.force 22 60 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_440040000000400 : Winning 29 0x200023 0x440040000000400 :=
  nodePacked 26 2 false
    [(0xbb9afbde7bde7bdc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x1000180018000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x20002000000000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 41 61 (.fork 11 15 56))))))]
    [50, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_238001_8000b00080000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_238001_8000d00080000000,
     True.intro⟩

public theorem win_200023_444000000000400 : Winning 29 0x200023 0x444000000000400 :=
  nodePacked 62 2 false
    [(0xbbbf9fffbdffbdc, .force 61 41 (.fork 63 42 60)),
    (0x3000020004000000, .force 42 63 (.fork 2 3 22)),
    (0x8000000000000000, .force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_18c008000_11b000000000,
     True.intro⟩

public theorem win_200023_444040000000000 : Winning 29 0x200023 0x444040000000000 :=
  nodePacked 62 2 false
    [(0xd9dc, .force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2200, .force 61 41 (.force 37 53 (.force 63 60 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))),
    (0xbbbbfbffffdf0000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_18c008000_11b000000000,
     True.intro⟩

public theorem win_200023_480040000000400 : Winning 29 0x200023 0x480040000000400 :=
  nodePacked 26 2 false
    [(0xfb5efbde7bde7bdc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x1000180018000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x20002000000000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 41 61 (.fork 11 15 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_702000000000000 : Winning 29 0x200023 0x702000000000000 :=
  nodePacked 59 2 false
    [(0x50dc7bdf7ddf50dc, .force 42 63 (.force 10 15 (.force 8 25 (.fork 9 11 13)))),
    (0x180208200ab00, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x2000000000000400, .force 53 37 (.force 3 2 (.force 42 63 (.force 25 8 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 9 6 13)))))))),
    (0x8020040000000000, .force 61 41 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_800000000004404 : Winning 29 0x200023 0x800000000004404 :=
  nodePacked 6 3 false
    [(0x3398, .force 41 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0xf7ffffffffdf8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_800040002000010 : Winning 29 0x200023 0x800040002000010 :=
  nodePacked 8 2 false
    [(0xf7fffbfffddf50cc, .force 10 15 (.fork 9 11 13)),
    (0x2a00, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.fork 60 22 30)))))),
    (0x8400, .force 3 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_800040002010000 : Winning 29 0x200023 0x800040002010000 :=
  nodePacked 8 2 false
    [(0xf7fffbfffdde50dc, .force 10 15 (.fork 9 11 13)),
    (0xae00, .force 3 2 (.force 4 12 (.force 41 61 (.force 22 60 (.force 38 55 (.fork 6 7 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e02000000000000 : Winning 29 0x200023 0xe02000000000000 :=
  nodePacked 56 2 false
    [(0xcc, .force 9 13 (.force 10 15 (.force 11 8 (.fork 41 26 61)))),
    (0xd0ddf9fffbdf3310, .force 3 2 (.force 15 10 (.force 11 7 (.fork 41 26 61)))),
    (0x40004000c00, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x2000000000c000, .force 61 41 (.force 9 13 (.force 63 42 (.force 60 62 (.force 40 20 (.force 8 24 (.force 12 4 (.fork 3 2 6)))))))),
    (0x2000020000000000, .force 53 37 (.force 42 63 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2000000000020404 : Winning 29 0x200023 0x2000000000020404 :=
  nodePacked 6 3 false
    [(0x98, .force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 12 14 (.force 36 24 (.force 38 39 (.fork 25 49 51)))))))))),
    (0x3300, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))),
    (0xdfffffffffddc800, .force 4 7 (.force 12 8 (.fork 9 3 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2000044400000000 : Winning 29 0x200023 0x2000044400000000 :=
  nodePacked 46 2 false
    [(0x404420000044095c, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 12 29 (.fork 13 9 14))))))),
    (0x9fbb9bbbdf9b4080, .force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x20003200, .force 37 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 16 31 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0x400, .force 37 53 (.force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10c008800_1028000010001,
     True.intro⟩

public theorem win_200023_2000440400000000 : Winning 29 0x200023 0x2000440400000000 :=
  nodePacked 38 2 false
    [(0x800000000000dc, .force 37 53 (.force 13 9 (.force 15 10 (.force 26 48 (.fork 14 12 50))))),
    (0xdf7fbbbbffdf3300, .force 2 3 (.force 4 55 (.force 10 15 (.fork 6 7 14)))),
    (0xcc00, .force 9 13 (.force 4 55 (.force 6 7 (.fork 3 2 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2020040000000010 : Winning 29 0x200023 0x2020040000000010 :=
  nodePacked 49 2 false
    [(0xdfddfbddddddddcc, .force 17 33 (.force 13 9 (.fork 25 29 37))),
    (0x2002200, .force 3 2 (.force 15 10 (.force 11 7 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 31 37))))))),
    (0x20000, .force 13 9 (.force 37 25 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0x20000000, .force 15 10 (.force 17 33 (.force 51 34 (.force 13 9 (.force 12 14 (.fork 25 37 38)))))),
    (0x200000000, .force 13 9 (.force 25 37 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))),
    (0x2000000000, .force 15 10 (.force 17 33 (.force 51 34 (.force 13 9 (.force 12 14 (.fork 25 29 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4000040000010004 : Winning 29 0x200023 0x4000040000010004 :=
  nodePacked 22 3 false
    [(0x3000030000900008, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 13 9 (.force 12 8 (.fork 15 10 14))))))),
    (0x8ffff8ffff0effd0, .force 20 23 (.force 60 40 (.fork 41 3 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4000040000020004 : Winning 29 0x200023 0x4000040000020004 :=
  nodePacked 22 3 false
    [(0x3000030000900008, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 13 9 (.force 12 8 (.fork 15 10 14))))))),
    (0x8ffff8ffff0dffd0, .force 20 23 (.force 60 40 (.fork 41 3 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4000040000028000 : Winning 29 0x200023 0x4000040000028000 :=
  nodePacked 22 2 false
    [(0x300002000000000c, .force 37 53 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x8ffff9ffff9d7fd0, .force 3 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4000040000100004 : Winning 29 0x200023 0x4000040000100004 :=
  nodePacked 22 3 false
    [(0x9dddd9dfdd8dddd8, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000020000002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 16 31 (.force 18 30 (.force 17 19 (.force 51 34 (.force 27 39 (.fork 25 24 29))))))))),
    (0x222202022020000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.force 3 6 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4000040020000004 : Winning 29 0x200023 0x4000040020000004 :=
  nodePacked 22 3 false
    [(0x3000030000900008, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 13 9 (.force 12 8 (.fork 15 10 14))))))),
    (0x8ffff8ffdf0fffd0, .force 20 23 (.force 60 40 (.fork 41 3 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4440000000000400 : Winning 29 0x200023 0x4440000000000400 :=
  nodePacked 50 2 false
    [(0x900109400050404c, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0xb9af0bfff8fbb90, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x2020020000000000, .force 2 3 (.force 34 18 (.force 17 51 (.force 25 29 (.force 13 9 (.fork 49 33 37))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224003_4000440440000000,
     True.intro⟩

public theorem win_200023_4440040000000000 : Winning 29 0x200023 0x4440040000000000 :=
  nodePacked 50 2 false
    [(0xd9d8, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x402200, .force 2 3 (.force 34 18 (.force 17 51 (.force 33 49 (.force 41 61 (.fork 37 45 53)))))),
    (0xbbbbfbffff9f0000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224003_4000440040000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224003_4000440440000000,
     True.intro⟩

public theorem win_200025_4000004004400 : Winning 29 0x200025 0x4000004004400 :=
  nodePacked 38 1 false
    [(0x3733fb3ffb1fbb0a, .force 42 63 (.force 4 55 (.force 6 7 (.fork 22 54 62)))),
    (0xc8c8008000c000d0, .force 37 53 (.force 1 3 (.force 41 61 (.force 35 44 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501088_1011001001000000,
     True.intro⟩

public theorem win_200025_4004000004400 : Winning 29 0x200025 0x4004000004400 :=
  nodePacked 26 1 false
    [(0xffdaff9e7bde3bda, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21002180018000, .force 3 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200025_8088004000000000 : Winning 29 0x200025 0x8088004000000000 :=
  nodePacked 59 1 false
    [(0x20a, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40))))))))),
    (0x480808c00c5d0, .force 1 3 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x77737f3f71df2800, .force 3 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008080_8001000000210001,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008080_1040000210001,
     True.intro⟩

public theorem win_200025_8880004000000000 : Winning 29 0x200025 0x8880004000000000 :=
  nodePacked 51 1 false
    [(0x7300fb9bfbd97bda, .force 37 53 (.force 15 10 (.force 34 17 (.force 48 26 (.fork 50 18 49))))),
    (0x477002004048400, .force 1 3 (.force 17 34 (.force 9 13 (.force 25 29 (.fork 41 57 61))))),
    (0x40400020000, .force 3 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2b000 : Winning 29 0x200029 0x2b000 :=
  nodePacked 14 1 false
    [(0x20000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfffd0ffdf8d0fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x70002b0000500000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 42 63 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000040000000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2d000 : Winning 29 0x200029 0x2d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffffffffffdd0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_48082 : Winning 29 0x200029 0x48082 :=
  nodePacked 22 2 false
    [(0xeffffcffff0b7f54, .force 60 41 (.fork 20 23 40)),
    (0x900000, .force 53 37 (.force 60 41 (.force 63 42 (.force 48 58 (.force 52 56 (.force 32 16 (.force 61 62 (.force 57 49 (.fork 54 51 55))))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70002 : Winning 29 0x200029 0x70002 :=
  nodePacked 19 2 false
    [(0x7bfd73dc73507bd4, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x8400, .force 51 35 (.force 63 42 (.force 55 59 (.force 4 38 (.force 6 7 (.fork 12 8 9)))))),
    (0x84008c218c800000, .force 51 35 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 25))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_272,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_2072,
     True.intro⟩

public theorem win_200029_70004 : Winning 29 0x200029 0x70004 :=
  nodePacked 19 1 false
    [(0x37fb70fb771073d2, .force 63 42 (.force 23 43 (.force 31 27 (.fork 15 10 47)))),
    (0x80008008400, .force 51 35 (.force 37 53 (.force 63 42 (.force 55 59 (.force 4 38 (.force 6 7 (.fork 12 8 9))))))),
    (0x800000000000800, .force 15 10 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0xc000870080c00000, .force 51 35 (.force 37 53 (.force 15 10 (.force 7 11 (.force 39 27 (.force 38 36 (.fork 4 6 55)))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_474,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_4074,
     True.intro⟩

public theorem win_200029_70010 : Winning 29 0x200029 0x70010 :=
  nodePacked 19 1 false
    [(0x7bff73de73507bc6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
