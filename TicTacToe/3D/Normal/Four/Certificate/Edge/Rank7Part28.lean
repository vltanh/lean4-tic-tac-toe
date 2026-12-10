module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5006600001_800842000001110 : Winning 26 0x5006600001 0x800842000001110 :=
  nodePacked 32 1 false
    [(0xf7fe7b8e799eeeee, .fork 16 31 48),
    (0x1000080010000, .force 20 23 (.fork 40 44 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006604000_700200000b000 : Winning 26 0x5006604000 0x700200000b000 :=
  nodePacked 51 0 false
    [(0xff60ff8ff90f0fef, .force 20 23 (.fork 4 52 55)),
    (0x90000000900010, .force 28 19 (.force 31 16 (.fork 29 17 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006800084_10002000700030 : Winning 26 0x5006800084 0x10002000700030 :=
  nodePacked 53 0 false
    [(0xff47ff0fe00e6f4b, .force 39 55 (.force 27 24 (.fork 51 12 15))),
    (0x9001000, .force 50 14 (.force 34 18 (.force 55 39 (.force 42 46 (.force 58 10 (.force 63 48 (.fork 59 8 51))))))),
    (0x88008010018000, .force 14 50 (.force 10 6 (.force 58 42 (.force 24 27 (.fork 48 12 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006800084_30002000700010 : Winning 26 0x5006800084 0x30002000700010 :=
  nodePacked 5 0 false
    [(0xff06ff8ff00fef4b, .force 12 51 (.fork 24 27 48)),
    (0x9000009001000, .force 14 50 (.force 10 6 (.force 0 15 (.force 1 3 (.force 9 13 (.force 11 8 (.fork 41 56 57))))))),
    (0x40000000000000, .force 55 39 (.force 12 51 (.fork 24 27 48)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50068000a4_b0002000700010,
     True.intro⟩

public theorem win_5008211001_17188000 : Winning 26 0x5008211001 0x17188000 :=
  nodePacked 22 1 false
    [(0xff7fff0fe0866eee, .force 37 39 (.fork 4 8 55)),
    (0x8000a000000110, .force 48 32 (.force 6 54 (.force 3 9 (.force 1 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008211001_17508000 : Winning 26 0x5008211001 0x17508000 :=
  nodePacked 19 1 false
    [(0xff7fff0fa0826eee, .force 37 39 (.fork 4 8 55)),
    (0x80000040000110, .force 18 17 (.force 32 48 (.force 37 39 (.fork 42 47 63)))),
    (0xa000000000, .force 48 32 (.fork 4 8 55))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008291001_17548000,
     True.intro⟩

public theorem win_5008291000_17540000 : Winning 26 0x5008291000 0x17540000 :=
  nodePacked 30 0 false
    [(0xff7fff0f2002ef6f, .force 23 31 (.force 55 4 (.fork 39 7 37))),
    (0x80000000800010, .force 39 37 (.force 15 51 (.force 13 14 (.force 45 60 (.force 61 29 (.force 41 1 (.force 44 35 (.force 40 32 (.force 42 43 (.fork 46 34 47)))))))))),
    (0xa080000080, .force 4 55 (.force 0 8 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 3 (.fork 32 33 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008601400_8008000008071 : Winning 26 0x5008601400 0x8008000008071 :=
  nodePacked 7 1 false
    [(0xfff0ff0b600c6b0e, .force 20 23 (.force 24 48 (.force 16 28 (.fork 26 25 31)))),
    (0x6000086910000, .force 48 24 (.force 52 37 (.force 60 56 (.force 41 3 (.fork 44 28 35))))),
    (0x1000001000000, .force 23 20 (.force 19 31 (.force 28 25 (.force 60 44 (.force 3 41 (.force 63 43 (.force 62 61 (.force 42 2 (.fork 46 29 34))))))))),
    (0x2010000000, .force 23 20 (.force 24 48 (.force 26 25 (.fork 31 16 19))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008601480_8008000028071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008601480_8008400008071,
     True.intro⟩

public theorem win_5008601400_8008000028031 : Winning 26 0x5008601400 0x8008000028031 :=
  nodePacked 34 1 false
    [(0xadb7bb2bf79d2b8a, .force 6 54 (.force 2 14 (.fork 42 46 62))),
    (0x5240440000004004, .force 20 23 (.force 24 48 (.force 26 25 (.fork 16 28 31))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5408601400_8008000028071,
     True.intro⟩

public theorem win_5008601400_8008400008031 : Winning 26 0x5008601400 0x8008400008031 :=
  nodePacked 17 1 false
    [(0xfff6ff2bd09d6b0e, .force 25 29 (.fork 24 26 48)),
    (0x1000027000080, .force 6 54 (.force 2 14 (.force 3 9 (.force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008621400_8008400008071,
     True.intro⟩

public theorem win_5008621000_8008400008031 : Winning 26 0x5008621000 0x8008400008031 :=
  nodePacked 10 1 false
    [(0xfff6ff2bd09d6b0e, .force 25 29 (.fork 24 26 48)),
    (0x1000027000080, .force 6 54 (.force 2 14 (.force 3 9 (.force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008621400_8008400008071,
     True.intro⟩

public theorem win_5008621000_8008400008411 : Winning 26 0x5008621000 0x8008400008411 :=
  nodePacked 5 1 false
    [(0xfff6ff2bd09d6bce, .force 25 29 (.fork 24 26 48)),
    (0x1000005000000, .force 25 29 (.force 19 28 (.fork 23 20 31))),
    (0x2000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 30 31))))),
    (0x20000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 25 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500a600001_1008008044108000 : Winning 26 0x500a600001 0x1008008044108000 :=
  nodePacked 45 1 false
    [(0x6536cb0fa10f0e6e, .force 4 55 (.force 8 12 (.fork 42 59 63))),
    (0x8080000000000090, .force 29 17 (.force 61 13 (.force 41 1 (.force 44 35 (.force 47 46 (.force 32 40 (.fork 37 33 42))))))),
    (0xa00040000801100, .force 54 6 (.force 28 19 (.force 55 4 (.force 53 52 (.force 29 17 (.force 13 61 (.fork 37 5 49))))))),
    (0x100010006000, .force 4 55 (.force 12 8 (.force 29 17 (.fork 63 42 46))))]
    [37, 48, 54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26422108000_1008250000220001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26422108000_9008250000020001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26422108000_1208250000020001,
     True.intro⟩

public theorem win_500a600001_100800a004108000 : Winning 26 0x500a600001 0x100800a004108000 :=
  nodePacked 48 1 false
    [(0x6736df0fb00f6e2e, .force 54 6 (.force 4 55 (.fork 12 8 24))),
    (0x88800000018011d0, .force 17 29 (.force 16 32 (.fork 19 18 28)))]
    [30, 45, 54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500a608008_8021002005801000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500a608008_8401002005801000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500a608008_8001002025801000,
     True.intro⟩

public theorem win_500a600001_1008018040108000 : Winning 26 0x500a600001 0x1008018040108000 :=
  nodePacked 45 1 false
    [(0xed37ce2f20066f7e, .force 19 28 (.force 31 23 (.fork 26 16 24))),
    (0x200100010891080, .force 54 6 (.force 42 63 (.force 62 2 (.force 58 50 (.fork 26 10 24))))),
    (0x80000085000000, .force 29 17 (.force 61 13 (.force 1 41 (.force 2 3 (.fork 42 62 63)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26422108000_1208210040020001,
     True.intro⟩

public theorem win_500a600001_1008208004108000 : Winning 26 0x500a600001 0x1008208004108000 :=
  nodePacked 30 1 false
    [(0xedb6df0f01857ffe, .force 29 17 (.fork 28 19 31)),
    (0xa00a0000, .force 4 55 (.force 8 12 (.fork 42 59 63))),
    (0x200000010000000, .force 54 6 (.force 42 63 (.force 62 2 (.fork 46 14 34))))]
    [37, 48, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504a600001_100820a004108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504a600001_1009208004108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504a600001_1048208004108000,
     True.intro⟩

public theorem win_500a600001_1008218000108000 : Winning 26 0x500a600001 0x1008218000108000 :=
  nodePacked 30 1 false
    [(0xedb7de2fb08b7ffe, .fork 26 18 24),
    (0x200000005040000, .force 54 6 (.force 29 17 (.fork 28 19 31)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504a600001_1048218000108000,
     True.intro⟩

public theorem win_500a600001_1009008004108000 : Winning 26 0x500a600001 0x1009008004108000 :=
  nodePacked 37 1 false
    [(0xee00df0fb18f7f0e, .force 54 6 (.force 55 4 (.fork 53 5 52))),
    (0x840000000000d0, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x120000000000020, .force 52 7 (.force 29 17 (.force 63 42 (.force 12 46 (.fork 4 8 55)))))]
    [30, 45, 49, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500e600008_8021002001809000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500e600008_8401002001809000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500e600008_800100200180d000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500e600008_8001002081809000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_500e600008_8001002021809000,
     True.intro⟩

public theorem win_500a600001_1048008004108000 : Winning 26 0x500a600001 0x1048008004108000 :=
  nodePacked 57 1 false
    [(0x6506cb0fa10f0e6e, .force 4 55 (.force 8 12 (.fork 42 59 63))),
    (0x8b0000010807190, .force 41 9 (.force 44 35 (.force 40 32 (.fork 42 43 63)))),
    (0x8000140000000000, .force 41 9 (.force 61 1 (.force 49 53 (.force 29 17 (.fork 13 37 45)))))]
    [30, 37, 45, 48] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423000008_8021401200201000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423000008_8001441200201000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423000008_8401401200201000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423000008_8001401200201001,
     True.intro⟩

public theorem win_500a600001_1048018000108000 : Winning 26 0x500a600001 0x1048018000108000 :=
  nodePacked 57 1 false
    [(0x6507ca2fa50f0e6e, .force 4 55 (.force 8 12 (.fork 42 59 63))),
    (0x88b0140000807090, .force 29 17 (.force 26 24 (.force 30 18 (.fork 31 16 28)))),
    (0x10000100, .force 24 26 (.force 29 17 (.force 63 42 (.fork 12 46 48))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423000008_8021401200041000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423000008_8401401200041000,
     True.intro⟩

public theorem win_500e408000_102a201001000 : Winning 26 0x500e408000 0x102a201001000 :=
  nodePacked 45 0 false
    [(0xeffedd0db0bb6ff7, .fork 30 18 60),
    (0x1000000000000008, .force 18 30 (.force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58))))),
    (0x40000000, .force 14 50 (.force 6 54 (.force 10 2 (.force 5 0 (.force 4 7 (.force 20 52 (.fork 21 23 55)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_700c401200_248028003008000,
     True.intro⟩

public theorem win_500e408000_122a001001000 : Winning 26 0x500e408000 0x122a001001000 :=
  nodePacked 33 0 false
    [(0xeffecd0d00106fff, .force 18 30 (.force 19 28 (.force 16 17 (.fork 31 21 23)))),
    (0x10001000b0ab0000, .force 6 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x40000, .force 19 28 (.force 6 54 (.force 23 31 (.force 20 21 (.force 4 52 (.force 5 7 (.force 10 0 (.fork 14 2 50)))))))),
    (0x40000000, .force 6 54 (.force 14 50 (.force 10 2 (.force 5 0 (.force 4 7 (.force 20 52 (.fork 21 23 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5018201001_2007118000 : Winning 26 0x5018201001 0x2007118000 :=
  nodePacked 48 1 false
    [(0xff7cff8fe0ce4eee, .fork 4 8 55),
    (0x80000000000110, .force 44 60 (.force 41 35 (.force 40 32 (.fork 42 43 63))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000816421000_12080200000d0008,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000816421000_10480200000d0008,
     True.intro⟩

public theorem win_5024400408_8401400000041040 : Winning 26 0x5024400408 0x8401400000041040 :=
  nodePacked 53 0 false
    [(0x7b0ebf0fdb0beb27, .force 37 39 (.force 52 7 (.force 4 20 (.fork 55 21 54)))),
    (0xc0000000b00010, .force 37 39 (.force 7 52 (.force 11 15 (.fork 41 56 60)))),
    (0x1000a000000080, .force 41 60 (.force 56 11 (.force 44 35 (.force 40 32 (.force 24 8 (.force 25 27 (.force 28 19 (.force 16 20 (.fork 21 17 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5024408008_8000408040005040 : Winning 26 0x5024408008 0x8000408040005040 :=
  nodePacked 62 0 false
    [(0x3feebf0f9bbf2333, .force 7 11 (.fork 37 48 52)),
    (0x11002000000880, .force 41 60 (.force 44 35 (.force 40 32 (.fork 42 2 43)))),
    (0x400, .force 2 42 (.force 7 11 (.fork 37 48 52)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1012800205001_125100102010,
     True.intro⟩

public theorem win_502c400008_8021400001001040 : Winning 26 0x502c400008 0x8021400001001040 :=
  nodePacked 58 0 false
    [(0x3b0abbafd2bf0bb3, .force 50 14 (.force 62 54 (.fork 42 2 10))),
    (0x40d404000000e404, .force 30 18 (.force 31 28 (.force 23 19 (.fork 21 16 20))))]
    [] (by decide +kernel)
    True.intro

public theorem win_502c400008_8021400001041000 : Winning 26 0x502c400008 0x8021400001041000 :=
  nodePacked 58 0 false
    [(0x3b9abfafd2bbafb7, .force 54 6 (.fork 50 14 62)),
    (0x4044000000004040, .force 42 10 (.force 37 39 (.force 32 47 (.force 44 40 (.fork 41 35 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_502c400008_8401400001001040 : Winning 26 0x502c400008 0x8401400001001040 :=
  nodePacked 53 0 false
    [(0x6bd69d0d92bb6fb7, .force 30 18 (.force 60 41 (.force 39 37 (.fork 15 45 51)))),
    (0x1008220240048000, .force 37 39 (.force 21 5 (.force 20 23 (.fork 4 52 55)))),
    (0xa000000000, .force 30 18 (.force 31 28 (.force 23 19 (.fork 21 16 20))))]
    [] (by decide +kernel)
    True.intro

public theorem win_502c400008_8401400001041000 : Winning 26 0x502c400008 0x8401400001041000 :=
  nodePacked 53 0 false
    [(0x7b0ebf0fd2bbef37, .force 37 39 (.force 54 6 (.fork 52 7 55))),
    (0xd00000000000c0, .force 37 39 (.force 21 5 (.force 31 16 (.fork 23 19 20)))),
    (0xa000000000, .force 54 6 (.force 55 52 (.force 21 4 (.force 23 20 (.fork 31 16 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5034400008_b000402000001040 : Winning 26 0x5034400008 0xb000402000001040 :=
  nodePacked 62 0 false
    [(0xfffbf8f0bbbefb7, .fork 30 18 31),
    (0xc0040000, .force 50 14 (.force 58 54 (.fork 42 2 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5034400008_d000402000001040 : Winning 26 0x5034400008 0xd000402000001040 :=
  nodePacked 61 0 false
    [(0xfffbf8f0bbbefb7, .fork 30 18 31),
    (0xc0040000, .force 14 50 (.force 19 25 (.force 35 51 (.force 41 44 (.force 21 1 (.force 20 23 (.fork 4 52 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5041600008_e881040 : Winning 26 0x5041600008 0xe881040 :=
  nodePacked 31 0 false
    [(0xff6fff0f3007ef27, .force 4 55 (.force 52 20 (.fork 37 7 39))),
    (0x90008000100090, .force 60 41 (.force 15 45 (.force 63 47 (.force 62 61 (.fork 42 0 2))))),
    (0x2000000000, .force 4 55 (.force 28 29 (.fork 20 16 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5041600008_8e801040 : Winning 26 0x5041600008 0x8e801040 :=
  nodePacked 19 0 false
    [(0xeff7eda72017efb7, .force 41 60 (.fork 35 44 51)),
    (0x1008120810000000, .force 4 55 (.force 52 20 (.fork 37 7 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5044600008_1000001847000 : Winning 26 0x5044600008 0x1000001847000 :=
  nodePacked 15 0 false
    [(0xeffeddafba1b0ff7, .fork 60 41 45),
    (0x1000220000000000, .force 7 11 (.fork 37 39 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_5044600008_100000184d000 : Winning 26 0x5044600008 0x100000184d000 :=
  nodePacked 13 0 false
    [(0xff06ff0fb21b0f07, .force 4 55 (.force 6 54 (.force 37 39 (.fork 7 5 52)))),
    (0xf800a0080000f0, .force 31 16 (.force 41 60 (.force 56 11 (.force 61 1 (.fork 29 28 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5046200040_1000081041208 : Winning 26 0x5046200040 0x1000081041208 :=
  nodePacked 33 0 false
    [(0xff0effad380beda7, .force 4 55 (.force 22 54 (.fork 20 23 52))),
    (0xf0000000d00010, .force 17 29 (.force 37 39 (.fork 49 1 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5046200200_1000081041048 : Winning 26 0x5046200200 0x1000081041048 :=
  nodePacked 33 0 false
    [(0xffd0ff0d38dbcd95, .force 37 39 (.force 13 49 (.fork 5 1 53))),
    (0x2e00a000002022, .force 4 55 (.force 41 57 (.force 11 56 (.force 8 10 (.force 35 44 (.force 34 32 (.fork 42 46 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5046202000_1000081005048 : Winning 26 0x5046202000 0x1000081005048 :=
  nodePacked 9 0 false
    [(0xfffcff0d38db89b3, .fork 37 39 49),
    (0x200a200000000, .force 18 22 (.force 1 5 (.fork 41 57 61)))]
    [2, 10, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202200_100008100504c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202200_1000081005448,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202200_1000081045048,
     True.intro⟩

public theorem win_5046202000_1000081005208 : Winning 26 0x5046202000 0x1000081005208 :=
  nodePacked 6 0 false
    [(0xffbeffad389b8db7, .fork 22 18 54),
    (0x40000000400000, .fork 37 39 49),
    (0x200000000, .force 18 22 (.fork 37 39 49))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202040_1000081045208,
     True.intro⟩

public theorem win_5046202000_1000081045008 : Winning 26 0x5046202000 0x1000081045008 :=
  nodePacked 33 0 false
    [(0xfffcff0d38db8db7, .fork 37 39 49),
    (0x200a000000000, .force 29 17 (.force 61 45 (.force 41 1 (.force 9 57 (.force 11 56 (.force 8 10 (.force 35 44 (.force 34 32 (.fork 42 46 59)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202000_1000081045048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202000_1000081045208,
     True.intro⟩

public theorem win_5048600001_1002007001010 : Winning 26 0x5048600001 0x1002007001010 :=
  nodePacked 15 1 false
    [(0xeffcde8fb00f4fee, .force 20 23 (.fork 60 40 45)),
    (0x1000210000900000, .force 51 39 (.force 34 17 (.fork 42 46 63)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5048608001_1002007003010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5048608001_3002007001010,
     True.intro⟩

public theorem win_5048600008_1002007001040 : Winning 26 0x5048600008 0x1002007001040 :=
  nodePacked 15 0 false
    [(0xeffcdd8fb09f4fb7, .fork 60 41 45),
    (0x1000220000000000, .force 4 55 (.fork 20 23 52))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5048608008_1002007003040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5048608008_3002007001040,
     True.intro⟩

public theorem win_5204801001_1020000740008 : Winning 26 0x5204801001 0x1020000740008 :=
  nodePacked 60 1 false
    [(0xcff6e0a0e800eff4, .force 44 28 (.force 32 40 (.force 34 35 (.fork 51 17 25)))),
    (0x81d0d130b0000, .force 4 8 (.force 39 37 (.force 7 55 (.force 5 6 (.force 15 10 (.fork 14 13 50))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1028040301001_100020700400c000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1028040301001_1004207004008000,
     True.intro⟩

public theorem win_5204801001_1001000000740008 : Winning 26 0x5204801001 0x1001000000740008 :=
  nodePacked 41 1 false
    [(0xeeeedd0dfb0beff6, .fork 37 39 45),
    (0x1020a000000000, .force 56 11 (.force 8 4 (.force 24 40 (.fork 25 27 51))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1400c228008_80880e0400000001,
     True.intro⟩

public theorem win_5206408000_222000005011 : Winning 26 0x5206408000 0x222000005011 :=
  nodePacked 8 1 false
    [(0xe6ff0880e0bf2eee, .force 24 27 (.force 40 56 (.force 32 44 (.force 34 35 (.fork 42 46 59))))),
    (0x1000d10d19000000, .force 42 59 (.force 10 58 (.force 11 9 (.force 3 7 (.fork 18 30 48))))),
    (0x900040000000000, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5206408000_222000005101 : Winning 26 0x5206408000 0x222000005101 :=
  nodePacked 4 1 false
    [(0xff6fdd8df90f2eee, .force 20 52 (.fork 21 23 55)),
    (0x90000000b00000, .force 6 54 (.force 18 30 (.force 3 48 (.fork 7 5 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5246200000_1000081041048 : Winning 26 0x5246200000 0x1000081041048 :=
  nodePacked 9 0 false
    [(0xffd0ff0d38dbcd95, .force 37 39 (.force 13 49 (.fork 5 1 53))),
    (0x2e00a000002022, .force 4 55 (.force 41 57 (.force 11 56 (.force 8 10 (.force 35 44 (.force 34 32 (.fork 42 46 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5246200000_1000081041208 : Winning 26 0x5246200000 0x1000081041208 :=
  nodePacked 6 0 false
    [(0xff0effad380beda7, .force 4 55 (.force 22 54 (.fork 20 23 52))),
    (0xf0000000d00010, .force 17 29 (.force 37 39 (.fork 49 1 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5404608000_1042100105000 : Winning 26 0x5404608000 0x1042100105000 :=
  nodePacked 47 0 false
    [(0x1, .force 16 31 (.force 4 55 (.force 6 54 (.force 7 5 (.force 3 11 (.force 30 18 (.fork 60 41 45))))))),
    (0x7ffe7b8a7b8e2ffe, .fork 31 16 63),
    (0x8000000080000000, .force 4 55 (.force 6 54 (.force 7 5 (.force 3 11 (.force 30 18 (.fork 60 41 45))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26010a21000_8000a02480011,
     True.intro⟩

public theorem win_5404608000_1402020105000 : Winning 26 0x5404608000 0x1402020105000 :=
  nodePacked 63 0 false
    [(0x7ffe3f891b8a2ff7, .force 30 18 (.fork 31 16 47)),
    (0x800280050008, .force 55 4 (.force 51 59 (.fork 0 17 42)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1000806001089_20104d8010,
     True.intro⟩

public theorem win_5404608000_1402040105000 : Winning 26 0x5404608000 0x1402040105000 :=
  nodePacked 62 0 false
    [(0x20000000000421, .force 54 6 (.force 2 42 (.fork 50 18 58))),
    (0x3bdebb8b9b8f2bda, .force 42 2 (.force 10 58 (.fork 0 5 63))),
    (0x400040000000004, .force 6 54 (.force 4 55 (.force 7 5 (.force 3 11 (.force 60 41 (.force 63 61 (.fork 31 16 47)))))))]
    [29, 63] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1000802001489_108024100000b00,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1000802001489_8024104000b00,
     True.intro⟩

public theorem win_5404608000_1842000105000 : Winning 26 0x5404608000 0x1842000105000 :=
  nodePacked 32 0 false
    [(0x1000080000000001, .force 35 33 (.fork 44 40 41)),
    (0xeffe6080fb8f2ffe, .force 44 40 (.fork 35 33 41)),
    (0x130a00000000, .force 4 55 (.force 6 54 (.force 5 7 (.force 0 10 (.force 16 31 (.force 18 30 (.fork 17 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5404608000_8001402000105000 : Winning 26 0x5404608000 0x8001402000105000 :=
  nodePacked 29 0 false
    [(0x7bdebf890b8a2ff7, .force 30 18 (.fork 31 16 28)),
    (0x290050008, .force 4 55 (.force 6 54 (.force 5 7 (.force 0 10 (.fork 17 25 51)))))]
    [30, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5424608000_8001402040105000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5424608000_8021402000105000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5424608000_8401402000105000,
     True.intro⟩

public theorem win_5408601000_8008000028031 : Winning 26 0x5408601000 0x8008000028031 :=
  nodePacked 10 1 false
    [(0xadb7bb2bf79d2b8a, .force 6 54 (.force 2 14 (.fork 42 46 62))),
    (0x5240440000004004, .force 20 23 (.force 24 48 (.force 26 25 (.fork 16 28 31))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5408601400_8008000028071,
     True.intro⟩

public theorem win_5408601000_8008000028411 : Winning 26 0x5408601000 0x8008000028411 :=
  nodePacked 5 1 false
    [(0x7bd6bb0bd29d6bce, .force 46 42 (.force 48 24 (.force 63 29 (.fork 53 37 58)))),
    (0x8421442025000000, .force 6 54 (.force 3 9 (.force 23 20 (.force 60 41 (.force 28 44 (.fork 19 25 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000241880_180020044400008 : Winning 26 0x6000241880 0x180020044400008 :=
  nodePacked 60 0 false
    [(0x1, .force 5 53 (.force 4 6 (.force 36 39 (.force 28 44 (.force 24 48 (.fork 20 16 52)))))),
    (0xee0ffc0fba8be606, .force 5 53 (.force 4 6 (.force 0 8 (.force 36 39 (.fork 20 40 52))))),
    (0x70019001100170, .force 25 51 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 63 46 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6001302008_81001000809080 : Winning 26 0x6001302008 0x81001000809080 :=
  nodePacked 39 0 false
    [(0xff70ff0f60464f77, .force 25 49 (.force 26 27 (.fork 16 28 31))),
    (0xe00009e090000, .force 5 53 (.force 1 9 (.force 0 2 (.force 60 40 (.fork 41 22 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600210100a_b020000e00000 : Winning 26 0x600210100a 0xb020000e00000 :=
  nodePacked 50 0 false
    [(0x4010049000000115, .force 9 6 (.force 14 26 (.fork 13 5 15))),
    (0xbfe0f90ffd0feee0, .force 0 2 (.force 4 8 (.fork 36 39 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600210100c_8008000e00180 : Winning 26 0x600210100c 0x8008000e00180 :=
  nodePacked 55 0 false
    [(0xff70ff1ff50f0033, .force 6 9 (.force 13 49 (.fork 14 10 15))),
    (0x240, .force 13 49 (.force 15 14 (.force 48 26 (.force 24 36 (.force 16 28 (.fork 0 1 32)))))),
    (0x7000000006c00, .force 9 6 (.force 0 1 (.force 41 57 (.force 60 40 (.fork 44 28 35)))))]
    [15, 27] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1002000c09402_2000400400404d,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1002000c09402_2400000400404d,
     True.intro⟩

public theorem win_6002248040_8044401021 : Winning 26 0x6002248040 0x8044401021 :=
  nodePacked 33 1 false
    [(0x2000000022002, .force 3 48 (.force 7 11 (.force 41 45 (.force 35 44 (.force 32 34 (.force 51 19 (.force 47 42 (.force 63 31 (.fork 55 4 59))))))))),
    (0xff7dff1d99194d0c, .force 4 55 (.force 49 13 (.fork 17 1 29))),
    (0x80000020800280, .force 49 13 (.force 1 17 (.fork 41 45 61)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6202248040_8044401031,
     True.intro⟩

public theorem win_60022a1000_8008000024800028 : Winning 26 0x60022a1000 0x8008000024800028 :=
  nodePacked 43 0 false
    [(0x9109018191, .force 49 13 (.force 1 33 (.force 28 22 (.force 44 60 (.fork 41 35 61))))),
    (0x7776f70e90106e46, .force 36 39 (.force 16 18 (.force 48 24 (.force 0 32 (.fork 4 8 55))))),
    (0x801000040440000, .force 55 4 (.force 39 36 (.force 35 47 (.force 41 44 (.force 1 61 (.fork 33 45 49))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_7104428000_d028400000041,
     True.intro⟩

public theorem win_60022a1000_8008080024000028 : Winning 26 0x60022a1000 0x8008080024000028 :=
  nodePacked 23 0 false
    [(0x7777f79fc905efd7, .fork 22 20 28),
    (0x800000010500000, .force 55 4 (.fork 39 7 36))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002aa1000_8088080024000028,
     True.intro⟩

public theorem win_60022a1000_8088000024000028 : Winning 26 0x60022a1000 0x8088000024000028 :=
  nodePacked 59 0 false
    [(0x6350f50d80006f57, .force 36 39 (.force 28 22 (.force 24 48 (.fork 16 18 20)))),
    (0x1425029059550080, .force 49 13 (.force 42 8 (.force 34 46 (.force 32 47 (.fork 33 1 35))))),
    (0x2000200008000, .force 22 28 (.force 42 8 (.force 2 62 (.force 34 46 (.fork 18 16 50)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_100200e204800_4000102b208,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_100200e204800_4000102b048,
     True.intro⟩

public theorem win_6002304001_100800140b000 : Winning 26 0x6002304001 0x100800140b000 :=
  nodePacked 36 1 false
    [(0xff66ff0ff48f0fee, .fork 4 52 55),
    (0x80000000000010, .force 40 60 (.force 42 63 (.fork 32 44 47))),
    (0x10000000000000, .force 55 4 (.force 63 42 (.force 51 59 (.fork 17 29 34))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7002304001_100800940b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7002304001_900800140b000,
     True.intro⟩

end TicTacToe.Qubic
