module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_22c06600142_2108444020081208 : Winning 22 0x22c06600142 0x2108444020081208 :=
  nodePacked 63 0 false
    [(0x5ef79990d997ccb5, .fork 33 32 45),
    (0x2000, .force 45 33 (.force 53 5 (.fork 48 15 58))),
    (0x200300000000, .force 13 49 (.force 7 52 (.fork 5 4 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c26000452_82000000b1b09 : Winning 22 0x22c26000452 0x82000000b1b09 :=
  nodePacked 18 2 false
    [(0x400020000c004, .force 7 5 (.fork 22 30 52)),
    (0xfff3ddd0d9f02020, .force 32 33 (.fork 2 14 50)),
    (0x80, .force 15 48 (.force 32 33 (.fork 2 14 50))),
    (0x100000000, .force 48 15 (.force 7 5 (.fork 2 14 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c26000452_82000000e1b09 : Winning 22 0x22c26000452 0x82000000e1b09 :=
  nodePacked 16 2 false
    [(0xdff7ddd059d06024, .force 33 32 (.fork 21 31 61)),
    (0x80, .force 15 48 (.force 33 32 (.fork 21 31 61))),
    (0x2000000180208000, .force 7 5 (.force 14 2 (.fork 38 44 50))),
    (0x200000000, .force 48 15 (.force 7 5 (.fork 21 31 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c26010052_82000000e1b09 : Winning 22 0x22c26010052 0x82000000e1b09 :=
  nodePacked 10 2 false
    [(0xdff7ddd059d06024, .force 33 32 (.fork 21 31 61)),
    (0x80, .force 15 48 (.force 33 32 (.fork 21 31 61))),
    (0x2000000180208000, .force 7 5 (.force 14 2 (.fork 38 44 50))),
    (0x200000000, .force 48 15 (.force 7 5 (.fork 21 31 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c26040052_82000000b1b09 : Winning 22 0x22c26040052 0x82000000b1b09 :=
  nodePacked 10 2 false
    [(0x400020000c004, .force 7 5 (.fork 22 30 52)),
    (0xfff3ddd0d9f02020, .force 32 33 (.fork 2 14 50)),
    (0x80, .force 15 48 (.force 32 33 (.fork 2 14 50))),
    (0x100000000, .force 48 15 (.force 7 5 (.fork 2 14 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c26200450_82000000b1b09 : Winning 22 0x22c26200450 0x82000000b1b09 :=
  nodePacked 18 1 false
    [(0xfff2ddd2d9d02022, .fork 2 14 50),
    (0x4000000004004, .force 1 61 (.fork 5 7 53)),
    (0x80, .force 15 48 (.force 32 33 (.fork 2 14 50))),
    (0x8000, .force 7 5 (.fork 2 14 50)),
    (0x100000000, .force 48 15 (.force 7 5 (.fork 2 14 50))),
    (0x1000000000000, .force 32 33 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_24001c39003_10000000be284008 : Winning 22 0x24001c39003 0x10000000be284008 :=
  nodePacked 30 2 false
    [(0xeffeeda600142ff4, .force 35 44 (.fork 48 32 36)),
    (0x1101900000000, .force 51 34 (.force 4 8 (.force 6 54 (.fork 5 7 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24001c39003_10000000de284008 : Winning 22 0x24001c39003 0x10000000de284008 :=
  nodePacked 29 2 false
    [(0xaff6bdaa00142ff4, .force 51 34 (.fork 48 32 36)),
    (0x9001500000000, .force 35 44 (.force 4 8 (.force 5 10 (.fork 6 7 54))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24021c39003_10004000de284008,
     moveForcesPacked 46 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_242c384c009_b0000147b1002),
     True.intro⟩

public theorem win_2400de80202_2009000882141048 : Winning 22 0x2400de80202 0x2009000882141048 :=
  nodePacked 33 0 false
    [(0x2000400020001, .force 50 14 (.force 37 45 (.fork 5 13 53))),
    (0xdfd4dd915001cd94, .force 49 17 (.force 37 45 (.fork 5 13 53))),
    (0x20202020002020, .force 11 56 (.force 43 59 (.force 42 40 (.fork 10 8 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400de80202_200d000882101048 : Winning 22 0x2400de80202 0x200d000882101048 :=
  nodePacked 49 0 false
    [(0xdff0fdb03000edb5, .force 17 33 (.fork 18 16 30)),
    (0x140050000, .force 33 17 (.force 37 45 (.fork 5 13 53))),
    (0x600020000, .force 18 30 (.force 5 13 (.force 37 53 (.force 39 36 (.fork 7 52 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24010858189_80e4620850 : Winning 22 0x24010858189 0x80e4620850 :=
  nodePacked 25 1 false
    [(0xfffefd3c09187626, .fork 48 32 33),
    (0x1000300000000, .force 35 44 (.fork 51 12 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_24010858189_800000e4620850 : Winning 22 0x24010858189 0x800000e4620850 :=
  nodePacked 25 1 false
    [(0xff7efdbc09187626, .fork 48 32 33),
    (0x1000300000000, .force 35 44 (.fork 51 12 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_24010858189_1000000e4620850 : Winning 22 0x24010858189 0x1000000e4620850 :=
  nodePacked 25 1 false
    [(0xfefefdbc09187626, .fork 48 32 33),
    (0x1000300000000, .force 35 44 (.fork 51 12 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_24018439801_10010000e6240018 : Winning 22 0x24018439801 0x10010000e6240018 :=
  nodePacked 33 1 false
    [(0xeee6fd39019867e6, .fork 51 34 39),
    (0x8008400000000, .force 5 10 (.force 13 14 (.fork 1 9 49)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24218439801_10110000e6240018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24218439801_11010000e6240018,
     True.intro⟩

public theorem win_24020858189_80d4680850 : Winning 22 0x24020858189 0x80d4680850 :=
  nodePacked 25 1 false
    [(0xfffefd3c09127626, .fork 48 32 33),
    (0x1000300000000, .force 42 59 (.fork 43 40 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_24020858189_800000d4680850 : Winning 22 0x24020858189 0x800000d4680850 :=
  nodePacked 25 1 false
    [(0xff7efdbc09127626, .fork 48 32 33),
    (0x1000300000000, .force 12 51 (.fork 63 43 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_24020858189_1000000d4680850 : Winning 22 0x24020858189 0x1000000d4680850 :=
  nodePacked 25 1 false
    [(0xfefefdbc09127626, .fork 48 32 33),
    (0x1000300000000, .force 12 51 (.fork 63 43 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_24104623480_7002002018071 : Winning 22 0x24104623480 0x7002002018071 :=
  nodePacked 51 1 false
    [(0xeff0ed96e99c4b06, .force 44 35 (.fork 60 3 28)),
    (0x1000000010000008, .force 44 35 (.force 40 36 (.fork 42 43 58))),
    (0x100800000000, .force 42 58 (.force 46 34 (.force 61 1 (.fork 29 45 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2420de00202_2009000882141048 : Winning 22 0x2420de00202 0x2009000882141048 :=
  nodePacked 19 0 false
    [(0x2000400020001, .force 50 14 (.force 37 45 (.fork 5 13 53))),
    (0xdfd4dd915001cd94, .force 49 17 (.force 37 45 (.fork 5 13 53))),
    (0x20202020002020, .force 11 56 (.force 43 59 (.force 42 40 (.fork 10 8 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2420de80002_2009000882141048 : Winning 22 0x2420de80002 0x2009000882141048 :=
  nodePacked 9 0 false
    [(0x2000400020001, .force 50 14 (.force 37 45 (.fork 5 13 53))),
    (0xdfd4dd915001cd94, .force 49 17 (.force 37 45 (.fork 5 13 53))),
    (0x20202020002020, .force 11 56 (.force 43 59 (.force 42 40 (.fork 10 8 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24243208380_201001004543018 : Winning 22 0x24243208380 0x201001004543018 :=
  nodePacked 52 0 false
    [(0xedeedd8db88b4c67, .fork 45 37 60),
    (0x1000202000000000, .force 40 56 (.fork 42 43 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_24243208380_211001004443018 : Winning 22 0x24243208380 0x211001004443018 :=
  nodePacked 20 0 false
    [(0xedeeddad08804c67, .force 60 45 (.force 29 17 (.fork 28 16 31))),
    (0x10002000b00b0000, .force 56 40 (.force 10 11 (.force 0 5 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2482801b005_b000100007204202 : Winning 22 0x2482801b005 0xb000100007204202 :=
  nodePacked 62 3 false
    [(0x4000e0008, .force 39 51 (.force 43 47 (.fork 42 22 40))),
    (0xff7ed33d0d00df0, .force 51 39 (.force 17 34 (.fork 19 3 18))),
    (0x8008000000000, .force 42 22 (.force 34 46 (.fork 32 33 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000661824_20000c0208809b : Winning 22 0x26000661824 0x20000c0208809b :=
  nodePacked 51 6 false
    [(0xeed7dd91b9916740, .force 33 45 (.fork 26 30 56)),
    (0x4000000, .force 33 45 (.force 20 23 (.force 54 6 (.force 60 57 (.force 28 44 (.force 24 16 (.fork 36 39 48))))))),
    (0x40000000, .force 6 54 (.force 14 10 (.fork 26 50 56))),
    (0x1100200000000000, .force 6 54 (.force 14 10 (.fork 26 30 50)))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1020806628064_8002020090e8b,
     True.intro⟩

public theorem win_26000661824_20000e0200809b : Winning 22 0x26000661824 0x20000e0200809b :=
  nodePacked 32 6 false
    [(0xbfd77990fd916740, .fork 42 47 62),
    (0x4008840000000000, .force 19 16 (.fork 26 30 56))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26100661824_20000e0208809b,
     True.intro⟩

public theorem win_26000661824_2400080208809b : Winning 22 0x26000661824 0x2400080208809b :=
  nodePacked 51 6 false
    [(0xfed3fd97b9916740, .fork 26 30 56),
    (0x100000044000000, .force 42 62 (.force 43 40 (.force 46 34 (.force 63 29 (.fork 59 27 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260083c0209_10001b7410080 : Winning 22 0x260083c0209 0x10001b7410080 :=
  nodePacked 30 1 false
    [(0x2080009000800006, .force 12 6 (.fork 35 44 51)),
    (0xdf7efd0e0002fd70, .force 36 39 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_260083c0209_10001d7410080 : Winning 22 0x260083c0209 0x10001d7410080 :=
  nodePacked 29 1 false
    [(0x2000000000001076, .force 36 39 (.fork 35 44 51)),
    (0xdffefd9e0082ed00, .force 12 6 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_260083c0209_1000b17410080 : Winning 22 0x260083c0209 0x1000b17410080 :=
  nodePacked 34 1 false
    [(0x7ffeb990e082ed06, .force 12 6 (.fork 42 46 63)),
    (0x8000440000001070, .force 36 39 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_26008628214_8000810601202b : Winning 22 0x26008628214 0x8000810601202b :=
  nodePacked 48 6 false
    [(0xee6edd10b11c5d40, .force 45 33 (.force 60 30 (.fork 52 7 56))),
    (0x10000000000080, .force 23 20 (.force 31 19 (.force 45 33 (.force 47 63 (.fork 44 35 46))))),
    (0x800000, .force 7 52 (.force 42 62 (.force 43 40 (.force 11 59 (.force 10 8 (.fork 6 14 54)))))),
    (0x1100200e40000000, .force 6 54 (.force 10 14 (.force 11 8 (.force 43 59 (.fork 42 40 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26008628214_8100810600202b : Winning 22 0x26008628214 0x8100810600202b :=
  nodePacked 16 6 false
    [(0xef7efc1c71005dc0, .force 23 20 (.fork 19 18 31)),
    (0xc0000, .force 33 45 (.force 6 54 (.force 10 14 (.force 11 8 (.force 43 59 (.fork 42 40 62)))))),
    (0x1000010280100000, .force 18 19 (.force 42 62 (.fork 34 46 50))),
    (0x800000, .force 7 52 (.force 42 62 (.force 34 46 (.fork 18 19 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600a304128_2800800042b013 : Winning 22 0x2600a304128 0x2800800042b013 :=
  nodePacked 34 2 false
    [(0xf7d5b919f58d0ec4, .fork 42 46 59),
    (0x802440000000000, .force 33 45 (.fork 35 32 44))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2640a304128_2800820042b013,
     True.intro⟩

public theorem win_260283c0208_10000d7410081 : Winning 22 0x260283c0208 0x10000d7410081 :=
  nodePacked 32 1 false
    [(0xff6efd0e0002fd66, .force 36 39 (.fork 4 52 55)),
    (0x90009000800010, .force 12 6 (.force 5 53 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_260283c0208_10001d7410080 : Winning 22 0x260283c0208 0x10001d7410080 :=
  nodePacked 0 1 false
    [(0x2000000000001076, .force 36 39 (.fork 35 44 51)),
    (0xdffefd9e0082ed00, .force 12 6 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_260283c9000_1000700057410000 : Winning 22 0x260283c9000 0x1000700057410000 :=
  nodePacked 47 0 false
    [(0x2fff0d9f00022fff, .fork 31 23 63),
    (0xc000000080800000, .force 14 13 (.fork 39 36 51))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_6282a158008_80008880d4e00080,
     True.intro⟩

public theorem win_260483c0208_10000b7410081 : Winning 22 0x260483c0208 0x10000b7410081 :=
  nodePacked 32 1 false
    [(0xff6efd0e0002fd66, .force 36 39 (.fork 4 52 55)),
    (0x90009000800010, .force 12 6 (.force 5 53 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_260483c0208_10001b7410080 : Winning 22 0x260483c0208 0x10001b7410080 :=
  nodePacked 0 1 false
    [(0x2080009000800006, .force 12 6 (.fork 35 44 51)),
    (0xdf7efd0e0002fd70, .force 36 39 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_261083c0208_10000b7410081 : Winning 22 0x261083c0208 0x10000b7410081 :=
  nodePacked 30 1 false
    [(0xff6efd0e0002fd66, .force 36 39 (.fork 4 52 55)),
    (0x90009000800010, .force 12 6 (.force 5 53 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_261083c0208_10000d7410081 : Winning 22 0x261083c0208 0x10000d7410081 :=
  nodePacked 29 1 false
    [(0xff6efd0e0002fd66, .force 36 39 (.fork 4 52 55)),
    (0x90009000800010, .force 12 6 (.force 5 53 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26201e98000_808820080e100088 : Winning 22 0x26201e98000 0x808820080e100088 :=
  nodePacked 59 0 false
    [(0x5775dd95f0007f75, .force 17 18 (.fork 1 49 61)),
    (0x2002000000060002, .force 5 53 (.force 0 10 (.force 48 32 (.fork 36 12 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2640a300128_2800800042b013 : Winning 22 0x2640a300128 0x2800800042b013 :=
  nodePacked 14 2 false
    [(0xf7d5b919f58d0ec4, .fork 42 46 59),
    (0x802440000000000, .force 33 45 (.fork 35 32 44))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2640a304128_2800820042b013,
     True.intro⟩

public theorem win_26410a31008_b000b02480011 : Winning 22 0x26410a31008 0xb000b02480011 :=
  nodePacked 50 1 false
    [(0xfff0fd906914afe6, .fork 26 14 31),
    (0x84004000, .force 42 46 (.fork 43 40 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_26410a31008_d000b02480011 : Winning 22 0x26410a31008 0xd000b02480011 :=
  nodePacked 49 1 false
    [(0x7ff0b090ed14efe6, .force 42 46 (.fork 43 40 63)),
    (0x80004d0000000000, .force 61 1 (.fork 53 5 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_26410a38008_9088b02480001 : Winning 22 0x26410a38008 0x9088b02480001 :=
  nodePacked 47 1 false
    [(0x7ff0751069147ff6, .fork 31 26 63),
    (0x84000000, .force 7 11 (.force 4 55 (.fork 5 6 53))),
    (0x8000000000000000, .force 11 7 (.fork 26 31 56))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_63893020009_1101110704211000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_63893020009_1011110704211000,
     True.intro⟩

public theorem win_26410a38008_b008b02480001 : Winning 22 0x26410a38008 0xb008b02480001 :=
  nodePacked 50 1 false
    [(0xfff0751069143ff6, .fork 26 14 31),
    (0x800084004000, .force 43 63 (.fork 42 40 46))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_1048034881809_10800000b738100,
     True.intro⟩

public theorem win_26410a38008_d008b02480001 : Winning 22 0x26410a38008 0xd008b02480001 :=
  nodePacked 49 1 false
    [(0xfef0751069147776, .force 11 7 (.fork 26 31 56)),
    (0x100800084000880, .force 43 63 (.fork 42 40 46))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10480148a1809_10800002b718100,
     True.intro⟩

public theorem win_26604688001_d2409400000a8 : Winning 22 0x26604688001 0xd2409400000a8 :=
  nodePacked 49 1 false
    [(0xa880008000820012, .force 6 54 (.fork 25 13 28)),
    (0x5770d910bb157f44, .force 4 55 (.fork 1 17 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2810360c014_d007004011101 : Winning 22 0x2810360c014 0xd007004011101 :=
  nodePacked 49 1 false
    [(0xa000400220000002, .force 6 10 (.force 7 5 (.fork 3 11 60))),
    (0x5ff0bd0cd89c2ee8, .force 17 29 (.fork 1 33 61))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c014_d007004031101,
     True.intro⟩

public theorem win_2810360c104_5007004111011 : Winning 22 0x2810360c104 0x5007004111011 :=
  nodePacked 52 1 false
    [(0xf6e0f00ef88e2eea, .force 40 56 (.fork 42 43 59)),
    (0x100010000000000, .force 60 3 (.fork 42 59 62)),
    (0x2040000000000, .force 51 27 (.force 9 57 (.fork 10 6 11))),
    (0x80000000000, .force 40 56 (.fork 42 59 62)),
    (0x800000000000000, .force 40 56 (.fork 42 43 62))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2062424081094_8088004a0222000b,
     True.intro⟩

public theorem win_2810360c104_d007004011011 : Winning 22 0x2810360c104 0xd007004011011 :=
  nodePacked 49 1 false
    [(0xb7f0f90af80c2eea, .force 20 23 (.fork 42 59 62)),
    (0x4800040400800000, .force 17 29 (.fork 1 33 61))]
    [17, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c104_d007004031011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c104_d007004111011,
     True.intro⟩

public theorem win_28106a48024_80088c288000000b : Winning 22 0x28106a48024 0x80088c288000000b :=
  nodePacked 19 4 false
    [(0x7777715659507fd0, .fork 17 16 29),
    (0x800000020010000, .force 55 7 (.fork 22 20 28)),
    (0x20000, .force 34 50 (.fork 22 20 28))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28106ac8024_80888c288000000b,
     True.intro⟩

public theorem win_28186320028_b000028898401 : Winning 22 0x28186320028 0xb000028898401 :=
  nodePacked 50 1 false
    [(0x200000002202, .force 37 53 (.fork 38 14 36)),
    (0xddd0dd7e514459d4, .force 1 61 (.fork 9 13 57)),
    (0x2220000000000000, .force 38 14 (.force 36 37 (.fork 44 35 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28186320028_d000028898401 : Winning 22 0x28186320028 0xd000028898401 :=
  nodePacked 49 1 false
    [(0xffd0fd5e51445bd6, .fork 37 13 53),
    (0x20002000002000, .fork 1 33 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_28186320408_b000028898021 : Winning 22 0x28186320408 0xb000028898021 :=
  nodePacked 50 1 false
    [(0xece0fd7e514470d6, .force 11 56 (.fork 9 8 57)),
    (0x1310000000000b00, .force 42 58 (.force 37 47 (.fork 38 14 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28186320408_d000028898021 : Winning 22 0x28186320408 0xd000028898021 :=
  nodePacked 49 1 false
    [(0x2000000200000002, .force 11 56 (.fork 9 8 57)),
    (0xdff0fd7c51447bd4, .fork 1 33 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_28226a10009_82000d84e8000 : Winning 22 0x28226a10009 0x82000d84e8000 :=
  nodePacked 60 1 false
    [(0x6ff7d17d01107ff6, .fork 63 42 43),
    (0xc0000000000, .fork 1 2 61)]
    [63] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_102428208300d_e000404674002,
     True.intro⟩

public theorem win_28226a10009_80080000d84e8000 : Winning 22 0x28226a10009 0x80080000d84e8000 :=
  nodePacked 47 1 false
    [(0x3000000000000006, .force 45 37 (.force 35 43 (.fork 32 34 48))),
    (0x47775d7d01107ff0, .fork 1 2 61),
    (0x800000000000000, .force 55 7 (.fork 1 2 61))]
    [45, 55] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_50a1e421001_9080081bd0008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_50a1e421001_b000081bd0008,
     True.intro⟩

public theorem win_28403202168_a00000802d407 : Winning 22 0x28403202168 0xa00000802d407 :=
  nodePacked 33 4 false
    [(0xffd0dd59f4dd0a90, .fork 37 45 53),
    (0x24202000000000, .force 48 18 (.force 40 56 (.fork 42 43 59)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28603202168_b00000802d407,
     True.intro⟩

public theorem win_28403202838_800000802d741 : Winning 22 0x28403202838 0x800000802d741 :=
  nodePacked 2 1 false
    [(0xffd5fd5bf4dd0082, .fork 37 49 53),
    (0x22002000000000, .force 55 38 (.force 23 7 (.fork 22 20 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28426218401_8446190022020 : Winning 22 0x28426218401 0x8446190022020 :=
  nodePacked 47 1 false
    [(0x2, .force 9 57 (.fork 11 8 56)),
    (0xfcf7391a49dc50dc, .force 11 56 (.fork 9 8 57)),
    (0x300000000000b00, .force 1 61 (.force 3 2 (.force 43 35 (.force 23 63 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a001644a10_100120000b4e8 : Winning 22 0x2a001644a10 0x100120000b4e8 :=
  nodePacked 0 1 false
    [(0xfefefd4dba9b0106, .fork 26 30 56),
    (0x100000044000000, .force 25 57 (.force 28 19 (.fork 20 16 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a0841a0218_80004072e000c0 : Winning 22 0x2a0841a0218 0x80004072e000c0 :=
  nodePacked 54 0 false
    [(0xff36dd1d0900ed27, .force 18 16 (.fork 33 45 48)),
    (0x1200200051000, .force 51 35 (.force 60 57 (.fork 0 34 40)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2052034840203_22200200027b0008,
     True.intro⟩

public theorem win_2a186320008_9000028898221 : Winning 22 0x2a186320008 0x9000028898221 :=
  nodePacked 10 1 false
    [(0xfbf0795e514459d4, .fork 42 47 58),
    (0x2000, .force 1 61 (.force 45 33 (.fork 42 47 58))),
    (0x404840000000000, .force 49 13 (.fork 1 33 61))]
    [1, 49] (by decide +kernel)
    ⟨moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a186322408_b000028898223),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a186320408_b000028898221,
     True.intro⟩

public theorem win_2a186320008_b000028898201 : Winning 22 0x2a186320008 0xb000028898201 :=
  nodePacked 50 1 false
    [(0xfff0fd0e514439d6, .fork 38 14 36),
    (0x5000004400, .force 5 53 (.force 47 42 (.force 35 43 (.fork 33 34 45))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_103281a620004_122800002119000b,
     True.intro⟩

end TicTacToe.Qubic
