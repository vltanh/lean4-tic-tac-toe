module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1004004301820_100001848b : Winning 25 0x1004004301820 0x100001848b :=
  nodePacked 2 4 false
    [(0xfff0ffaff9ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 53 37 (.force 55 4 (.force 52 54 (.fork 56 41 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301820_100001848d : Winning 25 0x1004004301820 0x100001848d :=
  nodePacked 1 4 false
    [(0xdefefdaffbce2310, .fork 41 56 61),
    (0x2100020000000040, .force 14 50 (.force 13 9 (.force 25 51 (.fork 37 49 53))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301822_100001c48d,
     True.intro⟩

public theorem win_1004004301c00_10180ab : Winning 25 0x1004004301c00 0x10180ab :=
  nodePacked 2 4 false
    [(0xffbeffbffa0e0110, .force 6 14 (.fork 22 23 54)),
    (0x4040, .force 4 55 (.force 42 58 (.fork 22 23 62))),
    (0x40000000c02000, .force 9 8 (.fork 14 6 50))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c04_10182ab,
     True.intro⟩

public theorem win_1004004301c00_10180ad : Winning 25 0x1004004301c00 0x10180ad :=
  nodePacked 1 4 false
    [(0x2100020000000040, .force 4 55 (.force 50 14 (.fork 51 25 49))),
    (0xdefefdbfface6300, .fork 41 56 61)]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c02_10180bd,
     True.intro⟩

public theorem win_1004004301c00_10180b9 : Winning 25 0x1004004301c00 0x10180b9 :=
  nodePacked 6 1 false
    [(0x40000000c00002, .force 2 14 (.force 9 8 (.force 25 51 (.fork 41 56 57)))),
    (0xffbeffbffa0e6300, .fork 22 23 54)]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c40_10180bd,
     True.intro⟩

public theorem win_1004004301c00_10000180ab : Winning 25 0x1004004301c00 0x10000180ab :=
  nodePacked 2 4 false
    [(0x4000000000110, .force 6 14 (.fork 22 23 54)),
    (0x4040, .force 4 55 (.force 42 58 (.fork 22 23 62))),
    (0xfffaffaffbce2000, .force 9 8 (.fork 14 6 50))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c04_10000182ab,
     True.intro⟩

public theorem win_1004004301c00_10000180ad : Winning 25 0x1004004301c00 0x10000180ad :=
  nodePacked 1 4 false
    [(0x2100020000000040, .force 4 55 (.force 50 14 (.fork 51 25 49))),
    (0xdefefdaffbce6300, .fork 41 56 61)]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c02_10000180bd,
     True.intro⟩

public theorem win_1004004301c00_10000180b9 : Winning 25 0x1004004301c00 0x10000180b9 :=
  nodePacked 6 1 false
    [(0x40000000c00002, .force 2 14 (.force 9 8 (.force 41 56 (.fork 25 51 57)))),
    (0xffbeffaffb0e6300, .fork 22 23 54)]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c40_10000180bd,
     True.intro⟩

public theorem win_1004005209002_308808000d : Winning 25 0x1004005209002 0x308808000d :=
  nodePacked 23 4 false
    [(0xfff2ff8772570ff0, .fork 14 13 50),
    (0x4000000006000, .force 20 22 (.force 28 16 (.force 41 61 (.fork 44 35 60)))),
    (0x800000000, .force 51 25 (.fork 14 13 50))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005a09002_800308808000d,
     True.intro⟩

public theorem win_1004005209002_308880000d : Winning 25 0x1004005209002 0x308880000d :=
  nodePacked 19 4 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 25 51 (.force 17 29 (.force 18 16 (.fork 22 28 30))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289002_8308880000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289002_800000308880000d,
     True.intro⟩

public theorem win_1004005209004_308808000b : Winning 25 0x1004005209004 0x308808000b :=
  nodePacked 23 4 false
    [(0xfff2ff8772570ff0, .fork 14 13 50),
    (0x4000000006000, .force 22 20 (.force 42 62 (.force 46 34 (.force 58 10 (.fork 63 29 53))))),
    (0x800000000, .force 51 25 (.fork 14 13 50))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005a09004_800308808000b,
     True.intro⟩

public theorem win_1004005209004_308880000b : Winning 25 0x1004005209004 0x308880000b :=
  nodePacked 19 4 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 25 51 (.force 17 29 (.force 18 16 (.fork 22 28 30))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289004_8308880000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289004_800000308880000b,
     True.intro⟩

public theorem win_1004005289000_308880000b : Winning 25 0x1004005289000 0x308880000b :=
  nodePacked 2 4 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 25 51 (.force 17 29 (.force 18 16 (.fork 22 28 30))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289004_8308880000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289004_800000308880000b,
     True.intro⟩

public theorem win_1004005289000_308880000d : Winning 25 0x1004005289000 0x308880000d :=
  nodePacked 1 4 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 25 51 (.force 17 29 (.force 18 16 (.fork 22 28 30))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289002_8308880000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004005289002_800000308880000d,
     True.intro⟩

public theorem win_1004005289000_83088800009 : Winning 25 0x1004005289000 0x83088800009 :=
  nodePacked 63 1 false
    [(0x77faf78f725707f0, .fork 14 13 50),
    (0x4000000006000, .force 29 46 (.fork 25 17 51))]
    [1, 2, 11, 59] (by decide +kernel)
    ⟨transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1006002403408_400a0e0000004044,
     transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1006002403408_400a070000004044,
     transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1006002403408_400a460000004044,
     transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1006002403408_400a060040004044,
     True.intro⟩

public theorem win_1004005289000_8000003088800009 : Winning 25 0x1004005289000 0x8000003088800009 :=
  nodePacked 43 1 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 25 51 (.force 17 29 (.force 18 16 (.fork 22 28 30))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1024880421008_10201020042d0000,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1024880421008_10001020042d0020,
     True.intro⟩

public theorem win_1004008204809_800200602b000 : Winning 25 0x1004008204809 0x800200602b000 :=
  nodePacked 49 1 false
    [(0x77f4f39ff15d06f6, .force 43 59 (.fork 63 23 42)),
    (0x88000c0000800100, .force 1 2 (.force 32 16 (.force 41 61 (.force 35 44 (.fork 33 18 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008204809_a00000602b000 : Winning 25 0x1004008204809 0xa00000602b000 :=
  nodePacked 37 1 false
    [(0x8420040000000026, .force 33 18 (.force 41 45 (.force 35 44 (.fork 32 16 34)))),
    (0x7bd4fb9ff1dd07d0, .force 1 2 (.force 53 5 (.fork 63 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008407040_42002007008008 : Winning 25 0x1004008407040 0x42002007008008 :=
  nodePacked 4 0 false
    [(0x4000040000000405, .force 21 55 (.force 20 23 (.force 52 36 (.force 60 56 (.force 44 28 (.force 41 35 (.force 1 61 (.fork 5 7 9)))))))),
    (0x3b38bb9bd09f0302, .force 2 10 (.force 42 62 (.force 46 34 (.force 63 29 (.fork 21 0 55))))),
    (0x8080000000200020, .force 0 8 (.force 2 10 (.force 16 32 (.force 42 62 (.force 34 46 (.force 17 51 (.fork 18 19 50))))))),
    (0x404400420000800, .force 7 5 (.force 0 8 (.force 21 55 (.force 42 63 (.fork 2 10 62)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004008407050_42002007008088,
     True.intro⟩

public theorem win_1004014020809_4027c8000 : Winning 25 0x1004014020809 0x4027c8000 :=
  nodePacked 23 1 false
    [(0xa008208000006, .force 50 14 (.force 32 16 (.force 41 56 (.force 44 35 (.force 36 40 (.fork 12 24 60)))))),
    (0xfff0ff39e10107f0, .force 50 14 (.force 49 51 (.fork 1 2 33))),
    (0x4000000007000, .force 2 1 (.force 41 56 (.force 32 16 (.force 35 44 (.force 43 63 (.force 47 39 (.fork 42 37 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004014020809_402ec8000 : Winning 25 0x1004014020809 0x402ec8000 :=
  nodePacked 20 1 false
    [(0xfffaffba600007f6, .force 50 14 (.fork 16 24 32)),
    (0x4000101017000, .force 2 1 (.force 60 40 (.fork 56 41 52)))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004014120809_40aec8000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004014120809_482ec8000,
     True.intro⟩

public theorem win_1004024e00200_8000002002141048 : Winning 25 0x1004024e00200 0x8000002002141048 :=
  nodePacked 13 0 false
    [(0x5ffedd9dd90bcd95, .force 61 45 (.fork 1 5 41)),
    (0x200000020, .force 16 31 (.force 61 45 (.force 41 1 (.force 11 56 (.force 10 8 (.force 42 58 (.force 40 43 (.force 44 35 (.fork 32 0 36))))))))),
    (0x2000220000000000, .force 5 1 (.force 31 16 (.force 50 14 (.force 51 49 (.force 55 4 (.force 39 7 (.fork 27 15 19)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004024e02200_800000200214104a,
     True.intro⟩

public theorem win_1004102029001_8063020010200 : Winning 25 0x1004102029001 0x8063020010200 :=
  nodePacked 33 1 false
    [(0x2000000000006, .force 5 10 (.force 14 13 (.force 18 3 (.force 26 50 (.force 22 30 (.force 6 54 (.fork 4 7 8))))))),
    (0x8, .force 1 49 (.force 4 8 (.force 10 5 (.force 14 13 (.force 2 6 (.force 50 26 (.fork 34 18 35))))))),
    (0xfff4f08cddf86df0, .force 1 49 (.fork 3 2 18)),
    (0x40000, .force 1 49 (.force 10 5 (.force 14 13 (.fork 2 3 6))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004302029001_8073020010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004302029001_80e3020010200,
     True.intro⟩

public theorem win_1004102029001_8063200010200 : Winning 25 0x1004102029001 0x8063200010200 :=
  nodePacked 45 1 false
    [(0xdff6d08cdddc0dfe, .force 13 14 (.fork 29 21 61)),
    (0x2000000020206000, .force 4 8 (.force 60 30 (.force 40 20 (.force 28 44 (.force 22 19 (.force 6 54 (.fork 5 7 10)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004442019001_8000105740040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004442019001_8000105e40040,
     True.intro⟩

public theorem win_1004102029001_8073000010200 : Winning 25 0x1004102029001 0x8073000010200 :=
  nodePacked 43 1 false
    [(0xff76d08cdddc6cee, .force 21 29 (.fork 4 8 55)),
    (0x80000000000110, .force 29 21 (.force 63 46 (.force 3 23 (.force 33 18 (.fork 1 2 49))))),
    (0x20200000, .force 14 13 (.force 5 10 (.force 26 50 (.force 27 24 (.force 11 59 (.force 7 3 (.fork 4 6 8)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004402819001_8000105740040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004402819001_8000145700040,
     True.intro⟩

public theorem win_1004102029001_80e3000010200 : Winning 25 0x1004102029001 0x80e3000010200 :=
  nodePacked 40 1 false
    [(0xff76d08cdddc6cee, .force 21 29 (.fork 4 8 55)),
    (0x80000020200110, .force 14 13 (.force 26 50 (.force 60 20 (.force 52 56 (.force 28 44 (.force 22 19 (.fork 30 18 45)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004402119001_8000105e40040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004402119001_8000145e00040,
     True.intro⟩

public theorem win_1004102029001_8263000010200 : Winning 25 0x1004102029001 0x8263000010200 :=
  nodePacked 33 1 false
    [(0x200000004000e, .force 4 8 (.fork 21 29 55)),
    (0xfff4d08cfdf86df0, .force 1 49 (.fork 3 2 18))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004302029001_8273000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004302029001_82e3000010200,
     True.intro⟩

public theorem win_1004844600200_80000020d1048 : Winning 25 0x1004844600200 0x80000020d1048 :=
  nodePacked 17 0 false
    [(0xcdd4cd95a9906db5, .force 41 44 (.force 1 61 (.force 33 49 (.fork 37 15 45)))),
    (0x3222320210000002, .force 4 55 (.force 20 23 (.force 52 36 (.fork 37 7 15)))),
    (0x2000008000, .force 4 55 (.force 20 23 (.force 52 36 (.force 56 60 (.fork 41 11 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1005008203001_2002007118000 : Winning 25 0x1005008203001 0x2002007118000 :=
  nodePacked 28 1 false
    [(0xff7cff8fe0ce4eee, .fork 4 8 55),
    (0x80000000000110, .force 44 60 (.force 41 35 (.force 40 32 (.fork 42 43 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006004c02008_800100920d000 : Winning 25 0x1006004c02008 0x800100920d000 :=
  nodePacked 39 0 false
    [(0xfff6ff0db21b0ff7, .fork 18 30 33),
    (0x240040000, .fork 7 52 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_1006004c02008_800900120d000 : Winning 25 0x1006004c02008 0x800900120d000 :=
  nodePacked 27 0 false
    [(0xfff6ff0db21b0ff7, .fork 18 30 33),
    (0x240040000, .force 25 49 (.fork 19 28 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006082400880_1110020004210002 : Winning 25 0x1006082400880 0x1110020004210002 :=
  nodePacked 61 0 false
    [(0xcee6fd0f789ee77d, .force 36 39 (.fork 12 24 51)),
    (0x8009001001000, .force 13 49 (.force 28 19 (.fork 29 30 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006082400880_3110020004210000 : Winning 25 0x1006082400880 0x3110020004210000 :=
  nodePacked 1 0 false
    [(0xee6fd0f789ee77d, .force 36 39 (.fork 12 24 51)),
    (0x8009001001000, .force 13 49 (.force 5 9 (.fork 6 4 54)))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006082400882_7110020004210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006082400882_b110020004210000,
     True.intro⟩

public theorem win_1006086400400_40840100218001 : Winning 25 0x1006086400400 0x40840100218001 :=
  nodePacked 63 1 false
    [(0x7fb07b9e799e0bfe, .force 50 14 (.fork 49 13 51)),
    (0xe000000007000, .force 27 24 (.fork 19 23 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006086400400_8040840100018001 : Winning 25 0x1006086400400 0x8040840100018001 :=
  nodePacked 21 1 false
    [(0x7fbe7b9e60067bfe, .force 19 28 (.fork 23 20 27)),
    (0x19980000, .force 49 13 (.fork 50 14 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006240200804_104020404440008 : Winning 25 0x1006240200804 0x104020404440008 :=
  nodePacked 60 0 false
    [(0x8020ac0100818421, .force 36 39 (.force 12 24 (.force 28 44 (.force 29 31 (.fork 25 17 51))))),
    (0x6eda5198bb1a73d2, .force 5 53 (.force 15 45 (.force 0 10 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006240200804_1104020404440000 : Winning 25 0x1006240200804 0x1104020404440000 :=
  nodePacked 3 0 false
    [(0xee5afd99bb9b7703, .force 4 55 (.force 7 15 (.fork 5 6 53))),
    (0xa00000000080f0, .force 0 1 (.force 32 16 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008002245001_800000d518000 : Winning 25 0x1008002245001 0x800000d518000 :=
  nodePacked 28 1 false
    [(0x7ff6bb7fc0882ffe, .force 29 17 (.fork 63 42 46)),
    (0x8000440020020000, .force 3 33 (.force 6 9 (.fork 2 1 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008005203001_a007002100010 : Winning 25 0x1008005203001 0xa007002100010 :=
  nodePacked 52 1 false
    [(0xffe4ff0e78cecfee, .fork 16 31 32),
    (0x180010000, .force 15 14 (.force 42 63 (.fork 10 5 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100e024200800_8020001002808088 : Winning 25 0x100e024200800 0x8020001002808088 :=
  nodePacked 43 0 false
    [(0x88010001, .force 47 35 (.force 41 56 (.fork 42 32 40))),
    (0x7fd6730651567776, .force 47 35 (.force 16 31 (.fork 32 0 42))),
    (0x8840900080000, .force 31 16 (.force 41 56 (.force 45 33 (.fork 61 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100e024200800_8020001082008088 : Winning 25 0x100e024200800 0x8020001082008088 :=
  nodePacked 47 0 false
    [(0x7ed6700659d77777, .force 43 35 (.force 41 56 (.fork 42 32 40))),
    (0x8050900080000, .force 41 56 (.force 45 33 (.fork 61 1 13))),
    (0x100020000000000, .force 14 50 (.force 42 32 (.force 46 34 (.force 62 30 (.force 10 58 (.fork 2 6 22))))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_102e084000280_8000801202808808,
     True.intro⟩

public theorem win_100e024200800_8020081002008088 : Winning 25 0x100e024200800 0x8020081002008088 :=
  nodePacked 23 0 false
    [(0x7fdef70f080a7777, .force 31 16 (.force 30 28 (.fork 22 18 20))),
    (0x51550000, .force 41 56 (.force 45 33 (.fork 61 1 13)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100e024a00800_8020081082008088,
     True.intro⟩

public theorem win_1010400201809_e4800028010 : Winning 25 0x1010400201809 0xe4800028010 :=
  nodePacked 44 1 false
    [(0xeffe6033efcd67e6, .fork 60 20 28),
    (0x1000000010100000, .fork 32 16 36)]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010c00205009_764000108002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010c00205009_d64000108002,
     True.intro⟩

public theorem win_1010400201809_1e4000028010 : Winning 25 0x1010400201809 0x1e4000028010 :=
  nodePacked 35 1 false
    [(0xfffee0b0ffdc67e6, .fork 32 16 33),
    (0x300010000, .force 9 6 (.force 8 10 (.fork 24 36 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010800205009_164400108002 : Winning 25 0x1010800205009 0x164400108002 :=
  nodePacked 46 2 false
    [(0xfeeea8a3fecf2ee4, .force 8 4 (.fork 24 36 56)),
    (0x110001001000110, .force 19 51 (.force 16 32 (.fork 18 17 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010800205009_564000108002 : Winning 25 0x1010800205009 0x564000108002 :=
  nodePacked 34 2 false
    [(0xfff608b3ffc52ff4, .fork 51 17 19),
    (0x80000000a0000, .fork 32 16 33)]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010c00205009_764000108002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010c00205009_d64000108002,
     True.intro⟩

public theorem win_1012800205001_125100102010 : Winning 25 0x1012800205001 0x125100102010 :=
  nodePacked 52 1 false
    [(0xffceec86fbcf0bce, .force 5 53 (.fork 15 10 26)),
    (0x20000004008420, .force 63 42 (.force 46 29 (.force 62 30 (.fork 60 56 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024006c04000_4000041209808 : Winning 25 0x1024006c04000 0x4000041209808 :=
  nodePacked 7 0 false
    [(0xed6add0fb81f2577, .force 9 57 (.force 37 52 (.fork 39 36 55))),
    (0x200002000000200, .force 6 54 (.force 35 44 (.force 28 19 (.force 39 55 (.force 43 47 (.force 42 40 (.fork 10 2 58))))))),
    (0x80009000000000, .force 6 54 (.force 5 4 (.force 9 57 (.force 13 1 (.fork 37 49 52))))),
    (0x10000000000000, .force 6 54 (.force 2 10 (.force 5 4 (.force 9 57 (.force 13 1 (.force 37 49 (.fork 39 36 55)))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024006c04080_4200041209808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024006c04080_1004000041209808,
     True.intro⟩

public theorem win_1024006c04000_4200041209008 : Winning 25 0x1024006c04000 0x4200041209008 :=
  nodePacked 60 0 false
    [(0xeceaddbfb81f2577, .force 9 57 (.fork 56 11 52)),
    (0x10000000000080, .force 11 56 (.force 6 54 (.force 9 57 (.fork 10 2 8)))),
    (0x200000000000200, .force 6 54 (.fork 56 11 52))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046002a02001_8002801000409420,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046002a02001_8002001100409420,
     True.intro⟩

public theorem win_1024006c04000_104000041209008 : Winning 25 0x1024006c04000 0x104000041209008 :=
  nodePacked 42 0 false
    [(0xaabad8bfb81f2233, .force 6 54 (.fork 2 10 62)),
    (0x4440000000000504, .force 40 43 (.force 44 35 (.force 32 36 (.force 47 37 (.fork 46 34 45))))),
    (0x40, .force 9 57 (.force 59 8 (.force 40 43 (.force 46 34 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))),
    (0x10000000000, .force 8 59 (.force 2 62 (.fork 6 10 54)))]
    [7, 11, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1044086600200_840402000801b000,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1044086600200_840402000801d000,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1044086600200_8404028008019000,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1044086600200_840c020008019000,
     True.intro⟩

public theorem win_1024006c04000_404000041209008 : Winning 25 0x1024006c04000 0x404000041209008 :=
  nodePacked 37 0 false
    [(0xbb2add0db81f2537, .force 45 33 (.force 7 52 (.fork 39 36 55))),
    (0x200000040, .force 9 57 (.force 7 52 (.fork 39 36 55))),
    (0x10000000000080, .force 11 56 (.force 13 49 (.force 35 44 (.force 39 36 (.force 43 47 (.force 59 27 (.fork 42 8 40))))))),
    (0x80009000000800, .force 7 52 (.force 9 57 (.force 13 49 (.force 5 1 (.fork 6 4 54))))),
    (0x4000000000000000, .force 54 6 (.force 9 57 (.force 7 52 (.fork 39 36 55))))]
    [9, 45, 54] (by decide +kernel)
    ⟨moveForcesPacked 6 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026006c04040_444000041209208),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026006c04000_404200041209008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026006c04000_444000041209008,
     True.intro⟩

public theorem win_1024006c04000_1004000041209008 : Winning 25 0x1024006c04000 0x1004000041209008 :=
  nodePacked 45 0 false
    [(0xef6acd0da81f2537, .force 37 33 (.force 7 52 (.fork 39 36 55))),
    (0x40, .force 9 57 (.force 37 33 (.force 7 52 (.fork 39 36 55)))),
    (0x9000b200000080, .force 11 56 (.force 6 54 (.force 10 2 (.fork 9 8 57)))),
    (0x200, .force 6 54 (.force 37 33 (.force 39 36 (.fork 7 52 55)))),
    (0x10000000, .force 44 35 (.force 37 33 (.force 7 52 (.fork 39 36 55)))),
    (0x100000000000, .force 28 19 (.force 37 33 (.force 7 52 (.fork 39 36 55))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102c026400800_10800000824d008,
     True.intro⟩

public theorem win_1024008622000_200200700000b : Winning 25 0x1024008622000 0x200200700000b :=
  nodePacked 2 4 false
    [(0xbbb8b99b20009ff0, .force 42 62 (.force 34 46 (.force 18 50 (.force 19 16 (.fork 23 20 31))))),
    (0x4004d09d4000, .force 54 6 (.force 55 4 (.force 62 42 (.force 58 50 (.fork 53 52 63))))),
    (0x4444040000000000, .force 35 44 (.force 55 4 (.force 23 20 (.force 39 7 (.force 15 51 (.force 47 43 (.fork 31 19 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008622000_2002007000019 : Winning 25 0x1024008622000 0x2002007000019 :=
  nodePacked 12 1 false
    [(0x4, .force 1 61 (.force 5 9 (.force 15 14 (.force 44 35 (.force 51 39 (.force 60 28 (.fork 54 6 57))))))),
    (0x12400000100004e0, .force 15 14 (.force 35 44 (.force 39 51 (.force 47 43 (.force 31 63 (.fork 23 19 20)))))),
    (0xedb46517e09d0b00, .force 15 14 (.force 44 35 (.force 51 39 (.force 54 6 (.fork 60 28 57))))),
    (0x88800000c000, .force 44 35 (.force 54 6 (.force 60 28 (.force 52 56 (.force 53 55 (.force 63 58 (.fork 61 1 62))))))),
    (0x100800000000, .force 15 14 (.force 20 23 (.force 51 39 (.force 54 6 (.force 60 57 (.force 45 30 (.fork 61 1 29))))))),
    (0x8000000000000, .force 6 54 (.force 15 14 (.force 23 20 (.force 31 19 (.force 35 44 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024008623000_200200700001b,
     True.intro⟩

public theorem win_1024008622000_2002007000089 : Winning 25 0x1024008622000 0x2002007000089 :=
  nodePacked 42 1 false
    [(0xbbb8b99b20001772, .force 2 62 (.force 34 46 (.force 18 50 (.force 19 16 (.fork 23 20 31))))),
    (0x44444000d0054004, .force 1 61 (.force 4 55 (.force 5 9 (.force 40 43 (.force 44 35 (.force 36 32 (.fork 20 23 52))))))),
    (0x400980000, .force 1 61 (.force 2 62 (.force 6 54 (.force 9 5 (.force 10 14 (.force 11 8 (.fork 43 40 59)))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064008622000_2002007000889,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064008622000_2002007008089,
     True.intro⟩

public theorem win_1024008622000_2002007110001 : Winning 25 0x1024008622000 0x2002007110001 :=
  nodePacked 28 1 false
    [(0xeffcec97e08ccff6, .force 44 35 (.fork 60 3 12)),
    (0x100800001008, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54)))),
    (0x10000000000, .force 60 3 (.fork 44 12 35))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024018622000_1002002007110001,
     True.intro⟩

public theorem win_1024008622000_2002017100001 : Winning 25 0x1024008622000 0x2002017100001 :=
  nodePacked 16 1 false
    [(0xeffcfc9de080dff6, .force 18 19 (.fork 3 33 60)),
    (0x2000c0008, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54)))),
    (0x10000000000, .force 60 3 (.force 54 6 (.force 55 4 (.fork 52 53 56))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024008632000_1002002017100001,
     True.intro⟩

public theorem win_1024008622000_82002007000009 : Winning 25 0x1024008622000 0x82002007000009 :=
  nodePacked 42 1 false
    [(0x2008b88b20000002, .force 2 62 (.force 34 46 (.force 18 50 (.force 19 16 (.fork 23 20 31))))),
    (0x4, .force 1 61 (.force 5 9 (.force 6 54 (.force 4 7 (.force 40 43 (.force 44 35 (.force 36 32 (.fork 20 23 52)))))))),
    (0xdf740110d095dff0, .force 44 35 (.force 46 34 (.force 45 47 (.fork 61 1 29)))),
    (0x400400080000, .force 1 61 (.force 2 62 (.force 6 54 (.force 9 5 (.force 43 40 (.force 11 59 (.fork 10 8 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008622000_1002002007100001 : Winning 25 0x1024008622000 0x1002002007100001 :=
  nodePacked 40 1 false
    [(0x2000000000000002, .force 4 55 (.force 42 43 (.force 34 46 (.force 35 44 (.force 33 32 (.force 18 3 (.fork 2 50 62))))))),
    (0xd1cfc9fe08cdd0c, .force 4 55 (.force 1 61 (.force 5 9 (.fork 6 7 54)))),
    (0xc2e00000000002f0, .force 44 35 (.force 42 43 (.force 61 1 (.force 45 29 (.fork 46 34 47)))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1024442300080_18002004470001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1024442300080_180020044e0001,
     True.intro⟩

public theorem win_1024008642000_2002207008002 : Winning 25 0x1024008642000 0x2002207008002 :=
  nodePacked 17 0 false
    [(0xfffcfd9d60005ffd, .force 19 16 (.fork 23 20 31)),
    (0x90990000, .force 54 6 (.force 55 4 (.force 52 53 (.fork 60 3 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024180400401_8420040004210020 : Winning 25 0x1024180400401 0x8420040004210020 :=
  nodePacked 37 1 false
    [(0x7bdec9907b9efbde, .force 33 45 (.fork 35 34 44)),
    (0x300e00000000, .force 52 7 (.fork 60 3 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024806204000_80e100000420001 : Winning 25 0x1024806204000 0x80e100000420001 :=
  nodePacked 34 1 false
    [(0x7770cc80f99d3ffe, .force 33 32 (.fork 37 15 45)),
    (0x8000, .force 1 61 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))),
    (0x200300000000, .force 1 61 (.force 24 27 (.force 36 12 (.fork 37 15 39)))),
    (0x8000011000000000, .force 55 4 (.force 37 15 (.fork 33 32 45))),
    (0x2000000000, .force 9 57 (.force 24 27 (.force 12 36 (.force 3 6 (.fork 33 18 32)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024c06204000_88e100000420001,
     True.intro⟩

public theorem win_1024806204000_88e100000400001 : Winning 25 0x1024806204000 0x88e100000400001 :=
  nodePacked 63 1 false
    [(0x77706d97599c3ffe, .force 17 29 (.force 31 16 (.fork 15 37 47))),
    (0x8020a0018000, .force 61 1 (.force 56 11 (.fork 60 52 62)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1064084200018_1080010102010007,
     True.intro⟩

public theorem win_1026000208050_80000104441021 : Winning 25 0x1026000208050 0x80000104441021 :=
  nodePacked 30 1 false
    [(0xef7edd9cbb9b6f8e, .fork 45 33 60),
    (0x1000200200000000, .force 61 1 (.force 39 36 (.force 51 27 (.force 49 50 (.force 57 53 (.fork 25 9 13))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
