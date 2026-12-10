module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000248809_21204020082 : Winning 26 0x2000248809 0x21204020082 :=
  nodePacked 49 2 false
    [(0xffddfdcdfbd97354, .fork 5 10 53),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 51 50 (.force 35 19 (.force 27 39 (.force 59 43 (.fork 25 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000248809_2021204000082 : Winning 26 0x2000248809 0x2021204000082 :=
  nodePacked 17 2 false
    [(0xffddfdcdfbd97354, .fork 5 10 53),
    (0x20000000000420, .force 19 16 (.fork 51 34 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000268009_2000202402022 : Winning 26 0x2000268009 0x2000202402022 :=
  nodePacked 9 2 false
    [(0xfff5ffd1fd905dd4, .force 19 16 (.fork 51 34 35)),
    (0x8000c00010000, .force 11 7 (.force 8 10 (.fork 12 4 6)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000268209_2000202482022,
     True.intro⟩

public theorem win_2000268009_2000202482002 : Winning 26 0x2000268009 0x2000202482002 :=
  nodePacked 28 2 false
    [(0xffddffdded915bd4, .fork 5 10 53),
    (0x20000000000400, .force 42 63 (.force 32 47 (.fork 48 16 26)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2001389001_100010124000b0,
     True.intro⟩

public theorem win_2000268009_2022021200000002 : Winning 26 0x2000268009 0x2022021200000002 :=
  nodePacked 57 2 false
    [(0xddd5fdc1ffd07ff4, .force 19 16 (.fork 51 34 35)),
    (0x8000c00090000, .force 10 5 (.force 42 63 (.fork 26 48 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002ca001_9000b00000408 : Winning 26 0x20002ca001 0x9000b00000408 :=
  nodePacked 34 1 false
    [(0xfff0ffd0ddd05bf6, .force 17 16 (.fork 25 29 49)),
    (0x2000022030000, .force 50 2 (.force 14 12 (.force 38 26 (.fork 42 46 63)))),
    (0x4000000000000, .force 49 25 (.force 16 17 (.force 63 42 (.fork 31 26 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002ca001_9000e00000408 : Winning 26 0x20002ca001 0x9000e00000408 :=
  nodePacked 32 1 false
    [(0x7ff07bd0ffd35bf6, .fork 42 47 63),
    (0x8000840000000000, .force 17 16 (.fork 25 29 49)),
    (0x4000000000000, .force 49 25 (.fork 42 47 63))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21002ca001_b000e00000408,
     True.intro⟩

public theorem win_20002ca001_b000a00000408 : Winning 26 0x20002ca001 0xb000a00000408 :=
  nodePacked 50 1 false
    [(0x4000002, .force 17 16 (.force 29 25 (.force 12 14 (.fork 63 42 46)))),
    (0x7bf073507bd05bf4, .force 63 42 (.force 31 47 (.fork 16 17 26))),
    (0x400888180010000, .force 34 2 (.force 14 12 (.force 38 26 (.fork 42 46 63)))),
    (0x8000040000000000, .force 17 16 (.force 29 25 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_50082c1001_80000057410000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_50082c1001_800000d7400000,
     True.intro⟩

public theorem win_200040122a_2000420a0c0 : Winning 26 0x200040122a 0x2000420a0c0 :=
  nodePacked 38 0 false
    [(0xfe70fd0d50104515, .force 36 39 (.force 48 24 (.force 33 18 (.force 49 17 (.fork 51 25 50))))),
    (0x8a00902b8a0000, .force 2 0 (.force 42 62 (.force 32 47 (.force 34 46 (.force 18 50 (.fork 33 35 48)))))),
    (0x5000200040000, .force 39 36 (.force 2 0 (.force 42 62 (.force 51 25 (.force 35 19 (.fork 47 32 43))))))]
    [11, 16, 31, 56] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200060c441_240040008ac,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200060c441_1240040000ac,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200060c441_248040000ac,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200060c441_1000240040000ac,
     True.intro⟩

public theorem win_200040420b_24000200454 : Winning 26 0x200040420b 0x24000200454 :=
  nodePacked 55 5 false
    [(0x2020, .force 7 52 (.force 39 23 (.force 15 11 (.force 51 27 (.force 17 34 (.force 33 49 (.fork 48 18 26))))))),
    (0xff6fed87ff8f0100, .force 7 52 (.force 13 5 (.fork 15 11 12))),
    (0x9800, .force 7 52 (.force 23 39 (.force 13 5 (.force 25 49 (.force 19 28 (.force 63 43 (.fork 51 35 59)))))))]
    [7, 20, 35, 36, 44, 52] (by decide +kernel)
    ⟨moveForcesPacked 5 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418710008_10080000818e0001),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418700008_10080000808a0003,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418700008_10480000808a0001,
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 5 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000618710008_100a0000818e0001)),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418700008_12080000808a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418700008_10080002808a0001,
     True.intro⟩

public theorem win_200040420b_240002004c4 : Winning 26 0x200040420b 0x240002004c4 :=
  nodePacked 4 5 false
    [(0x20, .force 12 8 (.force 15 13 (.force 48 26 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))),
    (0x100, .force 13 5 (.force 15 12 (.force 48 26 (.force 33 18 (.fork 49 17 25))))),
    (0xffffed97ff9f0800, .force 12 8 (.fork 13 5 15)),
    (0x8000, .force 8 12 (.force 13 5 (.force 25 49 (.force 19 28 (.force 35 51 (.force 42 59 (.force 32 47 (.force 33 34 (.fork 48 16 18)))))))))]
    [12, 13, 35, 44] (by decide +kernel)
    ⟨moveForcesPacked 13 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20024018d3_10024000202728)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_240002024c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_248002004c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_1240002004c4,
     True.intro⟩

public theorem win_200040420b_24000202444 : Winning 26 0x200040420b 0x24000202444 :=
  nodePacked 4 5 false
    [(0xeeeee084ba8b1820, .force 52 7 (.force 20 36 (.force 60 40 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))),
    (0x10000c0044008000, .force 12 8 (.force 52 7 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0x40000, .force 8 12 (.force 52 7 (.force 20 36 (.force 60 40 (.force 48 56 (.force 26 15 (.force 32 16 (.force 42 47 (.force 25 59 (.force 19 28 (.force 27 24 (.force 23 31 (.force 63 43 (.force 58 53 (.force 62 61 (.force 50 54 (.fork 51 35 49))))))))))))))))),
    (0x11301100000, .force 7 52 (.force 12 8 (.force 15 11 (.force 26 48 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45)))))))))]
    [7, 8, 35, 44, 48, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_240002024c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_24000202544,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_24800202444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_124000202444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_1024000202444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_10024000202444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_100024000202444,
     True.intro⟩

public theorem win_200040420b_24000208444 : Winning 26 0x200040420b 0x24000208444 :=
  nodePacked 26 4 false
    [(0x20020a0, .force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0xef7ccd95b9991900, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25)))),
    (0x1001200200060000, .force 7 52 (.force 13 5 (.force 25 49 (.force 19 28 (.force 27 24 (.force 23 31 (.force 55 39 (.force 63 43 (.fork 51 35 59))))))))),
    (0x40000000, .force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 20 16 (.force 52 7 (.force 4 36 (.force 8 12 (.fork 40 56 60))))))))),
    (0x2000000000000, .force 5 13 (.force 18 30 (.force 48 33 (.force 16 32 (.force 19 17 (.force 52 7 (.force 60 56 (.force 20 40 (.fork 28 24 25)))))))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_24000208454,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_24800208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_124000208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_80024000208444,
     True.intro⟩

public theorem win_200040420b_24800200444 : Winning 26 0x200040420b 0x24800200444 :=
  nodePacked 44 4 false
    [(0x2000012083020, .force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.force 46 62 (.fork 45 47 60)))))),
    (0xef7ded97ed970900, .force 13 5 (.force 25 49 (.force 28 19 (.fork 12 15 60)))),
    (0x8000, .force 13 5 (.force 25 49 (.force 28 19 (.force 12 60 (.force 4 8 (.force 52 7 (.force 36 20 (.force 32 40 (.fork 48 16 24))))))))),
    (0x1000000000000000, .force 13 5 (.force 25 49 (.force 28 19 (.force 12 15 (.force 4 8 (.force 52 7 (.force 36 20 (.force 32 40 (.fork 48 16 24)))))))))]
    [4, 7, 55] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200041d402_4084202230,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200041d402_40842022a0,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_200041d402_80004084202220,
     True.intro⟩

public theorem win_200040420b_124000200444 : Winning 26 0x200040420b 0x124000200444 :=
  nodePacked 35 4 false
    [(0x3020, .force 7 52 (.force 15 11 (.force 51 19 (.force 34 17 (.force 32 33 (.fork 48 16 26)))))),
    (0x10000000008880, .force 19 51 (.force 25 28 (.fork 13 5 49))),
    (0xff6fed97ff9f0100, .force 13 5 (.force 7 52 (.fork 15 11 12)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_208040d402_4004212230,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_208040d402_80004004212220,
     True.intro⟩

public theorem win_200040420b_80024000200444 : Winning 26 0x200040420b 0x80024000200444 :=
  nodePacked 4 5 false
    [(0xb020, .force 52 7 (.force 20 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0xff7fed97ff9f0880, .force 12 8 (.fork 13 5 15)),
    (0x100, .force 7 52 (.force 13 5 (.fork 15 11 12)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_80024800200444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200040421b_80124000200444,
     True.intro⟩

public theorem win_200040421a_84004004210020 : Winning 26 0x200040421a 0x84004004210020 :=
  nodePacked 31 0 false
    [(0x1145, .force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45)))),
    (0xff7bff9f7b9eac80, .force 12 6 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040421a_84004084200020 : Winning 26 0x200040421a 0x84004084200020 :=
  nodePacked 16 0 false
    [(0x1145, .force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))),
    (0xff7bff9f7b9eac80, .force 12 6 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000405029_7004004008040 : Winning 26 0x2000405029 0x7004004008040 :=
  nodePacked 51 1 false
    [(0xeff0ed97e0b72f96, .force 19 35 (.force 28 25 (.fork 60 41 44))),
    (0x100012081b080000, .force 21 53 (.force 23 20 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000405029_d004004008040 : Winning 26 0x2000405029 0xd004004008040 :=
  nodePacked 49 1 false
    [(0x3002206, .force 21 53 (.force 23 20 (.fork 63 42 43))),
    (0xfff0ff1ff0bf0d90, .force 13 25 (.fork 1 2 9))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_5008608081_3002007001010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_5008608081_1002007003010,
     True.intro⟩

public theorem win_2000405038_4004004218080 : Winning 26 0x2000405038 0x4004004218080 :=
  nodePacked 31 0 false
    [(0x105, .force 41 60 (.force 45 33 (.force 9 6 (.force 25 57 (.force 28 19 (.force 29 30 (.fork 13 1 49))))))),
    (0x2, .force 41 60 (.force 45 33 (.force 9 6 (.force 25 57 (.force 28 19 (.force 29 30 (.fork 13 49 61))))))),
    (0x2240, .force 0 8 (.force 2 1 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61)))))),
    (0xfffbff9f7b9e0c00, .force 0 8 (.force 9 6 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000405038_4004084208080 : Winning 26 0x2000405038 0x4004084208080 :=
  nodePacked 16 0 false
    [(0x101, .force 41 60 (.force 9 6 (.force 13 1 (.fork 25 49 57)))),
    (0x2246, .force 0 8 (.force 41 60 (.force 48 32 (.fork 33 18 45)))),
    (0x7ffb7f9f7b9e0c00, .force 0 8 (.force 9 6 (.fork 1 2 13)))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000415038_4804084208080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000415038_8004004084208080,
     True.intro⟩

public theorem win_2000408219_24000200162 : Winning 26 0x2000408219 0x24000200162 :=
  nodePacked 61 2 false
    [(0xdfefed97ff9f7404, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 30 18 (.force 60 45 (.force 63 62 (.force 23 43 (.force 31 47 (.force 28 29 (.fork 19 25 27))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381000_1208000010830001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381000_1048000010830001,
     True.intro⟩

public theorem win_2000408219_24000201062 : Winning 26 0x2000408219 0x24000201062 :=
  nodePacked 61 2 false
    [(0xdfe7ed97fd9f6504, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 30 18 (.force 60 45 (.force 63 62 (.force 23 43 (.force 31 47 (.force 28 29 (.fork 19 25 27))))))))]
    [25, 35, 44, 51] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381000_1008000010430009,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381000_1208000010430001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381000_1048000010430001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381000_1008020010430001,
     True.intro⟩

public theorem win_2000408219_24002201060 : Winning 26 0x2000408219 0x24002201060 :=
  nodePacked 51 1 false
    [(0xdfe7fd97dd956504, .force 35 19 (.fork 7 11 52)),
    (0x10000020000880, .force 17 34 (.force 26 48 (.force 18 30 (.fork 19 16 35)))),
    (0x2000000000080000, .force 1 2 (.fork 7 11 52))]
    [1, 17, 35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000404281009_8044002460004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000404281009_8044002460040,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000404281009_8044002460100,
     True.intro⟩

public theorem win_2000408219_24800200160 : Winning 26 0x2000408219 0x24800200160 :=
  nodePacked 44 1 false
    [(0xdfefed97ff9f7404, .fork 7 11 52),
    (0x2010000000000880, .force 1 2 (.force 26 48 (.force 30 18 (.force 60 45 (.force 28 12 (.force 25 19 (.force 20 40 (.fork 24 16 27))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000419418_4084204160,
     True.intro⟩

public theorem win_2000408219_24800201060 : Winning 26 0x2000408219 0x24800201060 :=
  nodePacked 44 1 false
    [(0xdfe7ed97fd9f6504, .fork 7 11 52),
    (0x880, .force 26 48 (.force 30 18 (.force 45 60 (.force 46 47 (.force 62 14 (.fork 2 1 42)))))),
    (0x2010000000000000, .force 1 2 (.force 11 7 (.force 10 8 (.force 26 48 (.force 42 58 (.force 47 32 (.force 45 46 (.fork 30 18 60))))))))]
    [1, 25, 51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000419418_4084204061,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000419418_44084200061,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000419418_8000004084200061,
     True.intro⟩

public theorem win_2000408219_124000200160 : Winning 26 0x2000408219 0x124000200160 :=
  nodePacked 35 1 false
    [(0x10000000004c84, .force 51 19 (.force 34 17 (.force 32 33 (.fork 48 16 26)))),
    (0xffefed97ff9f3000, .force 1 2 (.fork 7 11 52))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2080409418_4004214160,
     True.intro⟩

public theorem win_2000408219_124000201060 : Winning 26 0x2000408219 0x124000201060 :=
  nodePacked 35 1 false
    [(0xcfe7ed97ed9f6504, .fork 7 11 52),
    (0x2010000000000880, .force 1 2 (.force 51 19 (.force 34 17 (.force 32 33 (.fork 48 16 26))))),
    (0x2000000, .force 51 19 (.fork 7 11 52))]
    [1, 28, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2080409418_4004214061,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2080409418_4104210061,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2080409418_8000004004210061,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2080409418_1004004210061,
     True.intro⟩

public theorem win_2000408219_8024000201060 : Winning 26 0x2000408219 0x8024000201060 :=
  nodePacked 25 1 false
    [(0xdfe7ed97fd9f6504, .fork 7 11 52),
    (0x2010000000000880, .force 1 2 (.force 49 13 (.force 33 17 (.fork 48 18 26))))]
    [1, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408219_8024000201062,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408219_8024800201060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408219_8124000201060,
     True.intro⟩

public theorem win_200040920a_40024802000041 : Winning 26 0x200040920a 0x40024802000041 :=
  nodePacked 44 2 false
    [(0xffbfed97fdbf0d94, .fork 13 5 14),
    (0x6020, .fork 7 11 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_200040920a_40124002000041 : Winning 26 0x200040920a 0x40124002000041 :=
  nodePacked 35 2 false
    [(0xffafed97fdbf6534, .fork 7 11 52),
    (0x10000000000880, .fork 13 5 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_2000411029_1800084208200 : Winning 26 0x2000411029 0x1800084208200 :=
  nodePacked 63 1 false
    [(0x7fee7fdf7b9e6006, .force 4 8 (.fork 7 6 52)),
    (0x10000000000dd0, .force 2 1 (.force 42 62 (.force 43 23 (.fork 41 40 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000411029_8001000084208200 : Winning 26 0x2000411029 0x8001000084208200 :=
  nodePacked 47 1 false
    [(0x4000040100000006, .force 7 52 (.fork 4 6 8)),
    (0x3bde7bde7b9e6dd0, .force 42 32 (.fork 2 1 62))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2812008209_1208124000001400,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2812008209_1048124000001400,
     True.intro⟩

public theorem win_2000411038_408420c080 : Winning 26 0x2000411038 0x408420c080 :=
  nodePacked 50 0 false
    [(0x101, .force 9 6 (.force 13 1 (.force 41 60 (.fork 25 49 57)))),
    (0x2646, .force 0 8 (.force 48 32 (.force 33 18 (.fork 41 45 60)))),
    (0x7ffb7f9f7b9e0800, .force 0 8 (.force 1 2 (.fork 9 6 13)))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2008421038_840c400008041,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2008421038_804c400008041,
     True.intro⟩

public theorem win_2000411038_804084208080 : Winning 26 0x2000411038 0x804084208080 :=
  nodePacked 63 0 false
    [(0x101, .force 9 6 (.force 13 1 (.force 41 60 (.fork 25 49 57)))),
    (0x2246, .force 0 8 (.force 48 32 (.force 33 18 (.fork 41 45 60)))),
    (0x7ffb7f9f7b9e0c00, .force 0 8 (.force 1 2 (.fork 9 6 13)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1400420140c_1000000040d08041,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1400420140c_1000200000d08041,
     True.intro⟩

public theorem win_2000411038_4004084208080 : Winning 26 0x2000411038 0x4004084208080 :=
  nodePacked 14 0 false
    [(0x101, .force 41 60 (.force 9 6 (.force 13 1 (.fork 25 49 57)))),
    (0x2246, .force 0 8 (.force 41 60 (.force 48 32 (.fork 33 18 45)))),
    (0x7ffb7f9f7b9e0c00, .force 0 8 (.force 9 6 (.fork 1 2 13)))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000415038_4804084208080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000415038_8004004084208080,
     True.intro⟩

public theorem win_2000411038_40800084208080 : Winning 26 0x2000411038 0x40800084208080 :=
  nodePacked 63 0 false
    [(0x2347, .force 60 41 (.force 61 62 (.force 28 44 (.force 20 24 (.force 36 52 (.force 38 39 (.fork 25 19 51))))))),
    (0x7fbf7fdf7b9e4c00, .force 0 8 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000411038_8000004084208080 : Winning 26 0x2000411038 0x8000004084208080 :=
  nodePacked 47 0 false
    [(0x101, .force 42 32 (.force 9 6 (.force 13 1 (.force 41 60 (.fork 25 49 57))))),
    (0x7ffa7b9e7b9e2e46, .force 0 8 (.fork 32 42 48)),
    (0x1040100000000, .force 0 8 (.force 9 6 (.fork 1 2 13)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2812008203_1000124000203010,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2812008203_1080124000203000,
     True.intro⟩

public theorem win_2000411038_8040000084208080 : Winning 26 0x2000411038 0x8040000084208080 :=
  nodePacked 47 0 false
    [(0x2347, .force 42 32 (.force 41 60 (.force 45 33 (.force 44 46 (.force 35 38 (.fork 43 39 40)))))),
    (0x7fbf7fdf7b9e4c00, .force 0 8 (.force 9 6 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000411418_400040084200081 : Winning 26 0x2000411418 0x400040084200081 :=
  nodePacked 63 1 false
    [(0x3b2afb0f6a0ee926, .force 6 9 (.force 38 54 (.force 36 39 (.force 24 48 (.fork 20 28 52))))),
    (0x4000000010000240, .force 41 60 (.force 33 45 (.force 48 18 (.force 36 24 (.force 38 39 (.force 35 44 (.fork 51 19 25))))))),
    (0xd500d001900000, .force 6 9 (.force 46 29 (.force 14 2 (.force 60 41 (.fork 62 30 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041420a_4004084200030 : Winning 26 0x200041420a 0x4004084200030 :=
  nodePacked 55 0 false
    [(0x8000002001545, .force 7 52 (.force 23 39 (.force 60 41 (.force 63 43 (.force 62 61 (.force 30 46 (.fork 15 11 45))))))),
    (0xff73ff9f799ea880, .force 6 12 (.fork 2 0 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041420a_84004084200020 : Winning 26 0x200041420a 0x84004084200020 :=
  nodePacked 4 0 false
    [(0x1145, .force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))),
    (0xff7bff9f7b9eac80, .force 12 6 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418448_862200a0 : Winning 26 0x2000418448 0x862200a0 :=
  nodePacked 29 0 false
    [(0xffffffdf509c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 41 60 (.force 33 45 (.force 38 54 (.force 36 39 (.force 44 35 (.force 32 40 (.fork 48 0 18)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002819600_84742020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002819600_c4702020,
     True.intro⟩

public theorem win_2000418448_872000a0 : Winning 26 0x2000418448 0x872000a0 :=
  nodePacked 27 0 false
    [(0xffb7ff0f509c7b17, .force 38 54 (.fork 39 36 51)),
    (0x4800d000000000, .force 14 2 (.fork 12 9 13))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008418448_872200a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008418448_a72000a0,
     True.intro⟩

public theorem win_2000418448_8e2000a0 : Winning 26 0x2000418448 0x8e2000a0 :=
  nodePacked 24 0 false
    [(0xffffffdf50140913, .force 14 2 (.fork 12 9 13)),
    (0x6204, .force 38 54 (.force 36 39 (.force 41 60 (.force 33 45 (.force 44 35 (.force 32 40 (.fork 48 0 12))))))),
    (0x1000, .force 38 54 (.force 36 39 (.force 41 60 (.force 33 45 (.force 44 35 (.force 32 40 (.fork 48 0 18)))))))]
    [17, 19, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_8e2200a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_8e2800a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_8ea000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_ae2000a0,
     True.intro⟩

public theorem win_2000418448_a62000a0 : Winning 26 0x2000418448 0xa62000a0 :=
  nodePacked 17 0 false
    [(0xffffffdf009c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 18 19 (.force 33 48 (.fork 41 45 60)))]
    [24, 27, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_a72000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_ae2000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_b62000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_e62000a0,
     True.intro⟩

public theorem win_200041d400_4084202022 : Winning 26 0x200041d400 0x4084202022 :=
  nodePacked 9 0 false
    [(0xdf7ffd9f7b9e0981, .fork 6 2 3),
    (0x44, .force 7 52 (.fork 11 3 8)),
    (0x8, .force 2 6 (.force 42 62 (.force 32 47 (.force 0 48 (.fork 8 4 11)))))]
    [4, 41, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d600_4084202032,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d600_24084202022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d600_80004084202022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d600_2000004084202022,
     True.intro⟩

public theorem win_200041d400_4084202030 : Winning 26 0x200041d400 0x4084202030 :=
  nodePacked 55 0 false
    [(0xff6fff8f7b8e0101, .force 7 52 (.force 6 2 (.fork 3 9 11))),
    (0x44, .force 7 52 (.force 23 39 (.force 3 11 (.force 63 43 (.force 46 29 (.force 30 62 (.fork 60 41 45))))))),
    (0x800, .force 7 52 (.force 2 6 (.force 39 23 (.force 42 62 (.force 47 32 (.force 43 35 (.force 41 40 (.force 60 3 (.fork 45 30 33)))))))))]
    [1, 3, 7, 9, 20, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100048e000028_8000001138401,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100048e000028_8000001438401,
     moveForcesPacked 6 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100049e080028_8000001c78401)),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100048e000028_8000011038401,
     moveForcesPacked 6 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100048e480028_8000011838403)),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100048e000028_a000001038401,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100048e000028_8000201038401,
     True.intro⟩

public theorem win_200041d400_40842020a0 : Winning 26 0x200041d400 0x40842020a0 :=
  nodePacked 4 0 false
    [(0x4, .force 8 0 (.force 9 11 (.force 3 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 18 17 (.fork 33 45 48)))))))),
    (0x848, .force 0 8 (.force 32 48 (.force 42 47 (.force 62 2 (.force 30 46 (.force 60 45 (.force 44 28 (.fork 40 20 36)))))))),
    (0x100, .force 2 6 (.force 42 62 (.force 32 47 (.force 48 0 (.force 24 36 (.force 28 20 (.force 60 44 (.force 41 3 (.fork 45 30 33))))))))),
    (0xffffff9f7b9e0000, .force 6 2 (.force 9 3 (.fork 8 0 11)))]
    [0, 1, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28024010d3_10124000202328)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d410_40842020a2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d410_40842022a0,
     True.intro⟩

public theorem win_200041d400_4084202220 : Winning 26 0x200041d400 0x4084202220 :=
  nodePacked 1 0 false
    [(0x4000840100000045, .force 7 52 (.force 3 11 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))))),
    (0x8, .force 2 6 (.force 42 62 (.force 32 47 (.force 0 48 (.force 4 8 (.force 52 7 (.force 20 36 (.force 28 24 (.fork 60 40 44))))))))),
    (0xbf7e7b9e7b9e0900, .force 2 6 (.force 42 62 (.force 32 47 (.fork 0 3 48)))),
    (0x1000000000000, .force 2 6 (.force 42 62 (.force 32 47 (.force 0 3 (.force 4 8 (.force 52 7 (.force 20 36 (.force 28 24 (.fork 60 40 44)))))))))]
    [4, 7, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d402_4084202230,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d402_40842022a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d402_80004084202220,
     True.intro⟩

public theorem win_200041d400_80004084202020 : Winning 26 0x200041d400 0x80004084202020 :=
  nodePacked 4 0 false
    [(0x101, .force 6 2 (.force 7 52 (.fork 3 9 11))),
    (0x84c, .force 0 8 (.force 48 32 (.force 52 7 (.fork 36 20 24)))),
    (0xff7fff9f7b9e0080, .force 6 2 (.force 9 3 (.fork 8 0 11)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d410_80004084202022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200041d410_80004084202220,
     True.intro⟩

public theorem win_2000421403_20002200268 : Winning 26 0x2000421403 0x20002200268 :=
  nodePacked 57 2 false
    [(0xe5a7f8cbfd8d6004, .force 4 8 (.force 52 7 (.force 20 36 (.force 51 34 (.fork 60 40 54))))),
    (0x1040000000000010, .force 7 52 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 26 15 (.fork 42 47 58))))))),
    (0x10000000000080, .force 4 8 (.force 49 33 (.force 53 61 (.force 51 34 (.force 48 50 (.force 58 63 (.fork 26 15 42))))))),
    (0x800051000108900, .force 49 33 (.force 51 34 (.force 48 50 (.force 60 54 (.fork 52 7 56))))),
    (0x8000400000000, .force 4 8 (.force 52 7 (.force 36 20 (.force 48 24 (.force 56 60 (.force 49 33 (.force 53 61 (.fork 58 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000421403_20022200260 : Winning 26 0x2000421403 0x20022200260 :=
  nodePacked 57 2 false
    [(0x10300020404880c, .force 4 8 (.force 52 7 (.force 20 36 (.force 51 34 (.fork 60 40 54))))),
    (0xfcecfdddd9996110, .force 7 52 (.force 33 49 (.force 3 2 (.force 15 11 (.fork 48 18 26))))),
    (0x10000000000080, .force 4 8 (.force 33 49 (.force 2 3 (.force 42 62 (.force 32 47 (.fork 34 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000421403_200000002200268 : Winning 26 0x2000421403 0x200000002200268 :=
  nodePacked 41 2 false
    [(0xfdedddddfd9de914, .force 7 52 (.fork 33 45 49)),
    (0x10000000000080, .force 4 8 (.fork 33 45 49)),
    (0x2200200000000, .force 4 8 (.force 52 7 (.force 36 20 (.force 48 24 (.force 56 60 (.fork 26 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000421403_200000022200260 : Winning 26 0x2000421403 0x200000022200260 :=
  nodePacked 41 2 false
    [(0xfdeddddddd9de91c, .force 7 52 (.fork 33 45 49)),
    (0x12200200000080, .force 4 8 (.fork 3 2 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000428448_262100a0 : Winning 26 0x2000428448 0x262100a0 :=
  nodePacked 31 0 false
    [(0xffffffdf509c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 38 54 (.force 39 36 (.force 63 47 (.force 23 43 (.fork 27 19 51)))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080428448_272100a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080428448_2e2100a0,
     True.intro⟩

public theorem win_2000428448_272000a0 : Winning 26 0x2000428448 0x272000a0 :=
  nodePacked 27 0 false
    [(0xffffffdf509c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 38 54 (.fork 39 36 51))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008428448_272100a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008428448_a72000a0,
     True.intro⟩

public theorem win_2000428448_2e2000a0 : Winning 26 0x2000428448 0x2e2000a0 :=
  nodePacked 24 0 false
    [(0xff3eff0f501c6917, .force 38 54 (.force 36 39 (.fork 12 9 48))),
    (0xc100d000801200, .force 41 60 (.force 33 45 (.force 1 49 (.fork 2 0 14))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428448_2e2100a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428448_ae2000a0,
     True.intro⟩

public theorem win_2000428448_a62000a0 : Winning 26 0x2000428448 0xa62000a0 :=
  nodePacked 16 0 false
    [(0xffffffdf009c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 18 19 (.force 33 48 (.fork 41 45 60)))]
    [24, 27, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_a72000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_ae2000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_b62000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438448_e62000a0,
     True.intro⟩

public theorem win_2000438408_a7200020 : Winning 26 0x2000438408 0xa7200020 :=
  nodePacked 27 0 false
    [(0xffefffdf009c7357, .fork 7 11 52),
    (0x10000000000880, .force 19 18 (.fork 51 35 39))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008438408_b7200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008438408_e7200020,
     True.intro⟩

public theorem win_2000438408_ae200020 : Winning 26 0x2000438408 0xae200020 :=
  nodePacked 24 0 false
    [(0xffefffdf40047357, .force 28 20 (.fork 7 11 52)),
    (0x10000000900880, .force 19 18 (.force 35 51 (.force 41 60 (.force 33 45 (.force 1 49 (.force 0 2 (.fork 32 34 48)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438408_ae280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438408_be200020,
     True.intro⟩

public theorem win_2000438408_b6200020 : Winning 26 0x2000438408 0xb6200020 :=
  nodePacked 30 0 false
    [(0xffefffdf009c7357, .fork 7 11 52),
    (0x10000000000880, .fork 60 41 45)]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a119400_84ec0020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a119400_c4e80020,
     True.intro⟩

public theorem win_2000438408_e6200020 : Winning 26 0x2000438408 0xe6200020 :=
  nodePacked 28 0 false
    [(0xffefffdf009c7357, .fork 7 11 52),
    (0x10000008000880, .force 24 20 (.force 41 60 (.force 33 45 (.fork 18 19 48))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002199400_8ce40020,
     True.intro⟩

end TicTacToe.Qubic
