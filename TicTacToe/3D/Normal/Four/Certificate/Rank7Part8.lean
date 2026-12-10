module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20241000b_201042c0004 : Winning 26 0x20241000b 0x201042c0004 :=
  nodePacked 51 4 false
    [(0xfef1fdf8f990f7f0, .fork 17 34 49),
    (0x2000000020000, .force 12 38 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [11, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040821b_248002001c4,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040821b_240002005c4,
     moveForcesPacked 34 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440861b_10240002041e4)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040821b_1240002001c4,
     True.intro⟩

public theorem win_20241000b_20114240004 : Winning 26 0x20241000b 0x20114240004 :=
  nodePacked 51 4 false
    [(0xfef1fdf8e998f7f0, .fork 17 34 49),
    (0x2000000020000, .force 12 38 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000000000000, .force 34 17 (.force 35 19 (.force 38 12 (.force 42 46 (.force 59 8 (.force 63 55 (.force 43 23 (.force 39 47 (.fork 27 11 15)))))))))]
    [11, 34, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040821b_10024800200144,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040821b_10024000200544,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040821b_10124000200144,
     True.intro⟩

public theorem win_20241000b_20404260004 : Winning 26 0x20241000b 0x20404260004 :=
  nodePacked 50 4 false
    [(0xfef0fdf0e990f7f0, .force 19 28 (.force 48 32 (.fork 51 35 49))),
    (0x810080000, .force 48 32 (.force 51 49 (.force 38 12 (.force 54 6 (.force 58 62 (.force 53 63 (.force 60 57 (.fork 52 55 56)))))))),
    (0x100000000, .force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.force 49 48 (.force 37 13 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))))),
    (0xb000000000000, .force 28 19 (.force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_24800200464,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_124000200464,
     True.intro⟩

public theorem win_20241000b_204042c0004 : Winning 26 0x20241000b 0x204042c0004 :=
  nodePacked 50 4 false
    [(0xfef0fdf8f990f7f0, .force 48 32 (.fork 49 17 51)),
    (0x20000, .force 48 32 (.force 51 49 (.force 12 38 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))))),
    (0x100000000, .force 49 17 (.force 51 48 (.force 12 38 (.force 9 6 (.fork 13 5 37))))),
    (0x8000000000000, .force 32 48 (.force 49 17 (.force 37 13 (.force 7 52 (.force 11 15 (.force 42 47 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))))]
    [11, 48, 49, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_248002004c4,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20024018d3_10024000202728)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_240002024c4,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_1240002004c4,
     True.intro⟩

public theorem win_20241000b_20414240004 : Winning 26 0x20241000b 0x20414240004 :=
  nodePacked 50 4 false
    [(0xfef0fdf8e998f7f0, .force 48 32 (.fork 49 17 51)),
    (0x20000, .force 48 32 (.force 51 49 (.force 12 38 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))))),
    (0x100000000, .force 49 17 (.force 51 48 (.force 12 38 (.force 9 6 (.fork 13 5 37))))),
    (0x8000000000000, .force 32 48 (.force 49 17 (.force 37 13 (.force 7 52 (.force 11 15 (.force 42 47 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))))]
    [11, 48, 49, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_10024800200444,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20024818d3_12024010200728))),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_10024000202444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_10124000200444,
     True.intro⟩

public theorem win_20241000b_20484240004 : Winning 26 0x20241000b 0x20484240004 :=
  nodePacked 50 4 false
    [(0xfef0fdf87998f7f0, .force 48 32 (.fork 49 17 51)),
    (0xb000000020000, .force 28 19 (.force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))),
    (0x100000000, .force 19 28 (.force 49 17 (.fork 51 35 48)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_80024800200444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421b_80124000200444,
     True.intro⟩

public theorem win_20241000b_4020004260004 : Winning 26 0x20241000b 0x4020004260004 :=
  nodePacked 34 4 false
    [(0xfefafdb0f998b7f0, .fork 32 35 48),
    (0x100000000, .force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.force 42 46 (.force 59 8 (.force 63 55 (.force 43 23 (.force 11 27 (.force 7 15 (.force 5 4 (.force 13 9 (.fork 37 49 52))))))))))))),
    (0x800000000, .force 48 32 (.force 28 19 (.force 24 20 (.force 12 36 (.force 6 9 (.fork 38 51 54)))))),
    (0x1000000000000, .force 19 28 (.fork 35 32 51))]
    [11, 14, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020004260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020004264004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4024004260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_104020004260004,
     True.intro⟩

public theorem win_20241000b_40200042c0004 : Winning 26 0x20241000b 0x40200042c0004 :=
  nodePacked 34 4 false
    [(0xfef1fdb9f990b7f0, .fork 17 49 51),
    (0xa000000020000, .fork 32 35 48)]
    [11, 14, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_40200042c0804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_40200042c4004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_40240042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_1040200042c0004,
     True.intro⟩

public theorem win_20241000b_4020014240004 : Winning 26 0x20241000b 0x4020014240004 :=
  nodePacked 34 4 false
    [(0xfef1fdb9e998b7f0, .fork 17 49 51),
    (0xa000000020000, .fork 32 35 48)]
    [11, 14, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020014240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020014244004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4024014240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_104020014240004,
     True.intro⟩

public theorem win_20241000b_4020084240004 : Winning 26 0x20241000b 0x4020084240004 :=
  nodePacked 34 4 false
    [(0xfefafdb0799ab7f0, .fork 32 35 48),
    (0x1000900000000, .fork 17 49 51)]
    [11, 14, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020084240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4020084244004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_4024084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60241000b_104020084240004,
     True.intro⟩

public theorem win_20241000b_100020004260004 : Winning 26 0x20241000b 0x100020004260004 :=
  nodePacked 11 4 false
    [(0xfef2fdf0e990f7f0, .force 19 28 (.force 35 51 (.fork 32 34 48))),
    (0x8000910080000, .force 7 15 (.force 37 52 (.force 13 49 (.force 9 5 (.force 12 6 (.fork 8 4 10)))))),
    (0x1000000000000, .force 15 7 (.force 5 10 (.force 9 13 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_100020404260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_104020004260004,
     True.intro⟩

public theorem win_20241000b_1000200042c0004 : Winning 26 0x20241000b 0x1000200042c0004 :=
  nodePacked 11 4 false
    [(0xfef0fdf0f990f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0x2000000020000, .force 32 48 (.force 34 35 (.force 15 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 38 46 (.fork 12 4 51)))))))),
    (0x9000900000000, .force 49 17 (.force 7 15 (.fork 37 13 52)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_1000204042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_1040200042c0004,
     True.intro⟩

public theorem win_20241000b_100020014240004 : Winning 26 0x20241000b 0x100020014240004 :=
  nodePacked 11 4 false
    [(0xfef0fdf0e998f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0x2000000020000, .force 32 48 (.force 34 35 (.force 15 7 (.force 10 5 (.force 8 9 (.force 42 59 (.force 38 46 (.fork 12 4 51)))))))),
    (0x9000900000000, .force 49 17 (.force 7 15 (.fork 37 13 52)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_100020414240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_104020014240004,
     True.intro⟩

public theorem win_20241000b_100020084240004 : Winning 26 0x20241000b 0x100020084240004 :=
  nodePacked 11 4 false
    [(0xfee9fdd979985770, .force 49 17 (.force 37 13 (.fork 7 15 52))),
    (0x1200200002a080, .force 19 28 (.force 35 51 (.fork 32 34 48)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_100020484240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241080b_104020084240004,
     True.intro⟩

public theorem win_20241001a_80004084224000 : Winning 26 0x20241001a 0x80004084224000 :=
  nodePacked 50 0 false
    [(0x1000100040005, .force 41 60 (.force 9 57 (.force 5 13 (.fork 6 7 12)))),
    (0xff7affbc7998bfe0, .force 48 18 (.fork 0 2 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_20241001a_84004084220000 : Winning 26 0x20241001a 0x84004084220000 :=
  nodePacked 14 0 false
    [(0x1000500040005, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15)))),
    (0xff7affb87998bfe0, .force 0 2 (.fork 48 18 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_202411801_101222014000000 : Winning 26 0x202411801 0x101222014000000 :=
  nodePacked 15 1 false
    [(0xeeeedddde9be60ce, .force 8 4 (.fork 10 5 9)),
    (0x730, .force 3 7 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419801_111222014000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419801_1101222014000000,
     True.intro⟩

public theorem win_20241400a_4004084220010 : Winning 26 0x20241400a 0x4004084220010 :=
  nodePacked 55 0 false
    [(0x1000500040005, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0xff7affb87998bfe0, .force 0 2 (.fork 48 18 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_20241400a_84004084220000 : Winning 26 0x20241400a 0x84004084220000 :=
  nodePacked 4 0 false
    [(0x1000500040005, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15)))),
    (0xff7affb87998bfe0, .force 0 2 (.fork 48 18 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_202418801_111222004000000 : Winning 26 0x202418801 0x111222004000000 :=
  nodePacked 60 1 false
    [(0xeeeedcdde8a677fe, .force 28 19 (.fork 20 24 40)),
    (0x10011180000, .force 10 5 (.force 8 9 (.force 42 59 (.force 2 62 (.fork 3 1 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202418801_1101222004000000 : Winning 26 0x202418801 0x1101222004000000 :=
  nodePacked 52 1 false
    [(0xeee6cdd1e9b06776, .force 3 7 (.force 19 28 (.force 17 18 (.fork 51 34 35)))),
    (0x88, .force 10 5 (.force 8 9 (.force 28 19 (.force 20 24 (.fork 4 12 36))))),
    (0x8100c100e1000, .force 3 7 (.force 2 1 (.force 10 5 (.force 42 62 (.fork 8 9 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202419001_1222014000800 : Winning 26 0x202419001 0x1222014000800 :=
  nodePacked 56 1 false
    [(0xecb0dd9de9be600e, .force 4 8 (.force 38 51 (.force 6 54 (.fork 5 7 10)))),
    (0x1206000000000190, .force 14 13 (.force 10 5 (.force 6 2 (.fork 38 51 54)))),
    (0x48004000000660, .force 8 4 (.force 40 24 (.force 20 60 (.force 21 23 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202419001_101222014000000 : Winning 26 0x202419001 0x101222014000000 :=
  nodePacked 11 1 false
    [(0xeeeedddde9be60ce, .force 8 4 (.fork 10 5 9)),
    (0x730, .force 3 7 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419801_111222014000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419801_1101222014000000,
     True.intro⟩

public theorem win_202488028_122010001480 : Winning 26 0x202488028 0x122010001480 :=
  nodePacked 60 0 false
    [(0xeffe0d95a9b36b57, .force 30 45 (.fork 18 26 48)),
    (0x4000000, .force 30 45 (.force 18 48 (.force 17 16 (.force 1 49 (.force 0 2 (.fork 51 34 35)))))),
    (0xe04040000000, .force 35 51 (.force 48 18 (.force 32 34 (.force 0 16 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63)))))))),
    (0x1000000000000, .force 30 45 (.force 18 26 (.force 17 16 (.force 1 49 (.force 0 2 (.fork 51 34 35))))))]
    [18, 35] (by decide +kernel)
    ⟨moveForcesPacked 51 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_1002006444108_804220241009000),
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1002005401804_400000d008048008,
     True.intro⟩

public theorem win_202488028_122010040480 : Winning 26 0x202488028 0x122010040480 :=
  nodePacked 12 0 false
    [(0xfff7ed95edb36b57, .fork 51 35 38),
    (0x800000000, .force 38 51 (.fork 6 9 54)),
    (0x4000000000, .force 35 51 (.force 9 6 (.fork 13 1 14))),
    (0x8000000000000, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_202488028_122810000480 : Winning 26 0x202488028 0x122810000480 :=
  nodePacked 38 0 false
    [(0xffb7ed95edb76917, .force 12 51 (.fork 6 9 54)),
    (0x48000000000240, .force 18 48 (.force 16 17 (.force 26 30 (.force 27 24 (.fork 31 21 23)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2404211041_844180008210,
     True.intro⟩

public theorem win_202488028_1122010000480 : Winning 26 0x202488028 0x1122010000480 :=
  nodePacked 12 0 false
    [(0xfff6ed95edb76b57, .fork 51 35 38),
    (0x800000000, .force 38 51 (.fork 6 9 54)),
    (0x4000000000, .force 35 51 (.force 9 6 (.fork 13 1 14))),
    (0x8000000000000, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_202488028_1000122010000480 : Winning 26 0x202488028 0x1000122010000480 :=
  nodePacked 12 0 false
    [(0xedb7ed9dedb76917, .force 38 51 (.fork 6 9 54)),
    (0x248000000000240, .force 18 48 (.force 16 17 (.force 26 30 (.force 27 24 (.fork 31 21 23))))),
    (0x4000000000, .force 35 51 (.force 9 6 (.fork 13 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20260100a_8222010020001 : Winning 26 0x20260100a 0x8222010020001 :=
  nodePacked 34 2 false
    [(0x6db79099cc0cedb4, .force 6 9 (.force 23 20 (.force 38 54 (.force 63 43 (.fork 46 29 42))))),
    (0x240000000000240, .force 23 20 (.force 63 43 (.force 46 29 (.force 42 38 (.force 2 62 (.fork 18 48 50)))))),
    (0x8000090021910000, .force 6 9 (.force 38 54 (.force 42 46 (.force 2 62 (.fork 18 48 50))))),
    (0x4000000000, .force 18 48 (.force 26 30 (.force 23 20 (.force 9 6 (.force 13 5 (.force 15 14 (.force 63 43 (.fork 31 16 47)))))))),
    (0x1000440000000000, .force 6 9 (.force 20 23 (.force 32 35 (.force 48 18 (.force 36 24 (.force 4 52 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202608028_1222004000840 : Winning 26 0x202608028 0x1222004000840 :=
  nodePacked 56 0 false
    [(0x200e000020022407, .force 23 20 (.force 19 28 (.force 31 27 (.fork 63 43 47)))),
    (0xdef0ddddd99d5390, .force 17 29 (.force 1 49 (.fork 0 2 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202608201_1011020000040028 : Winning 26 0x202608201 0x1011020000040028 :=
  nodePacked 56 1 false
    [(0x6eee70dc0d907dd6, .force 29 17 (.force 63 42 (.force 31 47 (.fork 28 19 30)))),
    (0x8000840090090000, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))),
    (0x92160020000, .force 23 20 (.force 19 28 (.force 31 27 (.fork 63 42 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202608201_1101020000040028 : Winning 26 0x202608201 0x1101020000040028 :=
  nodePacked 52 1 false
    [(0x2002020022082, .force 20 23 (.force 4 36 (.force 12 8 (.fork 38 51 55)))),
    (0xeeecfdddd9995554, .force 17 29 (.force 49 1 (.fork 37 7 13)))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1004001202089_200a00e008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1004001202089_a00200e008010,
     True.intro⟩

public theorem win_202611800_100222014008000 : Winning 26 0x202611800 0x100222014008000 :=
  nodePacked 48 0 false
    [(0xeefedddd899067f7, .force 18 3 (.fork 17 19 29)),
    (0x200e0008, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000202611800_100222054008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000202611800_1100222014008000,
     True.intro⟩

public theorem win_202611800_101222014000000 : Winning 26 0x202611800 0x101222014000000 :=
  nodePacked 15 0 false
    [(0xeea6dd9de99e6537, .force 3 7 (.force 6 9 (.fork 38 51 54))),
    (0x88, .force 17 29 (.force 19 18 (.force 23 20 (.force 51 38 (.fork 27 31 39))))),
    (0x48004000000240, .force 3 7 (.force 23 20 (.force 29 17 (.fork 63 43 46))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202619800_111222014000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202619800_1101222014000000,
     True.intro⟩

public theorem win_202618008_1222014000800 : Winning 26 0x202618008 0x1222014000800 :=
  nodePacked 56 0 false
    [(0x56fe55dd010057f7, .force 17 29 (.force 23 20 (.force 19 18 (.force 31 27 (.fork 63 43 47))))),
    (0x20000000c00c2000, .force 29 17 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.fork 38 51 54)))))),
    (0x20020000, .force 23 20 (.force 63 43 (.force 42 0 (.force 59 8 (.force 51 55 (.force 27 39 (.fork 19 31 35))))))),
    (0x8800880008900000, .force 17 29 (.force 1 49 (.force 0 2 (.force 19 18 (.fork 51 34 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202618800_111222004000000 : Winning 26 0x202618800 0x111222004000000 :=
  nodePacked 60 0 false
    [(0xeeeeddddc99077ff, .force 19 28 (.fork 17 18 29)),
    (0x300e0000, .force 23 20 (.force 3 7 (.force 63 43 (.force 42 0 (.fork 62 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202618800_1101222004000000 : Winning 26 0x202618800 0x1101222004000000 :=
  nodePacked 52 0 false
    [(0xceeeddddc99057ff, .force 17 29 (.fork 19 18 28)),
    (0x20000000300e2000, .force 23 20 (.force 7 3 (.force 55 39 (.force 54 53 (.fork 38 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202620003_2062120000004 : Winning 26 0x202620003 0x2062120000004 :=
  nodePacked 47 3 false
    [(0xfffd70dc4000fff8, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))),
    (0x90090000, .force 20 23 (.force 51 34 (.force 38 12 (.force 54 6 (.fork 60 40 57))))),
    (0x40000, .force 20 23 (.force 28 19 (.force 24 16 (.force 40 60 (.force 8 56 (.force 12 4 (.fork 51 34 38))))))),
    (0xd900000, .force 19 28 (.force 51 34 (.force 3 35 (.fork 18 16 48))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10807201100_100564008000010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10807201100_100164408000010,
     True.intro⟩

public theorem win_202620003_2072020000004 : Winning 26 0x202620003 0x2072020000004 :=
  nodePacked 43 3 false
    [(0xfffd70dc4000fff8, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))),
    (0x90090000, .force 51 34 (.force 23 20 (.force 63 3 (.force 55 59 (.fork 38 4 12))))),
    (0x40000, .force 19 28 (.force 23 20 (.force 3 63 (.fork 51 34 35)))),
    (0xd900000, .force 34 51 (.force 19 28 (.force 16 18 (.fork 32 35 48))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_600120a220_2002000e004802,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_600120a220_12002000e004002,
     True.intro⟩

public theorem win_202620003_20e2020000004 : Winning 26 0x202620003 0x20e2020000004 :=
  nodePacked 40 3 false
    [(0xeffd70dcdd0dfff8, .fork 20 23 60),
    (0x1000000000900000, .force 19 28 (.force 16 18 (.force 34 51 (.fork 32 35 48))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402700011_10446100800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402700011_10c46000800100,
     True.intro⟩

public theorem win_202620003_2862020000004 : Winning 26 0x202620003 0x2862020000004 :=
  nodePacked 32 3 false
    [(0xfff570d0dd9dfff8, .fork 34 35 51),
    (0x8000c00000000, .force 19 28 (.fork 16 18 48))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302620003_2872020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302620003_28e2020000004,
     True.intro⟩

public theorem win_202621002_a0220a0000001 : Winning 26 0x202621002 0xa0220a0000001 :=
  nodePacked 48 2 false
    [(0xfff4fddd0d90eff4, .force 18 3 (.fork 19 16 28)),
    (0x40008, .force 20 23 (.force 24 36 (.fork 28 16 19))),
    (0x90000, .force 24 36 (.force 26 27 (.force 23 20 (.fork 18 3 30)))),
    (0x40000000, .force 28 19 (.force 24 36 (.fork 20 16 23)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2001711008_1080000016800081,
     True.intro⟩

public theorem win_202720002_2022020840004 : Winning 26 0x202720002 0x2022020840004 :=
  nodePacked 0 3 false
    [(0x8000000000008, .force 28 19 (.force 24 16 (.force 40 60 (.force 8 56 (.fork 42 59 63))))),
    (0xfff0fdd04400fff0, .force 28 19 (.force 16 24 (.force 34 51 (.fork 32 35 48)))),
    (0x1000999090000, .force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202720003_2022420840004,
     moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602720003_e022020840004),
     True.intro⟩

public theorem win_20300800b_9022008001004 : Winning 26 0x20300800b 0x9022008001004 :=
  nodePacked 60 4 false
    [(0xeed0fcddf4cf6050, .force 10 5 (.force 40 20 (.force 8 56 (.fork 11 7 9)))),
    (0x120000000000fa0, .force 20 40 (.force 28 16 (.force 30 45 (.force 29 31 (.fork 17 21 49))))),
    (0x10000100000, .force 5 10 (.force 13 9 (.force 45 30 (.force 29 61 (.fork 17 21 49))))),
    (0x4000000200000, .force 49 17 (.force 40 20 (.force 8 56 (.force 11 7 (.fork 10 5 9)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_6002414041_40040104209400,
     True.intro⟩

public theorem win_203008a01_1001004441008 : Winning 26 0x203008a01 0x1001004441008 :=
  nodePacked 30 1 false
    [(0xfdfefdedb8bb60d6, .force 41 57 (.fork 10 5 8)),
    (0x520, .force 41 57 (.fork 45 37 60)),
    (0x200020000000000, .force 60 45 (.fork 10 5 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_203008a01_1001044041008 : Winning 26 0x203008a01 0x1001044041008 :=
  nodePacked 22 1 false
    [(0xfffeffedb8bb60d6, .fork 10 5 8),
    (0x520, .force 28 19 (.force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 20 16 (.fork 21 23 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203009009_1222004000900 : Winning 26 0x203009009 0x1222004000900 :=
  nodePacked 56 1 false
    [(0x2426, .force 9 6 (.force 51 38 (.force 35 19 (.fork 34 17 32)))),
    (0xfefeddddf8ff0090, .force 9 6 (.force 1 2 (.fork 13 5 14))),
    (0x4240, .force 10 5 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203009801_111222004000000 : Winning 26 0x203009801 0x111222004000000 :=
  nodePacked 60 1 false
    [(0xeeeec0dde8ae677e, .force 20 40 (.fork 28 16 44)),
    (0x1d0010510000, .force 7 3 (.force 4 8 (.fork 5 6 10)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2202610801_1200044048088,
     True.intro⟩

public theorem win_203009801_1101222004000000 : Winning 26 0x203009801 0x1101222004000000 :=
  nodePacked 52 1 false
    [(0xeeeeddddf8bf60c6, .force 8 4 (.fork 10 5 9)),
    (0x400730, .force 3 7 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2242210801_1020004448088,
     True.intro⟩

public theorem win_203028101_90400002c0008 : Winning 26 0x203028101 0x90400002c0008 :=
  nodePacked 35 1 false
    [(0x2080004000007012, .force 10 5 (.force 26 27 (.force 56 40 (.fork 11 9 41)))),
    (0xdf74f995fcd10ee4, .force 49 1 (.force 12 4 (.fork 13 14 37))),
    (0x22000000000, .force 5 10 (.force 12 4 (.force 13 14 (.fork 1 9 49))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50c041808_d020000430001,
     True.intro⟩

public theorem win_203028101_9040800240008 : Winning 26 0x203028101 0x9040800240008 :=
  nodePacked 19 1 false
    [(0x80006000007012, .force 40 56 (.force 28 22 (.fork 20 16 60))),
    (0xff70fb95fcd10ee4, .force 12 4 (.force 13 14 (.fork 49 1 37))),
    (0x4000000000000, .force 49 1 (.force 12 4 (.fork 13 14 37)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2030a8101_b040800240008,
     True.intro⟩

public theorem win_203028101_b040000240008 : Winning 26 0x203028101 0xb040000240008 :=
  nodePacked 50 1 false
    [(0xff70fbb5f0d10ee6, .force 26 27 (.force 12 4 (.fork 14 13 38))),
    (0x8000400c007010, .force 10 5 (.force 40 56 (.force 60 20 (.force 9 11 (.force 41 57 (.fork 45 30 37))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2018415040_10000000a7200008,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2018415040_1000000087220008,
     True.intro⟩

public theorem win_203208009_b021000001002 : Winning 26 0x203208009 0xb021000001002 :=
  nodePacked 50 2 false
    [(0x7ff079ed70de6ff4, .force 26 27 (.force 31 16 (.fork 63 42 47))),
    (0x80008c010000, .force 11 7 (.force 10 5 (.force 42 63 (.fork 8 9 59)))),
    (0x8000040000000000, .force 26 27 (.force 16 31 (.force 28 20 (.force 19 22 (.fork 17 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203208009_d021000001002 : Winning 26 0x203208009 0xd021000001002 :=
  nodePacked 49 2 false
    [(0xffd0fdcdfcdf4bd4, .force 37 13 (.fork 5 10 53)),
    (0x20002000002420, .force 26 27 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204005029_62100040440 : Winning 26 0x204005029 0x62100040440 :=
  nodePacked 47 1 false
    [(0x206, .force 15 13 (.force 63 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))),
    (0xffff70dcfbfb0990, .force 13 15 (.fork 1 2 9)),
    (0xa000, .force 4 8 (.force 38 50 (.force 25 51 (.force 21 55 (.force 17 29 (.fork 1 2 49))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080043409_204710220,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080043409_204e10220,
     True.intro⟩

public theorem win_204005029_72000040440 : Winning 26 0x204005029 0x72000040440 :=
  nodePacked 43 1 false
    [(0x206, .force 15 13 (.force 11 7 (.force 27 59 (.force 25 24 (.fork 38 50 51))))),
    (0xffff70dcfbfb0990, .force 13 15 (.fork 1 2 9)),
    (0xa000, .force 4 8 (.force 38 50 (.force 55 21 (.force 63 23 (.fork 51 25 59)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000843409_204710220,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000843409_284700220,
     True.intro⟩

public theorem win_204005029_e2000040440 : Winning 26 0x204005029 0xe2000040440 :=
  nodePacked 40 1 false
    [(0xa206, .force 8 4 (.force 24 56 (.force 25 27 (.fork 38 50 51)))),
    (0xffff70dcfbfb0990, .force 13 15 (.fork 1 2 9))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404001829_446101000600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404001829_c46001000600,
     True.intro⟩

public theorem win_204005029_862000040440 : Winning 26 0x204005029 0x862000040440 :=
  nodePacked 32 1 false
    [(0x800000008000a206, .force 34 35 (.force 38 50 (.fork 51 17 25))),
    (0x7fff70dc7bfb0990, .force 13 15 (.fork 1 2 9))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304005029_872000040440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304005029_8e2000040440,
     True.intro⟩

public theorem win_20400804b_222000000e04 : Winning 26 0x20400804b 0x222000000e04 :=
  nodePacked 8 4 false
    [(0xfdf4ddd1f9f050b0, .force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0xa000400022000, .force 4 12 (.force 5 7 (.force 18 48 (.force 22 30 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))))),
    (0x1000800090000, .force 17 49 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 4 38))))),
    (0x40000, .force 12 4 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 24 36 (.force 25 27 (.force 21 29 (.fork 42 59 63)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20400814b_222002000e04,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20400814b_200222000000e04,
     True.intro⟩

public theorem win_2040080a9_2000640c02 : Winning 26 0x2040080a9 0x2000640c02 :=
  nodePacked 12 2 false
    [(0xdffffdddfb0b6004, .fork 4 6 8),
    (0x110, .force 9 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.force 41 57 (.force 35 44 (.force 48 36 (.fork 32 16 34))))))))),
    (0x240, .force 8 4 (.force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.force 40 56 (.force 20 60 (.force 48 36 (.fork 16 28 32)))))))))]
    [20, 23, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040090a9_2000740c02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040090a9_2000e40c02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040090a9_22000640c02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040090a9_2000002000640c02,
     True.intro⟩

public theorem win_20400900b_9020000200844 : Winning 26 0x20400900b 0x9020000200844 :=
  nodePacked 38 4 false
    [(0xfff0fdbdfbdf07b0, .fork 14 13 50),
    (0x6000, .force 10 5 (.force 42 58 (.force 46 34 (.force 63 29 (.force 43 23 (.force 47 31 (.force 37 32 (.fork 39 35 36)))))))),
    (0x2000000000000, .force 50 14 (.force 10 5 (.force 42 58 (.force 46 34 (.force 63 29 (.force 43 23 (.force 47 31 (.force 37 32 (.fork 39 35 36))))))))),
    (0x4000000000000, .force 49 17 (.force 10 5 (.force 13 14 (.force 42 58 (.force 34 46 (.force 32 35 (.fork 37 25 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400900b_b020000200804 : Winning 26 0x20400900b 0xb020000200804 :=
  nodePacked 50 4 false
    [(0xfff0fdbdfbdf07f0, .fork 14 13 38),
    (0x2000, .force 10 5 (.force 58 42 (.force 38 14 (.force 6 9 (.fork 54 22 62))))),
    (0x4000000000, .force 9 6 (.fork 13 5 14))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_6001e81000_800000100e100048,
     True.intro⟩

public theorem win_204009109_1020000020e10 : Winning 26 0x204009109 0x1020000020e10 :=
  nodePacked 25 1 false
    [(0xfff0fdbdf9fd00e6, .force 38 51 (.fork 14 13 50)),
    (0xe004000006000, .force 24 27 (.force 40 56 (.force 59 42 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009109_5020000020c10 : Winning 26 0x204009109 0x5020000020c10 :=
  nodePacked 51 1 false
    [(0xfff2fd3df0fd62e6, .force 27 39 (.fork 25 24 38)),
    (0x3000000, .force 27 39 (.force 19 35 (.force 31 23 (.force 21 16 (.fork 63 42 47))))),
    (0x8008000000, .force 25 38 (.force 35 19 (.force 32 34 (.force 2 1 (.force 13 14 (.force 37 49 (.fork 42 47 59))))))),
    (0x4000000000, .force 9 6 (.force 27 39 (.force 25 24 (.force 42 59 (.force 2 1 (.force 22 62 (.fork 19 28 35)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
