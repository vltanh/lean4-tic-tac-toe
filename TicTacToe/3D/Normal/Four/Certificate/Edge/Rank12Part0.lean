module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_54224d601_4442040b2122 : Winning 21 0x54224d601 0x4442040b2122 :=
  nodePacked 49 2 false
    [(0x4000000000044, .force 60 45 (.force 44 28 (.fork 40 20 36))),
    (0xfff9bbb8b9d00898, .fork 2 6 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_54228d601_444204072122 : Winning 21 0x54228d601 0x444204072122 :=
  nodePacked 49 2 false
    [(0x44, .force 60 45 (.fork 28 22 44)),
    (0xfffcbbb8b9d00890, .fork 6 2 3),
    (0x1000000000000, .force 3 6 (.force 41 57 (.fork 60 22 45)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_10e08c4120901_81008100130d8408,
     True.intro⟩

public theorem win_7d4c81002_100100082b05000d : Winning 21 0x7d4c81002 0x100100082b05000d :=
  nodePacked 37 4 false
    [(0xceeedcd00000cff0, .force 41 45 (.fork 21 20 61)),
    (0x2000020000202000, .force 17 49 (.force 42 47 (.force 38 46 (.force 39 36 (.fork 7 52 55))))),
    (0x210000000000, .force 20 21 (.force 17 49 (.force 52 7 (.force 36 4 (.force 38 39 (.fork 42 46 47)))))),
    (0x100000000000000, .force 52 7 (.force 41 45 (.fork 21 20 61)))]
    [17, 20, 52] (by decide +kernel)
    ⟨moveForcesPacked 21 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_27d4e81002_100100082b17000d),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_27d4c81002_100100082b15000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_27d4c81002_101100082b05000d,
     True.intro⟩

public theorem win_20064024bb_12024800208b44 : Winning 21 0x20064024bb 0x12024800208b44 :=
  nodePacked 44 12 false
    [(0x7bec6114399a5000, .force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33)))),
    (0x88080010000, .force 28 19 (.force 60 12 (.force 40 20 (.force 42 58 (.fork 32 36 47))))),
    (0x8401840340040000, .force 24 27 (.force 28 19 (.force 60 12 (.fork 20 16 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064024bb_12024800209a44 : Winning 21 0x20064024bb 0x12024800209a44 :=
  nodePacked 44 8 false
    [(0xebec4994b99a4100, .force 18 30 (.force 42 58 (.force 48 33 (.fork 32 16 47)))),
    (0x1001200240050000, .force 42 58 (.force 8 59 (.force 32 47 (.force 40 36 (.fork 24 27 56))))),
    (0x100000000, .force 24 27 (.force 28 19 (.force 20 16 (.force 40 60 (.force 42 58 (.fork 8 56 59)))))),
    (0x400840000000000, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 32 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064024bb_12124000208b44 : Winning 21 0x20064024bb 0x12124000208b44 :=
  nodePacked 35 12 false
    [(0xffe5ed97e9975000, .fork 19 28 51),
    (0x8000010080000, .force 18 30 (.force 42 58 (.force 48 33 (.fork 32 16 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064024bb_12124000209a44 : Winning 21 0x20064024bb 0x12124000209a44 :=
  nodePacked 35 8 false
    [(0xefe5ed97e9974100, .fork 19 28 51),
    (0x8000000080000, .force 18 30 (.force 42 58 (.force 48 33 (.fork 32 16 47)))),
    (0x1000000000000000, .force 28 19 (.force 42 58 (.force 32 47 (.force 33 34 (.fork 18 30 48)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064024bb_12124010209a44,
     True.intro⟩

public theorem win_20258a500b_400d2712024 : Winning 21 0x20258a500b 0x400d2712024 :=
  nodePacked 62 4 false
    [(0xb7f7fbd308048ed0, .fork 51 34 35),
    (0x808000c00000000, .force 8 4 (.fork 48 15 36))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c312_80004811000014ed,
     True.intro⟩

public theorem win_20258a500b_40000000d2712024 : Winning 21 0x20258a500b 0x40000000d2712024 :=
  nodePacked 42 4 false
    [(0xbff7fbd308048fd0, .fork 51 34 35),
    (0x8000c00000000, .fork 48 15 36)]
    [] (by decide +kernel)
    True.intro

public theorem win_203c141819_8082eb01a0 : Winning 21 0x203c141819 0x8082eb01a0 :=
  nodePacked 55 1 false
    [(0xf77efb5d41006646, .fork 48 15 33),
    (0x1040200008000, .force 59 43 (.fork 60 40 44))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100044262c382_440002005147d,
     True.intro⟩

public theorem win_203c141819_80000082eb01a0 : Winning 21 0x203c141819 0x80000082eb01a0 :=
  nodePacked 39 1 false
    [(0xf776fb5f41006646, .fork 15 48 51),
    (0x9040000008000, .force 59 43 (.fork 60 40 44))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50c3828189_1100000147d0850,
     True.intro⟩

public theorem win_203c141819_800000082eb01a0 : Winning 21 0x203c141819 0x800000082eb01a0 :=
  nodePacked 42 1 false
    [(0xe77fea5f4100e646, .fork 60 40 44),
    (0x1000110000000000, .fork 48 15 33)]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2402a15a00d_20004000d4e84042,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2402a15a00d_60000000d4e84042,
     True.intro⟩

public theorem win_21292c900c_10100d6512001 : Winning 21 0x21292c900c 0x10100d6512001 :=
  nodePacked 60 1 false
    [(0xeff6fe5600824ff2, .fork 51 35 39),
    (0x8008800000000, .force 46 63 (.force 42 47 (.fork 34 38 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_21292c900c_10010000d6512001 : Winning 21 0x21292c900c 0x10010000d6512001 :=
  nodePacked 40 1 false
    [(0xeee6fe5600824ff2, .fork 51 35 39),
    (0x18008800000000, .force 56 8 (.force 5 53 (.force 6 9 (.fork 7 4 11))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2551a49108_d00008e4b0081,
     True.intro⟩

public theorem win_2451a49108_900008e4b0081 : Winning 21 0x2451a49108 0x900008e4b0081 :=
  nodePacked 32 1 false
    [(0xeff0cfda20106e76, .fork 60 44 45),
    (0x1002300000000000, .force 50 2 (.force 5 53 (.force 9 6 (.fork 13 1 14))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2551a49108_d00008e4b0081,
     True.intro⟩

public theorem win_250468920a_b020002072841 : Winning 21 0x250468920a 0xb020002072841 :=
  nodePacked 50 2 false
    [(0xfff0399af99005b4, .force 42 47 (.fork 38 14 46)),
    (0x444000004000, .force 23 20 (.force 31 27 (.fork 63 43 47))),
    (0x800000000000, .force 38 14 (.force 39 36 (.force 55 4 (.fork 7 23 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_250468920a_d020002072841 : Winning 21 0x250468920a 0xd020002072841 :=
  nodePacked 49 2 false
    [(0x77f070da790044b4, .force 47 42 (.force 63 31 (.fork 23 20 43))),
    (0x88008d0080000100, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x900000, .force 42 47 (.force 46 38 (.force 53 5 (.force 61 57 (.force 62 2 (.fork 63 29 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802627221_222124020108442 : Winning 21 0x2802627221 0x222124020108442 :=
  nodePacked 61 2 false
    [(0x55cde987dd8d088c, .force 8 4 (.fork 42 59 63)),
    (0x8810041000000110, .force 19 28 (.fork 51 3 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802627221_2022124020108442 : Winning 21 0x2802627221 0x2022124020108442 :=
  nodePacked 57 2 false
    [(0x55cde987dd8d088c, .force 8 4 (.fork 42 59 63)),
    (0x8810041000000110, .force 19 28 (.fork 51 3 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_28027008e9_70124000828610 : Winning 21 0x28027008e9 0x70124000828610 :=
  nodePacked 55 1 false
    [(0xff07ed97ed057106, .fork 19 28 51),
    (0x8000010080000, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_28027008e9_b0124000828610 : Winning 21 0x28027008e9 0xb0124000828610 :=
  nodePacked 54 1 false
    [(0xff07ed97ed057106, .fork 19 28 51),
    (0x8000010080000, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2841c39003_82000be282008 : Winning 21 0x2841c39003 0x82000be282008 :=
  nodePacked 61 2 false
    [(0xdff6dfc600144ff4, .fork 48 32 36),
    (0x1001100000000, .force 5 10 (.force 7 52 (.fork 4 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28427e0009_80206b4810820 : Winning 21 0x28427e0009 0x80206b4810820 :=
  nodePacked 56 1 false
    [(0xc000040000002206, .force 52 7 (.fork 60 40 48)),
    (0x3ef7f9d10900d5d0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_28427e0009_1080206b4810020 : Winning 21 0x28427e0009 0x1080206b4810020 :=
  nodePacked 11 1 false
    [(0xfee7fdd109007756, .fork 7 15 52),
    (0x10000000008080, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_28827e0009_8020674810820 : Winning 21 0x28827e0009 0x8020674810820 :=
  nodePacked 56 1 false
    [(0xc000040000002206, .force 52 7 (.fork 60 40 48)),
    (0x3ef7f9d10900d5d0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_28827e0009_108020674810020 : Winning 21 0x28827e0009 0x108020674810020 :=
  nodePacked 11 1 false
    [(0xfee7fdd109007756, .fork 7 15 52),
    (0x10000000008080, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_50283cc009_10010000d7411040 : Winning 21 0x50283cc009 0x10010000d7411040 :=
  nodePacked 44 1 false
    [(0xefe6ef0f00822f06, .force 52 4 (.fork 39 37 51)),
    (0x800a0000000b0, .force 1 2 (.fork 41 35 61))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a51a29801_b00008e4d0208,
     True.intro⟩

public theorem win_50c2828189_100000147d0850 : Winning 21 0x50c2828189 0x100000147d0850 :=
  nodePacked 24 1 false
    [(0xfee6fdaf28006626, .fork 12 48 51),
    (0x9020000001000, .force 56 40 (.fork 63 43 47))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c3828189_1100000147d0850,
     True.intro⟩

public theorem win_50c2828189_100200047d0850 : Winning 21 0x50c2828189 0x100200047d0850 :=
  nodePacked 56 1 false
    [(0xdee7fdab09006624, .force 28 29 (.fork 51 12 34)),
    (0x8000430001000, .force 24 40 (.fork 63 43 47)),
    (0x2000000000000000, .force 1 2 (.fork 51 12 34))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2040451a0d00a_400208e4c2484,
     True.intro⟩

public theorem win_50c2828189_1100000047d0850 : Winning 21 0x50c2828189 0x1100000047d0850 :=
  nodePacked 41 1 false
    [(0xee6fdd0f28007626, .force 60 45 (.fork 39 37 55)),
    (0x8020a001000000, .force 28 29 (.fork 51 12 34))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1c32240c00b_6000be2800002204,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1c32240c00b_7000ae2800002204,
     True.intro⟩

public theorem win_60212c810d_400de400452 : Winning 21 0x60212c810d 0x400de400452 :=
  nodePacked 58 5 false
    [(0x21009200001020, .force 7 11 (.force 17 16 (.fork 51 34 35))),
    (0xfbdefb0d00936a80, .force 5 53 (.force 36 39 (.fork 48 12 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60282c810d_400d7400452 : Winning 21 0x60282c810d 0x400d7400452 :=
  nodePacked 58 5 false
    [(0x20, .force 7 11 (.fork 51 35 39)),
    (0xfbd7fb1700827a80, .force 5 53 (.fork 51 35 39)),
    (0x28008800100000, .force 16 17 (.fork 48 32 33))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_321410c400309_b040e2602010800,
     True.intro⟩

public theorem win_60282c810d_400d7410052 : Winning 21 0x60282c810d 0x400d7410052 :=
  nodePacked 20 5 false
    [(0x20000000000020, .force 7 11 (.fork 39 36 51)),
    (0xfbdffb9f00827a80, .fork 5 10 53),
    (0x400000000000000, .force 10 5 (.force 7 11 (.fork 39 36 51)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60283c810d_400d7410452,
     True.intro⟩

public theorem win_6063388009_1211104473000 : Winning 21 0x6063388009 0x1211104473000 :=
  nodePacked 44 1 false
    [(0xffdece8e98804bd6, .fork 5 10 53),
    (0x20000000000420, .fork 35 41 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_6093444601_104180429b008 : Winning 21 0x6093444601 0x104180429b008 :=
  nodePacked 51 1 false
    [(0xeea6fb8768820922, .force 7 52 (.fork 6 2 54)),
    (0x44, .force 57 41 (.force 60 54 (.force 40 20 (.fork 8 11 56)))),
    (0x1150000000100090, .force 11 8 (.force 2 6 (.fork 34 17 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6093444601_904100429b008 : Winning 21 0x6093444601 0x904100429b008 :=
  nodePacked 35 1 false
    [(0xffb0fb07609200b2, .force 11 8 (.fork 6 2 54)),
    (0x40000000000944, .force 7 52 (.fork 41 44 57))]
    [27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619c222608_902800349d001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619c222608_902900249d001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619c222608_d02800249d001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619c222608_b02800249d001,
     True.intro⟩

public theorem win_6163388008_1201004473011 : Winning 21 0x6163388008 0x1201004473011 :=
  nodePacked 8 1 false
    [(0xf7f65b8a98804ee6, .fork 42 47 59),
    (0x800840400000000, .force 51 35 (.force 31 28 (.fork 27 23 39)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6163388108_9201004473011,
     True.intro⟩

public theorem win_6163388008_9201004473001 : Winning 21 0x6163388008 0x9201004473001 :=
  nodePacked 34 1 false
    [(0xfff01b8a98804ee6, .fork 42 46 47),
    (0xc40000000100, .force 4 55 (.force 7 11 (.fork 5 6 53)))]
    [4, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6563388008_9201004473011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6563388008_b201004473001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6563388008_d201004473001,
     True.intro⟩

public theorem win_6194221228_2002840a498041 : Winning 21 0x6194221228 0x2002840a498041 :=
  nodePacked 51 1 false
    [(0x7000200006002, .force 29 30 (.force 55 4 (.fork 63 46 59))),
    (0xffd0fd1861940d94, .force 1 13 (.force 49 33 (.fork 50 14 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6194221228_28028402498041 : Winning 21 0x6194221228 0x28028402498041 :=
  nodePacked 27 1 false
    [(0x2356001a01946c92, .force 29 30 (.force 46 63 (.force 47 42 (.fork 44 45 60)))),
    (0x110000000004, .force 1 13 (.force 29 30 (.force 42 47 (.force 10 58 (.force 11 8 (.force 43 59 (.fork 63 23 46))))))),
    (0xcc80ec0060000100, .force 1 13 (.force 33 49 (.force 48 18 (.force 36 24 (.fork 44 40 60))))),
    (0x1001000000000000, .force 13 1 (.force 29 30 (.force 45 61 (.force 47 42 (.fork 46 44 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6194222608_102800349d001 : Winning 21 0x6194222608 0x102800349d001 :=
  nodePacked 36 1 false
    [(0x20000000000922, .force 4 55 (.fork 42 47 58)),
    (0xffd6fd0e609400d4, .force 8 11 (.fork 5 1 53))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7194222608_102800b49d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7194222608_902800349d001,
     True.intro⟩

public theorem win_6194222608_102800a49d001 : Winning 21 0x6194222608 0x102800a49d001 :=
  nodePacked 51 1 false
    [(0xf3f6710e609400f6, .force 8 11 (.fork 42 47 58)),
    (0xc008c0000000900, .force 4 55 (.fork 5 1 53))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006892444601_804100d29b008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006892444601_804900529b008,
     True.intro⟩

public theorem win_6194222608_102900249d001 : Winning 21 0x6194222608 0x102900249d001 :=
  nodePacked 24 1 false
    [(0xfbf6790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x400840000000900, .force 4 55 (.fork 5 1 53))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6195222608_102900a49d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6195222608_902900249d001,
     True.intro⟩

public theorem win_6194222608_902800249d001 : Winning 21 0x6194222608 0x902800249d001 :=
  nodePacked 27 1 false
    [(0x20000000000922, .force 4 55 (.fork 42 47 58)),
    (0xffd0fd0e609400d4, .force 8 11 (.fork 5 1 53))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_902800349d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_902900249d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_b02800249d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_d02800249d001,
     True.intro⟩

public theorem win_6195220608_102900249d001 : Winning 21 0x6195220608 0x102900249d001 :=
  nodePacked 13 1 false
    [(0xfbf6790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x400840000000900, .force 4 55 (.fork 5 1 53))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6195222608_102900a49d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6195222608_902900249d001,
     True.intro⟩

public theorem win_6195220608_102900a499001 : Winning 21 0x6195220608 0x102900a499001 :=
  nodePacked 51 1 false
    [(0xf3f6710e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x8008c0000000900, .force 4 55 (.force 14 50 (.force 5 53 (.fork 6 2 7)))),
    (0x400000000002000, .force 14 50 (.force 6 2 (.force 4 55 (.fork 5 7 53))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100689a440601_804900529b008,
     True.intro⟩

public theorem win_6195220608_9029002499001 : Winning 21 0x6195220608 0x9029002499001 :=
  nodePacked 27 1 false
    [(0xfbf0790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x40000000100, .force 4 55 (.force 5 53 (.force 1 13 (.force 14 50 (.force 49 33 (.fork 6 2 7)))))),
    (0x800, .force 30 29 (.fork 42 47 58)),
    (0x800000000000, .force 30 29 (.force 42 58 (.force 46 34 (.fork 14 50 62)))),
    (0x400000000000000, .force 30 29 (.force 42 47 (.force 46 34 (.fork 14 50 62))))]
    [13, 14, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 14 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619d224608_d02900249b001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619d220608_902900249d001,
     moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200689b440601_d04900429b008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619d220608_d029002499001,
     True.intro⟩

public theorem win_619c220608_902800249d001 : Winning 21 0x619c220608 0x902800249d001 :=
  nodePacked 13 1 false
    [(0x20000000000922, .force 4 55 (.fork 42 47 58)),
    (0xffd0fd0e609400d4, .force 8 11 (.fork 5 1 53))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_902800349d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_902900249d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_b02800249d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c222608_d02800249d001,
     True.intro⟩

public theorem win_619c220608_9028003499001 : Winning 21 0x619c220608 0x9028003499001 :=
  nodePacked 36 1 false
    [(0xfbf0790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x40000000100, .force 4 55 (.force 5 53 (.force 1 13 (.force 14 50 (.force 49 33 (.fork 6 2 7)))))),
    (0x800, .force 30 29 (.fork 42 47 58)),
    (0x800000000000, .force 30 29 (.force 42 58 (.force 46 34 (.fork 14 50 62)))),
    (0x400000000000000, .force 30 29 (.force 42 47 (.force 46 34 (.fork 14 50 62))))]
    [13, 14, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 14 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_719c224608_d02800349b001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_719c220608_902800349d001,
     moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200e893440601_d04100c29b008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_719c220608_d028003499001,
     True.intro⟩

public theorem win_619c220608_9029002499001 : Winning 21 0x619c220608 0x9029002499001 :=
  nodePacked 24 1 false
    [(0xfbf0790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x40000000100, .force 4 55 (.force 5 53 (.force 1 13 (.force 14 50 (.force 49 33 (.fork 6 2 7)))))),
    (0x800, .force 30 29 (.fork 42 47 58)),
    (0x800000000000, .force 30 29 (.force 42 58 (.force 46 34 (.fork 14 50 62)))),
    (0x400000000000000, .force 30 29 (.force 42 47 (.force 46 34 (.fork 14 50 62))))]
    [13, 14, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 14 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619d224608_d02900249b001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619d220608_902900249d001,
     moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200689b440601_d04900429b008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619d220608_d029002499001,
     True.intro⟩

public theorem win_619c220608_d028002498021 : Winning 21 0x619c220608 0xd028002498021 :=
  nodePacked 49 1 false
    [(0xfbf0791e619479d6, .fork 42 47 58),
    (0x400840000000000, .force 12 6 (.force 29 30 (.force 63 46 (.force 43 23 (.fork 11 8 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_619c220608_d028002499001 : Winning 21 0x619c220608 0xd028002499001 :=
  nodePacked 49 1 false
    [(0x7370790e60140966, .force 4 55 (.fork 42 47 58)),
    (0x8c80840000800090, .force 8 11 (.force 1 33 (.fork 5 13 53)))]
    [13, 14, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c220608_d02800249b001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c220608_d02800249d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c220608_d028003499001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c220608_d029002499001,
     True.intro⟩

public theorem win_700264b404_40a0480040840c9 : Winning 21 0x700264b404 0x40a0480040840c9 :=
  nodePacked 35 1 false
    [(0xa2a0000000000202, .force 23 20 (.force 41 44 (.force 33 45 (.fork 34 32 50)))),
    (0x100000000010, .force 5 53 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20, .force 4 55 (.force 23 20 (.force 41 44 (.force 33 45 (.fork 34 32 50))))),
    (0x5950e903f9910900, .force 55 4 (.force 5 53 (.force 1 9 (.fork 41 44 61)))),
    (0x20000, .force 34 50 (.force 48 24 (.force 44 41 (.fork 32 33 40)))),
    (0x400000000, .force 17 29 (.force 41 44 (.force 1 61 (.fork 5 9 53)))),
    (0x20000000000, .force 29 17 (.force 34 50 (.force 48 24 (.force 5 53 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0x1000000000000, .force 50 34 (.force 17 29 (.force 41 44 (.force 1 61 (.fork 5 9 53))))),
    (0x4000000000000, .force 48 24 (.force 5 53 (.force 1 9 (.fork 41 44 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7088529003_8008017292018 : Winning 21 0x7088529003 0x8008017292018 :=
  nodePacked 35 2 false
    [(0xfff5cd0560844fe4, .force 41 44 (.fork 33 45 49)),
    (0x2320200000000, .force 6 54 (.force 10 5 (.force 2 14 (.force 42 62 (.fork 47 32 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7098429003_8007b12098 : Winning 21 0x7098429003 0x8007b12098 :=
  nodePacked 55 2 false
    [(0x7377730b600c4b44, .force 5 10 (.force 51 34 (.fork 63 47 59))),
    (0xc08840400000420, .force 6 54 (.force 30 29 (.fork 60 44 45)))]
    [43, 63] (by decide +kernel)
    ⟨moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2026600c8d201_200d20800024206e),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2006600c8d201_d02800024206e,
     True.intro⟩

public theorem win_7098429003_8000008007b12018 : Winning 21 0x7098429003 0x8000008007b12018 :=
  nodePacked 43 2 false
    [(0x6fefc70f000c4f64, .force 7 52 (.force 60 44 (.fork 30 29 45))),
    (0x1010300060000000, .force 34 51 (.force 33 49 (.force 42 46 (.fork 32 35 47))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1e09124900c_100000100ed84091,
     True.intro⟩

public theorem win_7194220608_102800349d001 : Winning 21 0x7194220608 0x102800349d001 :=
  nodePacked 13 1 false
    [(0x20000000000922, .force 4 55 (.fork 42 47 58)),
    (0xffd6fd0e609400d4, .force 8 11 (.fork 5 1 53))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7194222608_102800b49d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7194222608_902800349d001,
     True.intro⟩

public theorem win_7194220608_102800b499001 : Winning 21 0x7194220608 0x102800b499001 :=
  nodePacked 51 1 false
    [(0xf3f6710e609400f6, .force 8 11 (.fork 42 47 58)),
    (0xc00880000000900, .force 4 55 (.force 14 50 (.force 6 2 (.fork 5 7 53)))),
    (0x40000002000, .force 14 50 (.force 5 53 (.force 4 55 (.fork 6 2 7))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100e892440601_804100d29b008,
     True.intro⟩

public theorem win_7194220608_9028003499001 : Winning 21 0x7194220608 0x9028003499001 :=
  nodePacked 27 1 false
    [(0xfbf0790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x40000000100, .force 4 55 (.force 5 53 (.force 1 13 (.force 14 50 (.force 49 33 (.fork 6 2 7)))))),
    (0x800, .force 30 29 (.fork 42 47 58)),
    (0x800000000000, .force 30 29 (.force 42 58 (.force 46 34 (.fork 14 50 62)))),
    (0x400000000000000, .force 30 29 (.force 42 47 (.force 46 34 (.fork 14 50 62))))]
    [13, 14, 49, 50] (by decide +kernel)
    ⟨moveForcesPacked 14 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_719c224608_d02800349b001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_719c220608_902800349d001,
     moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200e893440601_d04100c29b008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_719c220608_d028003499001,
     True.intro⟩

public theorem win_780264b004_a0480040844c9 : Winning 21 0x780264b004 0xa0480040844c9 :=
  nodePacked 58 1 false
    [(0x7b54fb03f8110b02, .force 48 24 (.fork 53 5 63)),
    (0x8000000001000010, .force 5 53 (.force 41 44 (.fork 1 9 61))),
    (0x20000000000020, .force 4 55 (.force 23 20 (.force 41 44 (.force 33 45 (.fork 34 32 50))))),
    (0x20000, .force 34 50 (.force 48 24 (.fork 53 5 63))),
    (0x800000, .force 55 4 (.force 5 53 (.force 1 9 (.fork 41 44 61)))),
    (0x400000000, .force 17 29 (.force 48 24 (.fork 53 5 63))),
    (0x1000000000000, .force 50 34 (.force 17 29 (.force 41 44 (.force 1 61 (.fork 9 5 57))))),
    (0x80000000000000, .force 23 20 (.force 48 24 (.fork 53 5 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_780264b004_40a0480040840c9 : Winning 21 0x780264b004 0x40a0480040840c9 :=
  nodePacked 10 1 false
    [(0xa2a0000000000202, .force 23 20 (.force 41 44 (.force 33 45 (.fork 34 32 50)))),
    (0x100000000010, .force 5 53 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20, .force 4 55 (.force 23 20 (.force 41 44 (.force 33 45 (.fork 34 32 50))))),
    (0x5950e903f9910900, .force 55 4 (.force 5 53 (.force 1 9 (.fork 41 44 61)))),
    (0x20000, .force 34 50 (.force 48 24 (.force 44 41 (.fork 32 33 40)))),
    (0x400000000, .force 17 29 (.force 41 44 (.force 1 61 (.fork 5 9 53)))),
    (0x20000000000, .force 29 17 (.force 34 50 (.force 48 24 (.force 5 53 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0x1000000000000, .force 50 34 (.force 17 29 (.force 41 44 (.force 1 61 (.fork 5 9 53))))),
    (0x4000000000000, .force 48 24 (.force 5 53 (.force 1 9 (.fork 41 44 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c16e48002_10080220411a000d : Winning 21 0x10c16e48002 0x10080220411a000d :=
  nodePacked 38 4 false
    [(0x80088000000090, .force 14 50 (.force 12 13 (.force 31 16 (.force 46 42 (.fork 63 29 47))))),
    (0x536541028007f60, .force 31 16 (.force 47 63 (.force 39 43 (.fork 55 4 7)))),
    (0x8000800080010000, .force 42 46 (.force 55 4 (.force 14 50 (.force 10 58 (.force 8 59 (.force 9 11 (.fork 13 5 12))))))),
    (0x6801000100000000, .force 55 4 (.force 39 7 (.force 47 43 (.fork 31 16 63)))),
    (0x200000000000, .force 33 32 (.force 55 4 (.force 39 7 (.force 47 43 (.fork 31 16 63))))),
    (0x200000000000000, .force 54 6 (.force 31 16 (.force 47 63 (.force 39 43 (.fork 55 4 7)))))]
    [33, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14c16e48002_10080222411a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14c16e48002_10480220411a000d,
     True.intro⟩

public theorem win_10c16e48002_10480200411a000d : Winning 21 0x10c16e48002 0x10480200411a000d :=
  nodePacked 57 4 false
    [(0xcc84fcc328004fd0, .force 16 31 (.force 37 48 (.force 49 13 (.fork 53 5 61)))),
    (0x132001000003020, .force 31 16 (.force 47 63 (.force 32 33 (.fork 37 42 48)))),
    (0x2000000080010000, .force 32 33 (.force 37 48 (.force 5 53 (.fork 13 9 49)))),
    (0x2000000000, .force 31 16 (.force 47 63 (.force 39 43 (.force 55 7 (.force 38 4 (.force 42 46 (.force 58 10 (.fork 59 8 56)))))))),
    (0x1000000000000, .force 31 16 (.force 32 33 (.force 36 44 (.force 47 63 (.force 39 43 (.fork 37 38 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c16e48002_12080200411a000d : Winning 21 0x10c16e48002 0x12080200411a000d :=
  nodePacked 54 4 false
    [(0x4880fcc2a8004dd0, .force 37 48 (.force 5 53 (.fork 13 9 49))),
    (0xa507000100012020, .force 38 6 (.force 55 4 (.force 7 39 (.fork 52 37 53)))),
    (0x30003000001200, .force 31 16 (.force 47 63 (.force 39 43 (.force 55 7 (.fork 38 4 6)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
