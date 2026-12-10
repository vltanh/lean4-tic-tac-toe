module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1026000208050_80000144401021 : Winning 25 0x1026000208050 0x80000144401021 :=
  nodePacked 18 1 false
    [(0xff7edd9cbb9b6f86, .fork 33 3 45),
    (0x8, .force 1 61 (.force 39 36 (.force 51 27 (.force 49 50 (.fork 33 17 45))))),
    (0x200000000, .force 39 36 (.force 51 27 (.force 49 50 (.force 61 1 (.force 57 53 (.fork 25 9 13)))))),
    (0x200000000000, .force 1 61 (.force 39 36 (.force 51 27 (.force 49 50 (.fork 33 3 17)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026000348000_401044407000 : Winning 25 0x1026000348000 0x401044407000 :=
  nodePacked 62 0 false
    [(0x3ffe9d8d9b8b0ff7, .fork 33 3 45),
    (0x200200000008, .force 61 1 (.force 63 60 (.fork 53 5 58)))]
    [29, 63] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_1026018208200_10107110021,
     transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_1026018208200_1000000107110021,
     True.intro⟩

public theorem win_1026000348000_4000001044407000 : Winning 25 0x1026000348000 0x4000001044407000 :=
  nodePacked 46 0 false
    [(0xbffe998dbb8b0ff3, .fork 33 3 45),
    (0x20020000000c, .force 42 34 (.force 0 63 (.fork 40 43 60)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_1026008308200_117410021,
     True.intro⟩

public theorem win_1026008221000_8000020700000b : Winning 25 0x1026008221000 0x8000020700000b :=
  nodePacked 2 4 false
    [(0x7b566404705d6fd0, .force 35 44 (.force 39 36 (.force 47 43 (.force 15 51 (.force 63 31 (.fork 53 5 58)))))),
    (0x8420000080008020, .force 36 39 (.force 44 35 (.force 60 28 (.force 52 56 (.force 20 4 (.fork 22 7 23)))))),
    (0x990900800000, .force 39 36 (.force 51 15 (.force 50 49 (.force 34 18 (.force 46 42 (.force 63 29 (.fork 53 5 58))))))),
    (0x8009000000000, .force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.force 62 22 (.force 60 61 (.fork 44 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026018400100_10001007001011 : Winning 25 0x1026018400100 0x10001007001011 :=
  nodePacked 20 1 false
    [(0xefeedd8de0abeee6, .force 3 60 (.fork 33 18 45)),
    (0x1000000000000008, .force 21 23 (.force 1 61 (.force 5 53 (.force 9 13 (.force 11 10 (.force 35 44 (.force 43 59 (.force 47 39 (.fork 42 32 40))))))))),
    (0x200200040000, .force 35 44 (.force 3 60 (.force 19 51 (.fork 23 21 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10260802000a0_8420800000808018 : Winning 25 0x10260802000a0 0x8420800000808018 :=
  nodePacked 43 0 false
    [(0x6ace759f7b1e7747, .force 26 16 (.force 52 22 (.fork 56 11 60))),
    (0x1110000004410800, .force 36 39 (.force 44 35 (.fork 40 32 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10260802000a0_8420880000008018 : Winning 25 0x10260802000a0 0x8420880000008018 :=
  nodePacked 23 0 false
    [(0x7b5e750f7f5f7f47, .fork 39 36 55),
    (0x80009000000000, .force 35 44 (.fork 22 20 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080402020_8420800020009040 : Winning 25 0x1026080402020 0x8420800020009040 :=
  nodePacked 46 0 false
    [(0x79dc3d9f5dbf4d9d, .force 9 1 (.fork 25 49 57)),
    (0x202000002000202, .force 3 60 (.fork 33 18 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080402020_8420c00000009040 : Winning 25 0x1026080402020 0x8420c00000009040 :=
  nodePacked 29 0 false
    [(0x5bde1d9d5fbf4d97, .fork 45 33 61),
    (0x2000000200000008, .force 9 1 (.fork 25 49 57)),
    (0x200, .force 3 60 (.fork 45 33 61)),
    (0x200000000000, .force 44 35 (.force 9 1 (.fork 25 49 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080600020_8420808800008040 : Winning 25 0x1026080600020 0x8420808800008040 :=
  nodePacked 43 0 false
    [(0xbd65515379b7f97, .force 3 60 (.fork 33 18 45)),
    (0x7000200240040008, .force 23 20 (.force 26 16 (.force 11 56 (.fork 27 19 59))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_102e000604200_100180b422,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_102e000604200_100180b023,
     True.intro⟩

public theorem win_1026080a02000_8002801020409000 : Winning 25 0x1026080a02000 0x8002801020409000 :=
  nodePacked 46 0 false
    [(0x5ddc3d8f5f1f4ddd, .force 5 53 (.fork 1 9 61)),
    (0x2220000000000222, .force 34 42 (.force 33 45 (.fork 35 32 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080a02000_8002c01000409000 : Winning 25 0x1026080a02000 0x8002c01000409000 :=
  nodePacked 29 0 false
    [(0x5ffc1d8d5f1f4fff, .fork 45 33 61),
    (0x2000200200000000, .force 44 35 (.force 16 26 (.force 17 25 (.fork 19 18 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026082400020_84208000000080c8 : Winning 25 0x1026082400020 0x84208000000080c8 :=
  nodePacked 11 0 false
    [(0x7356750774376717, .force 12 51 (.fork 36 24 39)),
    (0x888009809081000, .force 9 57 (.force 56 26 (.fork 13 1 49)))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026082400820_84208000008080c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026082400820_84208800000080c8,
     True.intro⟩

public theorem win_1026082400020_8420800000808048 : Winning 25 0x1026082400020 0x8420800000808048 :=
  nodePacked 43 0 false
    [(0x50dc759f7d3f5515, .force 9 57 (.fork 13 1 49)),
    (0x2302000000002202, .force 12 51 (.fork 36 24 39)),
    (0x800000000000800, .force 7 52 (.force 13 49 (.fork 9 1 57)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1044046200280_40020004d848,
     True.intro⟩

public theorem win_1026082400020_8420880000008048 : Winning 25 0x1026082400020 0x8420880000008048 :=
  nodePacked 23 0 false
    [(0x7b4e750f7d3f6517, .force 39 36 (.fork 7 52 55)),
    (0x200, .force 12 51 (.fork 19 27 28)),
    (0x800, .force 7 52 (.fork 39 36 55)),
    (0x1000, .force 9 57 (.fork 13 1 49)),
    (0x90009000000000, .force 35 44 (.fork 19 27 28))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026082c00020_84208800000080c8,
     True.intro⟩

public theorem win_1026808202000_10020700000b : Winning 25 0x1026808202000 0x10020700000b :=
  nodePacked 2 4 false
    [(0xd00000005012d0, .force 39 36 (.force 15 51 (.force 47 43 (.force 63 31 (.fork 53 5 58))))),
    (0x20000000000020, .force 39 36 (.force 43 47 (.force 55 4 (.force 59 11 (.fork 51 15 63))))),
    (0xff0ced05f08dcd00, .force 4 55 (.force 5 53 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x9000000000, .force 53 5 (.force 63 58 (.force 55 4 (.force 51 59 (.force 49 50 (.force 57 61 (.fork 54 52 60)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808202004_10020702000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808202004_210020700000b,
     True.intro⟩

public theorem win_1028000809005_80088d0800000008 : Winning 25 0x1028000809005 0x80088d0800000008 :=
  nodePacked 19 1 false
    [(0x73767007fa776bf2, .force 37 26 (.fork 36 24 38)),
    (0x800000000000400, .force 55 7 (.force 36 24 (.fork 37 26 38))),
    (0x400007005000000, .force 32 16 (.force 10 5 (.fork 14 6 13)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028000889005_80888d0800000008,
     True.intro⟩

public theorem win_1028040280009_800000d458000 : Winning 25 0x1028040280009 0x800000d458000 :=
  nodePacked 25 1 false
    [(0x2000000000000006, .force 9 57 (.force 12 6 (.force 29 17 (.fork 63 42 46)))),
    (0xdff6fd7fa0827ff0, .fork 1 2 61)]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028042280009_800000d558000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028042280009_800001d458000,
     True.intro⟩

public theorem win_1028040280009_800000e458000 : Winning 25 0x1028040280009 0x800000e458000 :=
  nodePacked 24 1 false
    [(0x2000004000000006, .force 12 36 (.force 8 4 (.force 40 56 (.fork 42 43 63)))),
    (0xdff6fd3fb0926ff0, .fork 1 2 61)]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028041280009_800000e459000,
     True.intro⟩

public theorem win_1028040301001_100020700400c000 : Winning 25 0x1028040301001 0x100020700400c000 :=
  nodePacked 50 1 false
    [(0x200a0006000e200e, .force 16 32 (.force 28 24 (.force 29 31 (.fork 63 42 46)))),
    (0xcff0dd09b9c00ff0, .force 51 49 (.force 34 17 (.force 2 18 (.fork 1 3 61)))),
    (0x2010000, .force 22 23 (.force 1 61 (.force 2 3 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028040301001_1004207004008000 : Winning 25 0x1028040301001 0x1004207004008000 :=
  nodePacked 14 1 false
    [(0x6ffa080e00ce2ffe, .force 16 32 (.force 28 24 (.force 29 31 (.fork 63 42 46)))),
    (0x8000d501bb010000, .force 4 8 (.force 23 22 (.force 7 55 (.force 6 5 (.force 3 9 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028080005009_8000807100008200 : Winning 25 0x1028080005009 0x8000807100008200 :=
  nodePacked 42 1 false
    [(0x6ffe700e7faf2df6, .force 40 43 (.fork 60 20 22)),
    (0x1000080000500000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 26 21 (.fork 10 6 58)))))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_1064014800041_1004110100701000,
     True.intro⟩

public theorem win_102a000214010_10101110b000 : Winning 25 0x102a000214010 0x10101110b000 :=
  nodePacked 60 0 false
    [(0xeeeeec4e6ace07ef, .force 56 52 (.fork 26 11 31)),
    (0x110010084000800, .force 32 0 (.force 3 22 (.fork 33 18 45)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_1082020201205_2000270200022002,
     True.intro⟩

public theorem win_102a000214010_100000101110b000 : Winning 25 0x102a000214010 0x100000101110b000 :=
  nodePacked 44 0 false
    [(0xef7ecc05eece0fee, .force 45 33 (.fork 38 35 55)),
    (0x80014a00000000, .force 0 32 (.force 63 42 (.fork 53 5 58)))]
    [0, 45] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104011c402100_100011100100d001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104011c402100_100011104100d000,
     True.intro⟩

public theorem win_102a000604010_100180b021 : Winning 25 0x102a000604010 0x100180b021 :=
  nodePacked 10 1 false
    [(0xc0004000000244, .force 1 61 (.force 52 7 (.fork 60 3 56))),
    (0xff3efd0ffe1f0988, .force 38 55 (.fork 6 2 54))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a000604410_100180b023,
     True.intro⟩

public theorem win_102a000604200_100100b0c8 : Winning 25 0x102a000604200 0x100100b0c8 :=
  nodePacked 11 0 false
    [(0x11, .force 5 53 (.force 1 61 (.force 26 56 (.force 16 31 (.force 18 30 (.force 17 19 (.fork 25 29 57))))))),
    (0x220a00400a000006, .force 26 56 (.force 16 31 (.force 0 32 (.force 63 42 (.fork 53 5 58))))),
    (0xddd4fd0ff09f0500, .force 57 25 (.force 61 1 (.fork 53 5 49))),
    (0x20000004000000, .force 8 10 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 47 32 35)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a000604a00_100100b0e8,
     True.intro⟩

public theorem win_102a300204000_8024204004800008 : Winning 25 0x102a300204000 0x8024204004800008 :=
  nodePacked 43 0 false
    [(0x7fda501cfb5fbff7, .fork 42 40 47),
    (0x850000000000, .force 34 35 (.force 1 61 (.force 0 16 (.fork 17 49 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a300204000_8024284004000008 : Winning 25 0x102a300204000 0x8024284004000008 :=
  nodePacked 23 0 false
    [(0x7f4ad51cfb0fbf77, .force 22 20 (.fork 7 52 55)),
    (0x90000000500080, .force 0 16 (.force 1 61 (.force 34 35 (.fork 17 49 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e080001020_8464801000008000 : Winning 25 0x102e080001020 0x8464801000008000 :=
  nodePacked 62 0 false
    [(0x1007d0f7dff4ddd, .force 25 51 (.force 13 49 (.fork 9 1 57))),
    (0x2a0a000002002202, .force 44 35 (.force 60 28 (.force 33 45 (.fork 3 18 22)))),
    (0x1000000000000000, .force 35 44 (.force 51 25 (.force 3 19 (.fork 33 18 45))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_104002840001b_800080002220d04,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_104002840001b_800080002220b04,
     True.intro⟩

public theorem win_102e080001020_c424801000008000 : Winning 25 0x102e080001020 0xc424801000008000 :=
  nodePacked 54 0 false
    [(0x9926d076dff6fdf, .force 44 35 (.force 60 28 (.fork 51 25 57))),
    (0x208100812000000, .force 22 6 (.force 52 7 (.fork 60 3 56)))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_1040002805013_4000400044700104,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_1040002805013_4000400040740104,
     True.intro⟩

public theorem win_1040000849003_4000000004712004 : Winning 25 0x1040000849003 0x4000000004712004 :=
  nodePacked 31 3 false
    [(0x8010881200000018, .force 27 19 (.force 51 39 (.force 34 17 (.fork 38 25 46)))),
    (0x3fee73ed7a0a4fe0, .force 24 36 (.force 3 33 (.fork 63 43 47)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104000c602120_100180d405,
     True.intro⟩

public theorem win_1042802206000_e124004000800 : Winning 25 0x1042802206000 0xe124004000800 :=
  nodePacked 56 0 false
    [(0x8420000000000021, .force 12 15 (.force 24 36 (.fork 8 40 59))),
    (0x7ad0e997f9df97de, .force 53 5 (.fork 63 0 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042802206000_10e124004000000 : Winning 25 0x1042802206000 0x10e124004000000 :=
  nodePacked 11 0 false
    [(0x8420000000000021, .force 47 32 (.force 59 8 (.fork 43 27 39))),
    (0x7ad0e997f9df97de, .force 53 5 (.fork 63 0 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044000602802_2002007008088 : Winning 25 0x1044000602802 0x2002007008088 :=
  nodePacked 27 0 false
    [(0xd7fcf09ff09f5775, .force 43 59 (.fork 41 40 61)),
    (0x28000b0000000000, .force 2 62 (.force 6 54 (.force 9 5 (.fork 10 8 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044000602802_200200e008088 : Winning 25 0x1044000602802 0x200200e008088 :=
  nodePacked 24 0 false
    [(0xf000020000000425, .force 4 55 (.force 36 12 (.fork 20 23 52))),
    (0xff4f91ff09f5350, .force 62 2 (.force 63 0 (.fork 61 41 60)))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044001602802_200a00e008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044001602802_a00200e008088,
     True.intro⟩

public theorem win_1044020028108_8880400000201011 : Winning 25 0x1044020028108 0x8880400000201011 :=
  nodePacked 51 1 false
    [(0x7770bb9fdbdd2ee6, .force 50 49 (.fork 26 14 37)),
    (0x6002004004000, .force 18 33 (.fork 19 16 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_1056080400002_2000020104210801 : Winning 25 0x1056080400002 0x2000020104210801 :=
  nodePacked 56 2 false
    [(0xceeef89e7b9ef77c, .fork 52 7 60),
    (0x1010000000000080, .force 36 39 (.fork 24 8 12))]
    [] (by decide +kernel)
    True.intro

public theorem win_1056080400002_2100020104210001 : Winning 25 0x1056080400002 0x2100020104210001 :=
  nodePacked 11 2 false
    [(0xc4a4000400044404, .force 36 39 (.force 6 54 (.force 12 24 (.force 3 9 (.fork 7 15 52))))),
    (0x1a0af89a7b9ab338, .force 62 2 (.force 54 6 (.force 58 50 (.force 53 63 (.fork 52 7 55))))),
    (0x500000000000c0, .force 36 39 (.force 12 24 (.force 25 51 (.force 8 59 (.force 9 10 (.fork 13 5 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1082020201005_2000270000002022 : Winning 25 0x1082020201005 0x2000270000002022 :=
  nodePacked 9 3 false
    [(0x80004000008000d8, .force 26 15 (.fork 16 31 32)),
    (0x5ffe90dfdf5fcd00, .force 3 6 (.fork 63 23 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060014200880_111002002482000 : Winning 25 0x2060014200880 0x111002002482000 :=
  nodePacked 60 0 false
    [(0x8000090000100001, .force 15 3 (.force 30 45 (.fork 31 16 29))),
    (0x6eecf0dfe987d77e, .force 40 43 (.fork 0 20 63))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
