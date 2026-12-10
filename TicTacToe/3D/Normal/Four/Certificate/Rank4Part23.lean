module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200023_10444 : Winning 29 0x200023 0x10444 :=
  nodePacked 14 3 false
    [(0x2022222000000008, .force 13 9 (.force 12 15 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0xdfdddddfdddc8090, .force 37 53 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22023b00, .force 42 63 (.force 41 61 (.force 37 53 (.force 45 33 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_14404 : Winning 29 0x200023 0x14404 :=
  nodePacked 6 3 false
    [(0x3398, .force 41 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0xffffffffffde8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_18808 : Winning 29 0x200023 0x18808 :=
  nodePacked 7 2 false
    [(0xff07ff0fe60e7704, .force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))),
    (0xd800d019d00050, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x20002000000000, .force 9 13 (.force 41 61 (.force 4 6 (.force 12 8 (.force 38 55 (.fork 25 51 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_28088 : Winning 29 0x200023 0x28088 :=
  nodePacked 11 2 false
    [(0x557771ff7d5d0054, .force 9 13 (.force 8 10 (.force 42 63 (.force 25 59 (.fork 41 57 61))))),
    (0xa88080002807700, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 53 37 (.fork 63 42 58)))))),
    (0x2000020080000000, .force 9 13 (.force 8 10 (.force 37 53 (.force 42 63 (.force 47 32 (.force 59 25 (.force 43 27 (.force 39 35 (.force 38 36 (.fork 4 12 55)))))))))),
    (0x8000840000000000, .force 9 13 (.force 8 10 (.force 12 4 (.force 41 61 (.force 25 57 (.force 26 56 (.force 24 27 (.force 48 36 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40700 : Winning 29 0x200023 0x40700 :=
  nodePacked 11 2 false
    [(0xdedefcde7ada70dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 37 15 53))))),
    (0x121002185018000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x2000030000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_10b000 : Winning 29 0x200023 0x10b000 :=
  nodePacked 14 2 false
    [(0xc, .force 53 37 (.force 61 41 (.force 49 57 (.force 63 42 (.force 48 58 (.force 51 50 (.fork 17 33 34))))))),
    (0x4000c800a0c00cd0, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x3bce33cf5f0f0300, .force 2 3 (.force 6 10 (.force 7 4 (.force 37 53 (.force 42 63 (.fork 22 52 62)))))),
    (0x31003000000000, .force 2 3 (.force 6 10 (.force 42 63 (.force 22 62 (.force 38 54 (.fork 4 7 55)))))),
    (0x40000000000, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 50 51 (.force 38 26 (.force 58 63 (.force 55 4 (.fork 54 52 62))))))))))),
    (0x8400000000000000, .force 3 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 50 51 (.force 16 32 (.fork 26 31 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4440010 : Winning 29 0x200023 0x4440010 :=
  nodePacked 30 2 false
    [(0xcbdfd9ddbb9b7bcc, .force 37 53 (.force 15 10 (.force 45 60 (.fork 41 33 61)))),
    (0x1400040200008400, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20022000000000, .force 13 9 (.force 3 2 (.force 15 10 (.force 14 12 (.force 60 45 (.force 62 46 (.fork 63 42 61))))))),
    (0x2000200000000000, .force 37 53 (.force 42 63 (.force 13 9 (.force 49 25 (.force 17 33 (.force 32 47 (.force 48 16 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_44400010 : Winning 29 0x200023 0x44400010 :=
  nodePacked 18 2 false
    [(0x800184030001000c, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x7fde7bdcbb9affc0, .force 3 2 (.force 42 63 (.force 48 33 (.force 32 16 (.fork 37 47 53))))),
    (0x20002000000000, .force 2 3 (.force 34 50 (.force 17 51 (.force 19 16 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80000700 : Winning 29 0x200023 0x80000700 :=
  nodePacked 11 2 false
    [(0x404c, .force 37 53 (.force 41 61 (.force 26 56 (.force 48 15 (.force 32 16 (.fork 42 47 63)))))),
    (0xffff1ff7f0fb090, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 3 2 (.force 15 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 37 53 (.force 48 26 (.force 42 63 (.fork 32 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80000e00 : Winning 29 0x200023 0x80000e00 :=
  nodePacked 8 2 false
    [(0x700003000050404c, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xffff0ff7f8fb090, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 4 12 (.force 6 7 (.force 3 2 (.force 41 61 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_80004404 : Winning 29 0x200023 0x80004404 :=
  nodePacked 6 3 false
    [(0x3398, .force 42 63 (.force 37 53 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46)))))))),
    (0xffffffff7fdf8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100000444 : Winning 29 0x200023 0x100000444 :=
  nodePacked 14 3 false
    [(0xdddddddcdddd9998, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x22022200, .force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 30 (.force 48 26 (.force 52 56 (.fork 22 3 7)))))))))),
    (0x2222222200000000, .force 13 9 (.force 12 15 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_100004404 : Winning 29 0x200023 0x100004404 :=
  nodePacked 6 3 false
    [(0x1198, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 41 3 61)))))),
    (0xfffffffeffdf8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_200000444 : Winning 29 0x200023 0x200000444 :=
  nodePacked 14 3 false
    [(0x2022222000000008, .force 13 9 (.force 12 15 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0xdfdddddddddd8090, .force 37 53 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22023b00, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 48 16 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_200004404 : Winning 29 0x200023 0x200004404 :=
  nodePacked 6 3 false
    [(0x1098, .force 37 53 (.force 61 41 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2300, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 48 16 (.force 60 20 (.force 56 52 (.fork 26 11 15))))))))),
    (0xfffffffdffdf8800, .force 4 7 (.force 9 13 (.fork 12 3 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_1000100410 : Winning 29 0x200023 0x1000100410 :=
  nodePacked 52 2 false
    [(0xc40104000040008c, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x3bcefbcfff8ffb40, .force 37 53 (.force 22 7 (.force 42 63 (.fork 2 3 62)))),
    (0x2000000000, .force 63 42 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 12 46 (.fork 3 2 6))))))),
    (0x20000000000000, .force 3 2 (.force 13 9 (.force 41 61 (.force 22 60 (.force 37 7 (.force 49 25 (.fork 33 17 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_1000108010 : Winning 29 0x200023 0x1000108010 :=
  nodePacked 52 2 false
    [(0xc40184008040088c, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x3bce7bcf7f8f7740, .force 37 53 (.force 22 7 (.force 42 63 (.fork 2 3 62)))),
    (0x20002000000000, .force 3 2 (.force 63 42 (.force 9 13 (.force 12 6 (.force 29 46 (.force 25 17 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_1004100010 : Winning 29 0x200023 0x1004100010 :=
  nodePacked 52 2 false
    [(0xc40104000040008c, .force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x3bcefbcffb8fff40, .force 42 63 (.force 37 53 (.force 22 7 (.fork 2 3 62)))),
    (0x20002000000000, .force 3 2 (.force 13 9 (.force 61 41 (.force 45 29 (.force 15 10 (.force 60 30 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2000020408 : Winning 29 0x200023 0x2000020408 :=
  nodePacked 4 2 false
    [(0xdd77dd9fddddc8c4, .force 38 55 (.force 41 61 (.force 12 8 (.force 9 13 (.fork 25 51 57))))),
    (0x200000022003300, .force 6 7 (.force 38 55 (.force 22 54 (.force 61 41 (.force 63 42 (.force 60 62 (.fork 20 23 40))))))),
    (0x88004000000000, .force 8 12 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 42 59 63))))),
    (0x2000220000000000, .force 12 8 (.force 6 7 (.force 38 55 (.force 22 54 (.force 42 63 (.force 46 34 (.force 62 2 (.force 14 30 (.fork 13 9 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2000101400 : Winning 29 0x200023 0x2000101400 :=
  nodePacked 25 2 false
    [(0xddfffddffdcfc9dc, .force 41 61 (.fork 9 13 57)),
    (0x2200020000002200, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2000420080 : Winning 29 0x200023 0x2000420080 :=
  nodePacked 52 2 false
    [(0x400000000000005c, .force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63)))))),
    (0x2000002007300, .force 41 61 (.force 10 15 (.force 42 63 (.force 40 43 (.force 60 20 (.force 56 48 (.fork 26 11 58))))))),
    (0x1000004008c00, .force 3 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0xbfecfbdff99d0000, .force 3 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x40000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 61 41 (.force 45 29 (.force 60 30 (.force 56 48 (.fork 40 20 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_2004028000 : Winning 29 0x200023 0x2004028000 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 24 36 (.fork 40 43 56))))))))),
    (0xffed1dfbb0d7fd0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0040d00000, .force 3 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x2000220000000000, .force 3 2 (.force 16 32 (.force 33 18 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_7000000004 : Winning 29 0x200023 0x7000000004 :=
  nodePacked 39 3 false
    [(0xddd5dd0bd5dd1998, .force 15 10 (.force 51 27 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 17 29 34)))))),
    (0xa20042a024040, .force 42 63 (.force 41 61 (.force 10 15 (.force 26 58 (.force 11 56 (.fork 9 8 13)))))),
    (0x2220020000002200, .force 15 10 (.force 51 27 (.force 63 42 (.force 55 59 (.force 23 7 (.force 47 31 (.fork 43 3 35))))))),
    (0x8400, .force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 40 43 (.force 60 20 (.force 3 22 (.fork 12 4 6)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e000000004 : Winning 29 0x200023 0xe000000004 :=
  nodePacked 36 3 false
    [(0x8409000008000008, .force 13 9 (.force 61 41 (.force 45 29 (.force 15 10 (.force 60 30 (.force 40 20 (.force 44 32 (.fork 12 14 28)))))))),
    (0xbd66006735e7bd0, .force 41 61 (.force 10 15 (.force 42 63 (.force 40 43 (.force 32 44 (.force 16 48 (.fork 26 31 58))))))),
    (0x184018400, .force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 40 43 (.fork 24 48 56)))))))),
    (0x70201b0800800000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 42 58 63)))))))),
    (0x40000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 22 60 (.force 23 20 (.fork 63 43 46))))))))))),
    (0x800000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20000008014 : Winning 29 0x200023 0x20000008014 :=
  nodePacked 25 3 false
    [(0xffddfddffddf5dc8, .force 13 9 (.fork 37 49 53)),
    (0x2200, .force 17 29 (.force 51 34 (.force 63 42 (.force 53 37 (.force 48 58 (.fork 49 33 50)))))),
    (0x2002000000000, .force 9 13 (.force 42 63 (.force 8 59 (.force 10 11 (.force 26 58 (.force 31 16 (.force 27 24 (.force 29 17 (.force 28 30 (.fork 19 22 23)))))))))),
    (0x20000000000000, .force 17 29 (.force 13 9 (.fork 49 33 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20000070000 : Winning 29 0x200023 0x20000070000 :=
  nodePacked 19 2 false
    [(0x840c, .force 37 53 (.force 42 63 (.force 13 9 (.force 25 49 (.force 22 28 (.force 7 52 (.force 8 59 (.fork 4 6 12)))))))),
    (0x4000400003ad0, .force 63 42 (.force 15 10 (.force 31 47 (.force 23 27 (.fork 3 2 43))))),
    (0xfffbfdfbffd04100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_200000e0000 : Winning 29 0x200023 0x200000e0000 :=
  nodePacked 16 2 false
    [(0xffdefdde7bd07fdc, .force 48 32 (.force 37 53 (.fork 26 15 31))),
    (0x84008000, .force 42 63 (.force 37 53 (.fork 32 47 48))),
    (0x21002100000000, .force 10 15 (.force 42 63 (.fork 26 31 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20000400018 : Winning 29 0x200023 0x20000400018 :=
  nodePacked 60 2 false
    [(0x6bde71defb1e7bc4, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x4008400, .force 20 40 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 63 42 62))))))),
    (0x421882100810000, .force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.fork 63 42 62))))),
    (0x8000040000000000, .force 40 20 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 15 10 (.fork 45 30 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20002010004 : Winning 29 0x200023 0x20002010004 :=
  nodePacked 4 3 false
    [(0x20020000000c8, .force 8 12 (.force 10 15 (.fork 9 11 13))),
    (0x3100, .force 38 55 (.force 7 6 (.force 37 53 (.force 36 39 (.fork 52 20 22))))),
    (0xfffdfddffddecc00, .force 9 13 (.force 6 7 (.fork 12 3 8)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200033_4000410140,
     True.intro⟩

public theorem win_200023_20004020800 : Winning 29 0x200023 0x20004020800 :=
  nodePacked 56 2 false
    [(0x5010800180cd008c, .force 13 9 (.force 37 53 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 15 10 14))))))),
    (0xace71de7b107750, .force 37 53 (.force 2 3 (.force 42 63 (.force 32 47 (.force 48 16 (.force 52 60 (.fork 22 7 62))))))),
    (0x2421002000008000, .force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.force 40 24 (.force 20 60 (.force 23 22 (.fork 63 42 43)))))))),
    (0x80000c0000000000, .force 9 13 (.force 37 53 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.fork 52 20 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20020008004 : Winning 29 0x200023 0x20020008004 :=
  nodePacked 4 3 false
    [(0x3b08, .force 37 53 (.force 7 6 (.force 22 52 (.force 23 20 (.fork 55 38 39))))),
    (0xc0, .force 12 8 (.force 42 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0xfffffdffdfdf4400, .force 12 8 (.force 6 7 (.fork 9 3 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_20400400008 : Winning 29 0x200023 0x20400400008 :=
  nodePacked 60 2 false
    [(0x6bde71dafb1e7bd4, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x401880104818400, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 63 42 62)))))),
    (0x8020042000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000002410 : Winning 29 0x200023 0x40000002410 :=
  nodePacked 26 2 false
    [(0xffdefbde7bde5bcc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21002000008000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 30 18 (.force 23 20 (.force 19 27 (.fork 28 25 29)))))))),
    (0x180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000020408 : Winning 29 0x200023 0x40000020408 :=
  nodePacked 26 2 false
    [(0xffdefbde7bdc7bd4, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x1002000008000, .force 16 31 (.force 41 61 (.force 9 13 (.force 25 57 (.force 24 27 (.force 20 28 (.force 40 60 (.fork 56 8 11)))))))),
    (0x180010000, .force 13 9 (.force 37 53 (.force 25 49 (.force 27 24 (.force 15 48 (.force 12 14 (.fork 51 38 39))))))),
    (0x20000000000000, .force 16 31 (.force 9 13 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.fork 25 27 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000028008 : Winning 29 0x200023 0x40000028008 :=
  nodePacked 38 2 false
    [(0xdd77d9bfdddd4444, .force 41 61 (.force 4 55 (.force 9 13 (.force 12 8 (.fork 25 51 57))))),
    (0x80000000000010, .force 37 53 (.force 36 39 (.force 13 9 (.force 41 61 (.force 44 35 (.force 32 40 (.force 48 16 (.force 12 24 (.fork 25 49 51))))))))),
    (0x2200220022003300, .force 37 53 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0x8000000000000, .force 37 53 (.force 4 55 (.force 7 6 (.force 52 22 (.fork 36 20 39)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228003_8000020002010200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228003_8200020002010000,
     True.intro⟩

public theorem win_200023_40000102400 : Winning 29 0x200023 0x40000102400 :=
  nodePacked 26 2 false
    [(0xffdefbde7bce5bdc, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x20000000008000, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 48 32 (.fork 18 30 33)))))),
    (0x180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 48 53))))),
    (0x1002000000000, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 19 17 (.force 35 51 (.force 38 44 (.force 4 55 (.fork 6 7 54))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000400014 : Winning 29 0x200023 0x40000400014 :=
  nodePacked 62 3 false
    [(0x9dddd9dfdd9dddc8, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x200200022002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x22002000020000, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40000420004 : Winning 29 0x200023 0x40000420004 :=
  nodePacked 62 3 false
    [(0xdff90ff9d9d49d8, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x200690062003200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x1000020000000000, .force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 15 10 (.force 14 12 (.force 30 46 (.force 60 45 (.force 20 40 (.force 26 48 (.force 16 31 (.force 24 28 (.fork 25 27 49))))))))))),
    (0x8000000000000000, .force 13 9 (.force 41 61 (.force 37 53 (.force 45 33 (.force 15 10 (.force 30 60 (.fork 14 12 46)))))))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_18c008000_84a040000000,
     transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_18c008000_8842040000000,
     True.intro⟩

public theorem win_200023_40000420400 : Winning 29 0x200023 0x40000420400 :=
  nodePacked 26 2 false
    [(0xbfdefbde7b9c7bd8, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x8000, .force 16 31 (.force 13 9 (.force 48 32 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 3 2 18))))))),
    (0x1002180010000, .force 9 13 (.force 41 61 (.force 25 57 (.force 24 27 (.force 56 11 (.force 8 40 (.force 12 4 (.fork 3 2 6)))))))),
    (0x20000000000000, .force 16 31 (.force 13 9 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.fork 3 2 18))))))),
    (0x4000000000000000, .force 2 3 (.force 16 31 (.force 48 32 (.fork 37 15 53))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_238001_80000000a0001002,
     True.intro⟩

public theorem win_200023_40000428000 : Winning 29 0x200023 0x40000428000 :=
  nodePacked 12 2 false
    [(0x48, .force 4 8 (.force 9 13 (.force 41 61 (.force 38 55 (.fork 25 51 57))))),
    (0xbffffbffff9d4d90, .force 9 13 (.fork 3 2 6)),
    (0x4000000000002200, .force 2 3 (.force 4 8 (.force 37 53 (.force 41 61 (.force 38 55 (.force 36 39 (.force 44 35 (.force 32 40 (.fork 48 16 24)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200039_40002108100,
     True.intro⟩

public theorem win_200023_40000500004 : Winning 29 0x200023 0x40000500004 :=
  nodePacked 62 3 false
    [(0x9dddd9ddfd8dddd8, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x200200002002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x22002200020000, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40001400004 : Winning 29 0x200023 0x40001400004 :=
  nodePacked 62 3 false
    [(0x9dddd9ddfc9dddd8, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x200200002002200, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x22002200020000, .force 61 41 (.force 60 63 (.force 13 9 (.force 45 29 (.fork 15 10 30))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 15 10 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40002000110 : Winning 29 0x200023 0x40002000110 :=
  nodePacked 59 2 false
    [(0x600002000040000c, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 51 55 (.force 34 17 (.force 39 27 (.force 38 36 (.force 14 50 (.fork 13 9 12))))))))))),
    (0x941008100c90ccc0, .force 3 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x3eff1eff10f3200, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 15 10 (.force 11 7 (.fork 43 27 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40002010100 : Winning 29 0x200023 0x40002010100 :=
  nodePacked 59 2 false
    [(0x40000000004000cc, .force 41 61 (.force 37 53 (.force 33 45 (.force 15 10 (.force 26 48 (.force 11 56 (.force 27 43 (.force 51 39 (.fork 17 34 49))))))))),
    (0xa006000003210, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 15 10 (.force 11 7 (.fork 43 27 63))))))),
    (0xcc00, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 6 4 (.fork 9 12 13))))))),
    (0xb7f5fb9ffd9e0000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40004000410 : Winning 29 0x200023 0x40004000410 :=
  nodePacked 58 2 false
    [(0xd9ddd9ddd9ddd9cc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x202200222022200, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 53 37 48)))))),
    (0x2000000000, .force 9 13 (.force 3 2 (.force 41 61 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0x2000020000000000, .force 3 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x20000000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 41 61 (.force 22 60 (.force 23 20 (.force 57 25 (.force 59 56 (.force 63 43 (.force 51 55 (.force 17 34 (.force 35 19 (.fork 38 44 54)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40004010400 : Winning 29 0x200023 0x40004010400 :=
  nodePacked 58 2 false
    [(0xd9ddd9ddf9dcd0dc, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x202200202022b00, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 53 37 48)))))),
    (0x20002000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x2000020000000000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 53 37 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 43 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_40004020008 : Winning 29 0x200023 0x40004020008 :=
  nodePacked 4 2 false
    [(0xfbfffbfffbdd00c4, .force 8 12 (.force 9 13 (.fork 10 11 15))),
    (0xfb00, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))),
    (0x400000000000000, .force 10 15 (.force 8 12 (.fork 9 11 13)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200033_40004020408,
     True.intro⟩

public theorem win_200023_40004100400 : Winning 29 0x200023 0x40004100400 :=
  nodePacked 58 2 false
    [(0xd9ddd9ddd9cdd9dc, .force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200220022002200, .force 3 2 (.force 53 37 (.force 48 63 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x22002200020000, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_41000100010 : Winning 29 0x200023 0x41000100010 :=
  nodePacked 52 2 false
    [(0x4400000004408c8c, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0xbbcffbcffb8f7340, .force 37 53 (.force 7 22 (.force 15 10 (.fork 3 2 11)))),
    (0x2000000000, .force 3 2 (.force 15 10 (.force 9 13 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34))))))))),
    (0x20000000000000, .force 15 10 (.force 3 2 (.force 41 61 (.force 22 60 (.fork 7 11 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_42100020000 : Winning 29 0x200023 0x42100020000 :=
  nodePacked 47 2 false
    [(0x30000000050dc, .force 15 10 (.force 63 31 (.force 13 9 (.force 61 41 (.force 45 29 (.fork 60 30 62)))))),
    (0x2002300, .force 15 10 (.force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 31 16 63)))))),
    (0x400, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x4008800, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61))))))),
    (0xfffc7bdef9dd0000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_44400000010 : Winning 29 0x200023 0x44400000010 :=
  nodePacked 46 2 false
    [(0xdddd999bddddddcc, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x22002022022200, .force 3 2 (.force 15 10 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 11 7 (.force 26 56 (.fork 31 16 47))))))))),
    (0x2200220000000000, .force 37 53 (.force 15 10 (.force 13 9 (.force 12 14 (.force 29 63 (.fork 25 17 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_60000004200 : Winning 29 0x200023 0x60000004200 :=
  nodePacked 25 2 false
    [(0xffddf0dddddd9ddc, .force 17 29 (.force 49 33 (.fork 37 13 53))),
    (0x20002000002000, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 27 24 (.force 19 23 (.force 51 39 (.fork 3 2 35))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200039_8040000080008080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200039_8040800000008080,
     True.intro⟩

public theorem win_200023_60000006000 : Winning 29 0x200023 0x60000006000 :=
  nodePacked 12 2 false
    [(0x24c, .force 37 53 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))),
    (0x800000002000190, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.force 30 28 (.force 22 18 (.force 20 23 (.fork 60 40 45)))))))))),
    (0xf7fff0fffddf8c00, .force 4 8 (.force 6 7 (.fork 3 2 9)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200039_44400000880,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200039_444000000880,
     True.intro⟩

public theorem win_200023_60000010200 : Winning 29 0x200023 0x60000010200 :=
  nodePacked 25 2 false
    [(0xffddf0dddddcdddc, .force 17 29 (.force 49 33 (.fork 37 13 53))),
    (0x22002000002000, .force 17 29 (.force 3 2 (.force 51 34 (.force 38 12 (.force 4 55 (.force 7 6 (.fork 15 10 11))))))),
    (0x220020000, .force 15 10 (.force 37 53 (.force 13 49 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200039_8000000080028080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200039_8000800000028080,
     True.intro⟩

public theorem win_200023_70000004000 : Winning 29 0x200023 0x70000004000 :=
  nodePacked 43 2 false
    [(0x4, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27)))))))),
    (0x8, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.force 39 27 (.fork 38 12 36)))))))),
    (0x4000000000403b10, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 3 2 23)))))),
    (0x40, .force 53 37 (.force 3 2 (.force 10 15 (.force 63 23 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0xbffff0ffff9f0080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.force 35 47 (.fork 3 2 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_70000010000 : Winning 29 0x200023 0x70000010000 :=
  nodePacked 43 2 false
    [(0x400000000040004c, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x3310, .force 37 53 (.force 15 10 (.force 3 2 (.force 23 63 (.force 22 20 (.fork 7 11 52)))))),
    (0xbffff0ffff9e4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8c00, .force 37 53 (.force 9 13 (.force 3 2 (.force 23 63 (.force 22 20 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_70000020000 : Winning 29 0x200023 0x70000020000 :=
  nodePacked 43 2 false
    [(0xc, .force 37 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))),
    (0x4000000000403b50, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 3 2 23)))))),
    (0xbffff0ffff9d4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8400, .force 37 53 (.force 9 13 (.force 3 2 (.force 23 63 (.force 22 20 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_70040000000 : Winning 29 0x200023 0x70040000000 :=
  nodePacked 43 2 false
    [(0xc, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x4000000000407ad0, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 3 2 23)))))),
    (0xbffff0ffbf9f0100, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x8400, .force 37 53 (.force 9 13 (.force 3 2 (.force 23 63 (.force 22 20 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e0000004000 : Winning 29 0x200023 0xe0000004000 :=
  nodePacked 40 2 false
    [(0x2244, .force 20 60 (.force 37 53 (.force 22 23 (.force 52 7 (.force 36 4 (.force 32 44 (.force 48 16 (.fork 15 10 26)))))))),
    (0x4000000000401018, .force 60 20 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 15 10 (.fork 45 30 61))))))),
    (0xbffff0ffff9f0080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8d00, .force 20 60 (.force 37 53 (.force 22 23 (.force 7 52 (.force 6 4 (.force 3 2 (.fork 9 12 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e0000010000 : Winning 29 0x200023 0xe0000010000 :=
  nodePacked 40 2 false
    [(0x40000c, .force 60 20 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 15 10 (.fork 45 30 61))))))),
    (0x4000000000003350, .force 20 60 (.force 37 53 (.force 22 23 (.force 3 2 (.force 7 52 (.fork 15 10 11)))))),
    (0xbffff0ffff9e4080, .force 3 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8c00, .force 20 60 (.force 9 13 (.force 37 53 (.force 22 23 (.force 3 2 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e0000020000 : Winning 29 0x200023 0xe0000020000 :=
  nodePacked 40 2 false
    [(0x44, .force 20 60 (.force 9 13 (.force 37 53 (.force 10 15 (.force 22 23 (.force 52 7 (.force 4 36 (.fork 8 11 12)))))))),
    (0x400008, .force 13 9 (.force 37 53 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x4000000000003310, .force 20 60 (.force 22 23 (.force 3 2 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0xbffff0ffff9d4080, .force 3 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8c00, .force 20 60 (.force 9 13 (.force 37 53 (.force 22 23 (.force 3 2 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_e0040000000 : Winning 29 0x200023 0xe0040000000 :=
  nodePacked 40 2 false
    [(0x5010000000d000cc, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0xabcff0dfbb0f3310, .force 37 53 (.force 3 2 (.force 20 60 (.force 15 10 (.force 22 23 (.fork 7 11 52)))))),
    (0x4004c00, .force 20 60 (.force 37 53 (.force 22 23 (.force 52 7 (.force 36 4 (.force 32 44 (.force 48 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))))),
    (0x420002000008000, .force 60 20 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_440400000010 : Winning 29 0x200023 0x440400000010 :=
  nodePacked 38 2 false
    [(0xdddd999bddddddcc, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20002000002200, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 26 56 (.force 31 16 (.fork 63 43 47))))))))),
    (0x2202220022020000, .force 15 10 (.force 37 53 (.force 13 9 (.force 26 48 (.fork 14 12 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_444000000010 : Winning 29 0x200023 0x444000000010 :=
  nodePacked 34 2 false
    [(0xffd5bb9bddddddcc, .force 37 53 (.force 13 9 (.force 17 51 (.fork 25 29 49)))),
    (0x2a002022022200, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 15 10 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 43 47)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
