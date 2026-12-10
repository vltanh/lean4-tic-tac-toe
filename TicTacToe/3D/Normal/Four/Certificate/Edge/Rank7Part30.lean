module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6007400200_2001021008201000 : Winning 26 0x6007400200 0x2001021008201000 :=
  nodePacked 1 0 false
    [(0xdffcfd8ff09fcddd, .fork 13 5 49),
    (0x2020, .force 6 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x2000000000000, .force 5 13 (.force 6 54 (.fork 7 4 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400400_4040018001018 : Winning 26 0x6007400400 0x4040018001018 :=
  nodePacked 9 0 false
    [(0x1, .force 8 11 (.force 36 39 (.force 40 56 (.force 44 32 (.fork 41 35 57))))),
    (0xecfbe99fe0bfe0e6, .force 41 57 (.fork 11 8 56)),
    (0x300020000000800, .force 13 49 (.force 5 1 (.fork 15 0 48)))]
    [8, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400600_4040018001118,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400600_4140018001018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400600_1004040018001018,
     True.intro⟩

public theorem win_6007400400_4040018001048 : Winning 26 0x6007400400 0x4040018001048 :=
  nodePacked 9 0 false
    [(0xecfbe99fe0bfe0b7, .force 41 57 (.fork 11 8 56)),
    (0x300020000000900, .force 13 49 (.force 5 1 (.fork 15 0 48)))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400600_4140018001048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400600_1004040018001048,
     True.intro⟩

public theorem win_6007400400_4140018001008 : Winning 26 0x6007400400 0x4140018001008 :=
  nodePacked 60 0 false
    [(0xeff0cb9da0bb69b7, .force 15 48 (.fork 30 18 45)),
    (0xb200240048200, .force 6 54 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_24006428200_201000010240888,
     True.intro⟩

public theorem win_6007400400_1004040018001008 : Winning 26 0x6007400400 0x1004040018001008 :=
  nodePacked 44 0 false
    [(0xeef36000e0b760b7, .force 36 39 (.force 40 32 (.force 41 35 (.fork 56 8 11)))),
    (0x100001000000100, .force 13 49 (.force 41 35 (.force 9 57 (.force 5 1 (.fork 15 0 48))))),
    (0x8b8f00080a00, .force 6 54 (.force 7 52 (.force 5 4 (.fork 15 0 48)))),
    (0x8000000008000, .force 7 52 (.force 39 36 (.force 55 23 (.force 4 21 (.fork 6 5 54)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22806440400_108040040081208,
     True.intro⟩

public theorem win_600b001100_b00800400c000 : Winning 26 0x600b001100 0xb00800400c000 :=
  nodePacked 50 0 false
    [(0x400420200011, .force 40 56 (.force 42 59 (.force 32 47 (.force 44 36 (.fork 41 35 43))))),
    (0x7770bb1bd0df2eee, .force 0 4 (.force 42 59 (.force 46 34 (.fork 63 21 29)))),
    (0x8880040000000000, .force 0 4 (.force 40 56 (.force 60 20 (.force 44 28 (.force 41 35 (.force 3 22 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014060004_22784000 : Winning 26 0x6014060004 0x22784000 :=
  nodePacked 23 0 false
    [(0x200b00000000800b, .force 34 50 (.force 36 39 (.force 42 46 (.force 10 58 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))),
    (0xdff0fd99c9013ff0, .force 34 50 (.force 0 51 (.force 3 1 (.fork 48 15 33)))),
    (0x4020600000000, .force 15 48 (.force 39 36 (.force 51 27 (.force 55 7 (.force 63 59 (.force 47 31 (.fork 43 3 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014060004_22e84000 : Winning 26 0x6014060004 0x22e84000 :=
  nodePacked 20 0 false
    [(0xfffeff0f40000ffb, .force 24 16 (.force 48 15 (.fork 36 12 39))),
    (0x9001013000, .force 34 50 (.force 0 51 (.force 3 1 (.fork 48 15 33)))),
    (0x1000000008000, .force 34 50 (.force 36 39 (.force 4 52 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 44 40 41)))))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014160004_2ae84000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014160004_a2e84000,
     True.intro⟩

public theorem win_6014120004_2ae80000 : Winning 26 0x6014120004 0x2ae80000 :=
  nodePacked 31 0 false
    [(0xfff6ff0f40046ffb, .force 24 16 (.force 48 15 (.fork 36 12 39))),
    (0x8009001011000, .force 14 50 (.force 10 6 (.force 42 58 (.force 47 32 (.fork 15 48 63))))),
    (0x1000000008000, .force 50 14 (.force 34 18 (.force 42 46 (.force 32 47 (.force 33 35 (.force 1 49 (.fork 0 3 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014120004_a2e80000 : Winning 26 0x6014120004 0xa2e80000 :=
  nodePacked 27 0 false
    [(0xff7eff0f40046f7b, .force 24 16 (.force 36 39 (.fork 48 12 15))),
    (0x81000001011080, .force 39 36 (.force 50 14 (.force 34 18 (.fork 51 0 15)))),
    (0x9000008000, .force 16 24 (.force 50 14 (.force 34 18 (.force 42 46 (.force 0 51 (.fork 32 47 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200014_4080040002480100 : Winning 26 0x6014200014 0x4080040002480100 :=
  nodePacked 59 0 false
    [(0x46c8a0a2006eeeb, .force 16 31 (.force 20 24 (.fork 36 39 52))),
    (0xb3137195c9911000, .force 14 50 (.force 6 10 (.fork 5 53 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200014_4880040002480000 : Winning 26 0x6014200014 0x4880040002480000 :=
  nodePacked 8 0 false
    [(0x8001, .force 16 31 (.force 20 24 (.fork 36 39 52))),
    (0x1000000001000, .force 14 50 (.force 6 10 (.fork 5 53 7))),
    (0x8a8ba8870eea, .force 12 0 (.force 14 50 (.fork 15 13 48))),
    (0x3776711441106000, .force 0 12 (.force 16 31 (.fork 48 32 15)))]
    [51, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014200114_4888040002480000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_6014200114_4888040002480000,
     True.intro⟩

public theorem win_6014200300_a00070002010000 : Winning 26 0x6014200300 0xa00070002010000 :=
  nodePacked 43 0 false
    [(0x1000100008001, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xf0def09ee9de70de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x20000000000c20, .force 15 48 (.force 14 50 (.force 12 13 (.fork 4 0 55))))]
    [56, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16082400c00_d000e0004080000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16082400c00_7000e0004080000,
     True.intro⟩

public theorem win_6014200300_a000e0002010000 : Winning 26 0x6014200300 0xa000e0002010000 :=
  nodePacked 40 0 false
    [(0x9098809808900091, .force 11 10 (.force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48))))),
    (0x60677007e14ee46e, .force 4 55 (.force 36 39 (.force 0 12 (.fork 20 52 60)))),
    (0x400000000001000, .force 56 24 (.force 53 5 (.force 55 4 (.force 48 15 (.fork 52 54 60)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14306200004_4be2000000000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14306200004_4ae2800000000,
     True.intro⟩

public theorem win_6014200300_b00060002010000 : Winning 26 0x6014200300 0xb00060002010000 :=
  nodePacked 58 0 false
    [(0x70def09fe9de7cdf, .force 48 15 (.fork 53 5 63)),
    (0x21000000008020, .force 4 55 (.force 14 50 (.force 10 11 (.force 6 2 (.fork 12 0 3))))),
    (0x8000000000000000, .force 10 11 (.force 5 53 (.fork 15 0 48)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1600c200104_8000e0002004a00,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1600c200104_a000e0002004800,
     True.intro⟩

public theorem win_6014200300_e00060002010000 : Winning 26 0x6014200300 0xe00060002010000 :=
  nodePacked 56 0 false
    [(0xf0f6f00fe0de6cff, .force 36 39 (.force 48 15 (.fork 24 12 40))),
    (0x8009001001000, .force 15 48 (.force 10 11 (.fork 5 0 53))),
    (0x1080008008000, .force 40 24 (.force 4 55 (.force 36 39 (.force 0 12 (.fork 20 52 60)))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14906200004_48ea200000000,
     True.intro⟩

public theorem win_6014220004_4000040402480100 : Winning 26 0x6014220004 0x4000040402480100 :=
  nodePacked 59 0 false
    [(0x46500000000c461, .force 16 31 (.force 4 55 (.force 36 39 (.fork 20 24 52)))),
    (0xb39afb9be9953a9a, .force 14 50 (.force 10 6 (.force 5 53 (.fork 15 0 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014220004_4800040402480000 : Winning 26 0x6014220004 0x4800040402480000 :=
  nodePacked 8 0 false
    [(0xb7fefb0b60046efb, .force 16 31 (.force 24 20 (.force 36 39 (.fork 48 12 15)))),
    (0x1009089919000, .force 5 53 (.force 14 50 (.force 6 10 (.fork 4 7 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014220008_20002480221 : Winning 26 0x6014220008 0x20002480221 :=
  nodePacked 57 1 false
    [(0xfd6ffd0f600459c4, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x90009000900010, .force 14 50 (.force 31 16 (.force 30 29 (.force 46 62 (.force 42 34 (.force 32 47 (.force 15 48 (.force 60 45 (.fork 12 13 44))))))))),
    (0x88000400, .force 15 48 (.force 39 36 (.force 55 4 (.fork 7 11 23)))),
    (0x1010000, .force 39 36 (.force 55 4 (.force 7 23 (.fork 15 11 48))))]
    [1, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_2002007110001,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_2002017100001,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_1002002007100001,
     True.intro⟩

public theorem win_6014220008_20002488021 : Winning 26 0x6014220008 0x20002488021 :=
  nodePacked 10 1 false
    [(0x7d6f7d0f600479c6, .force 4 55 (.force 16 31 (.force 20 24 (.fork 36 39 52)))),
    (0x8090809009900010, .force 14 50 (.force 31 16 (.force 30 29 (.force 42 58 (.fork 46 34 62))))),
    (0x10000, .force 4 55 (.force 42 58 (.force 32 47 (.force 34 46 (.force 33 35 (.force 18 48 (.fork 50 2 14))))))),
    (0x80000000, .force 4 55 (.force 14 50 (.force 6 2 (.force 36 39 (.force 20 52 (.force 24 16 (.fork 12 9 48)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220408_20002488221,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220408_200020002488021,
     True.intro⟩

public theorem win_6014220008_20002488201 : Winning 26 0x6014220008 0x20002488201 :=
  nodePacked 57 1 false
    [(0x7d6f7d0f600479c6, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x90000000000400, .force 5 53 (.force 16 31 (.force 36 39 (.force 24 20 (.force 48 12 (.force 33 18 (.force 49 1 (.fork 50 14 51)))))))),
    (0x89010000, .force 39 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 59 51 (.force 58 56 (.fork 53 5 48))))))),
    (0x1000100000, .force 4 55 (.force 5 53 (.force 6 7 (.force 14 50 (.force 10 2 (.force 42 58 (.force 31 16 (.force 30 29 (.fork 46 34 62))))))))),
    (0x800000, .force 4 55 (.force 5 53 (.force 6 7 (.force 39 36 (.force 14 50 (.force 10 2 (.force 42 58 (.force 32 47 (.force 31 16 (.force 30 29 (.fork 46 34 62))))))))))),
    (0x8000800000000000, .force 4 55 (.force 36 39 (.force 20 52 (.fork 16 24 31))))]
    [4, 5, 39] (by decide +kernel)
    ⟨moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008722000_1002002007800011),
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_1002002007100001,
     moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008722000_1042002007800001),
     True.intro⟩

public theorem win_6014220008_1020002480011 : Winning 26 0x6014220008 0x1020002480011 :=
  nodePacked 12 1 false
    [(0x8420000000000062, .force 14 50 (.force 15 13 (.force 60 44 (.force 30 45 (.fork 31 16 29))))),
    (0x7bdafd9ee9940d84, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50)))),
    (0x2000, .force 14 50 (.force 16 31 (.force 20 24 (.force 36 39 (.force 44 60 (.force 32 40 (.force 42 47 (.force 10 58 (.fork 6 2 9))))))))),
    (0xc000, .force 5 53 (.force 9 6 (.force 1 13 (.force 16 31 (.force 20 24 (.force 33 49 (.force 36 39 (.force 44 60 (.force 32 40 (.force 34 35 (.fork 42 46 47))))))))))),
    (0x100000000, .force 16 31 (.force 5 53 (.force 9 6 (.force 13 1 (.fork 14 15 50))))),
    (0x4000000000000, .force 5 53 (.force 9 6 (.force 13 1 (.force 15 14 (.force 60 44 (.force 30 45 (.fork 31 16 29)))))))]
    [9, 16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_1020002480211,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_1020002490011,
     True.intro⟩

public theorem win_6014220008_1020002480201 : Winning 26 0x6014220008 0x1020002480201 :=
  nodePacked 57 1 false
    [(0xfd6efd0f6004fde6, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x1000100000, .force 4 55 (.force 5 53 (.force 14 50 (.force 7 6 (.force 15 11 (.force 12 13 (.force 60 44 (.force 30 45 (.fork 31 16 29))))))))),
    (0x8089800000, .force 53 5 (.force 61 49 (.force 50 14 (.force 55 4 (.force 54 52 (.force 60 51 (.fork 62 58 63)))))))]
    [4, 16, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_2002007000019,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_200200700000b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_2002007000089,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008622000_82002007000009,
     True.intro⟩

public theorem win_6014220008_1020002490001 : Winning 26 0x6014220008 0x1020002490001 :=
  nodePacked 32 1 false
    [(0x356e7106e804ec62, .force 39 36 (.force 47 42 (.force 43 35 (.force 55 4 (.fork 23 7 63))))),
    (0x8000000000000004, .force 36 39 (.force 42 47 (.force 50 14 (.force 53 5 (.force 55 4 (.force 54 52 (.fork 58 10 62))))))),
    (0x80000000000090, .force 14 50 (.force 36 39 (.force 42 47 (.force 10 58 (.force 6 2 (.force 44 40 (.fork 12 9 60))))))),
    (0x810089801901100, .force 4 55 (.force 14 50 (.force 42 47 (.force 10 58 (.force 6 2 (.fork 5 7 53)))))),
    (0x4000840000000000, .force 4 55 (.force 5 53 (.force 7 6 (.force 14 50 (.force 15 11 (.force 12 13 (.force 36 39 (.fork 44 40 60))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114220008_1020002490201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114220008_201020002490001,
     True.intro⟩

public theorem win_6014220008_1020082480001 : Winning 26 0x6014220008 0x1020082480001 :=
  nodePacked 12 1 false
    [(0x790efd9e6114ed06, .force 4 55 (.force 5 53 (.fork 6 7 9))),
    (0x6d0000000000090, .force 9 6 (.force 14 50 (.force 13 15 (.fork 5 1 53)))),
    (0x8020000000000060, .force 14 50 (.force 15 13 (.force 7 11 (.force 39 36 (.fork 55 4 23)))))]
    [9, 16, 23, 27, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_1020082480201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_1020082490001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_1020082c80001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_102008a480001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014221008_1020182480001,
     True.intro⟩

public theorem win_6014220008_11020002480001 : Winning 26 0x6014220008 0x11020002480001 :=
  nodePacked 42 1 false
    [(0xacea399a0994bdf6, .force 31 16 (.force 32 47 (.force 30 29 (.force 46 34 (.fork 14 50 62))))),
    (0x4004000400004000, .force 31 16 (.force 32 47 (.force 5 53 (.force 30 29 (.force 36 39 (.force 44 40 (.force 60 12 (.force 15 45 (.force 7 11 (.fork 4 6 55)))))))))),
    (0x4000e0010000, .force 32 47 (.force 4 55 (.force 10 58 (.force 14 50 (.force 6 2 (.fork 5 7 53)))))),
    (0x800100000000, .force 16 31 (.force 4 55 (.force 10 58 (.force 14 50 (.force 6 2 (.fork 5 7 53))))))]
    [9, 56, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_26082440001_88040004210408,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_26082440001_888040004210008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_26082440001_488040004210008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_26082440001_8088040004210008,
     True.intro⟩

public theorem win_6014220008_81020002480001 : Winning 26 0x6014220008 0x81020002480001 :=
  nodePacked 42 1 false
    [(0xbd7a399a0994bdf6, .force 31 16 (.force 32 47 (.force 30 29 (.force 46 34 (.fork 14 50 62))))),
    (0x4004000000004000, .force 31 16 (.force 32 47 (.force 29 30 (.force 36 39 (.force 46 34 (.force 12 63 (.fork 44 40 60))))))),
    (0x4000e0010000, .force 32 47 (.force 10 58 (.force 14 50 (.force 6 2 (.force 36 39 (.force 44 40 (.fork 12 9 60))))))),
    (0x800100000000, .force 16 31 (.force 10 58 (.force 14 50 (.force 6 2 (.force 9 12 (.force 20 24 (.force 36 39 (.force 4 52 (.fork 5 7 53))))))))),
    (0x400000000, .force 10 58 (.force 14 50 (.force 16 31 (.force 20 24 (.force 32 47 (.force 36 39 (.force 44 40 (.force 12 60 (.fork 6 2 9)))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_26082440001_18040004210408,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_26082440001_418040004210008,
     True.intro⟩

public theorem win_6014220008_200020002480021 : Winning 26 0x6014220008 0x200020002480021 :=
  nodePacked 9 1 false
    [(0xfdfafd9fe9950906, .force 12 6 (.force 14 50 (.fork 15 13 48))),
    (0x490, .force 15 48 (.force 14 50 (.fork 12 6 13))),
    (0x5000000007040, .force 4 55 (.force 16 31 (.force 20 24 (.fork 36 39 52))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220208_200020002488021,
     True.intro⟩

public theorem win_6014220008_200020002488001 : Winning 26 0x6014220008 0x200020002488001 :=
  nodePacked 9 1 false
    [(0xdd0dfd9fe9956d06, .force 5 53 (.force 4 55 (.fork 6 7 12))),
    (0x20f2000000000090, .force 12 6 (.force 36 39 (.force 24 48 (.fork 16 20 31)))),
    (0x1040, .force 4 55 (.force 16 31 (.force 20 24 (.fork 36 39 52))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220208_200020002488021,
     True.intro⟩

public theorem win_6014220008_201020002480001 : Winning 26 0x6014220008 0x201020002480001 :=
  nodePacked 9 1 false
    [(0xfd6efd0f6004fde6, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x90009089900010, .force 12 6 (.force 14 50 (.force 13 15 (.fork 5 1 53))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220208_201020002490001,
     True.intro⟩

public theorem win_6014220100_800040402480004 : Winning 26 0x6014220100 0x800040402480004 :=
  nodePacked 62 0 false
    [(0x339afb9be9953a9b, .force 50 14 (.force 53 5 (.force 58 54 (.fork 48 15 63)))),
    (0x846100000000c460, .force 36 39 (.force 16 31 (.force 20 24 (.fork 4 52 55))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym131 (by decide +kernel) (by decide +kernel) win_2410c402100_80284a802000000,
     True.intro⟩

public theorem win_6014220100_4800040402480000 : Winning 26 0x6014220100 0x4800040402480000 :=
  nodePacked 2 0 false
    [(0xb7fefb0b60046efb, .force 16 31 (.force 24 20 (.force 36 39 (.fork 48 12 15)))),
    (0x1009089919000, .force 5 53 (.force 14 50 (.force 6 10 (.fork 4 7 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014840004_27a4000 : Winning 26 0x6014840004 0x27a4000 :=
  nodePacked 29 0 false
    [(0xeffacd90c9010773, .force 34 50 (.force 48 15 (.force 33 3 (.force 35 32 (.fork 41 44 45))))),
    (0x1004320f00002808, .force 31 30 (.force 39 36 (.force 55 7 (.force 15 48 (.force 63 47 (.fork 51 27 59)))))),
    (0x1000000009080, .force 34 50 (.force 36 39 (.force 42 46 (.force 10 58 (.force 32 47 (.force 35 33 (.fork 44 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014840004_22784000 : Winning 26 0x6014840004 0x22784000 :=
  nodePacked 17 0 false
    [(0x200b00000000800b, .force 34 50 (.force 36 39 (.force 42 46 (.force 10 58 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))),
    (0xdff0fd99c9013ff0, .force 34 50 (.force 0 51 (.force 3 1 (.fork 48 15 33)))),
    (0x4020600000000, .force 15 48 (.force 39 36 (.force 51 27 (.force 55 7 (.force 63 59 (.force 47 31 (.fork 43 3 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6016200200_20120800081008 : Winning 26 0x6016200200 0x20120800081008 :=
  nodePacked 51 0 false
    [(0xefd7ed970990edf7, .force 31 16 (.fork 29 17 30)),
    (0xe0070000, .force 50 14 (.fork 49 13 48))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006086400400_40840100218001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006086400400_8040840100018001,
     True.intro⟩

public theorem win_6016200200_28120800081000 : Winning 26 0x6016200200 0x28120800081000 :=
  nodePacked 3 0 false
    [(0xffd7ed976046edf7, .force 16 31 (.fork 24 20 27)),
    (0x89910000, .force 17 29 (.force 49 13 (.force 33 1 (.fork 48 15 18))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6016200200_1002120800401000 : Winning 26 0x6016200200 0x1002120800401000 :=
  nodePacked 3 0 false
    [(0xeffded97099cedf7, .force 31 16 (.fork 29 17 30)),
    (0xe0030000, .force 4 55 (.force 5 53 (.force 7 6 (.fork 15 11 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601c100004_82ea0000 : Winning 26 0x601c100004 0x82ea0000 :=
  nodePacked 29 0 false
    [(0xfff6ff0f41007ffb, .force 15 48 (.fork 39 36 51)),
    (0x1000000008000, .force 14 50 (.force 10 6 (.force 42 58 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 12 60 63))))))),
    (0x8009000040000, .force 16 24 (.force 14 50 (.force 10 6 (.force 42 58 (.force 34 46 (.force 32 47 (.fork 48 0 15)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_603c100004_82eb0000,
     True.intro⟩

public theorem win_601c100004_a2e80000 : Winning 26 0x601c100004 0xa2e80000 :=
  nodePacked 17 0 false
    [(0xff7eff0f40046f7b, .force 24 16 (.force 36 39 (.fork 48 12 15))),
    (0x81000001011080, .force 39 36 (.force 50 14 (.force 34 18 (.fork 51 0 15)))),
    (0x9000008000, .force 16 24 (.force 50 14 (.force 34 18 (.force 42 46 (.force 0 51 (.fork 32 47 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6020019100_87202010 : Winning 26 0x6020019100 0x87202010 :=
  nodePacked 27 0 false
    [(0xfff7ff0f50de4eef, .fork 39 36 51),
    (0x8009000000000, .force 46 63 (.force 42 34 (.force 32 47 (.force 0 48 (.force 10 5 (.force 9 11 (.force 6 3 (.force 2 14 (.fork 22 54 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6020019100_8e202010 : Winning 26 0x6020019100 0x8e202010 :=
  nodePacked 24 0 false
    [(0xfffeff0f50564eef, .fork 36 39 48),
    (0x1009000000000, .force 46 63 (.force 42 34 (.force 47 32 (.force 44 45 (.fork 28 20 60)))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6021019100_8e282010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6021019100_8ea02010,
     True.intro⟩

public theorem win_6022218000_9000000004023010 : Winning 26 0x6022218000 0x9000000004023010 :=
  nodePacked 42 0 false
    [(0x421000000000421, .force 8 59 (.force 34 46 (.force 36 39 (.force 32 47 (.force 35 33 (.fork 44 40 41)))))),
    (0xbde6b9ec9dc4ace, .force 5 53 (.force 0 10 (.fork 32 47 48))),
    (0x800100000000, .force 5 53 (.force 0 10 (.force 39 36 (.force 27 51 (.force 59 8 (.force 11 43 (.force 7 3 (.force 23 55 (.fork 22 20 52)))))))))]
    [8, 28, 44, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_800800000140e800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_800800008140a800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_800880000140a800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_880800000140a800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_808800000140a800,
     True.intro⟩

public theorem win_6022218000_9000000004023080 : Winning 26 0x6022218000 0x9000000004023080 :=
  nodePacked 28 0 false
    [(0xfffff9fc8044f7f, .force 22 19 (.fork 20 23 24)),
    (0x480000, .force 36 39 (.force 20 24 (.fork 4 52 55))),
    (0x1900000, .force 5 53 (.force 0 10 (.force 19 22 (.force 30 31 (.force 39 36 (.force 48 32 (.force 51 27 (.force 3 35 (.force 1 2 (.force 33 18 (.fork 41 45 61)))))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6032218000_b000000004023080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6032218000_d000000004023080,
     True.intro⟩

public theorem win_6022218000_9000000014023000 : Winning 26 0x6022218000 0x9000000014023000 :=
  nodePacked 44 0 false
    [(0x421000000000421, .force 41 35 (.force 45 33 (.force 47 46 (.force 36 39 (.fork 32 40 42))))),
    (0xbdeee0ec9dc4bde, .force 5 53 (.force 36 39 (.force 32 40 (.fork 0 10 48)))),
    (0x19100000000, .force 4 55 (.force 5 53 (.force 0 10 (.force 7 6 (.force 3 11 (.force 41 35 (.fork 1 2 61)))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22800e18000_8088000004180088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22800e18000_8808000004180088,
     True.intro⟩

public theorem win_6022218000_9000100004023000 : Winning 26 0x6022218000 0x9000100004023000 :=
  nodePacked 28 0 false
    [(0xfffef9fc8044fff, .force 22 19 (.fork 20 23 24)),
    (0xc80000, .force 36 39 (.force 20 24 (.fork 4 52 55))),
    (0x1100000, .force 5 53 (.force 22 19 (.force 6 54 (.fork 7 4 52))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6032218000_b000100004023000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6032218000_d000100004023000,
     True.intro⟩

public theorem win_6022218000_9010000004023000 : Winning 26 0x6022218000 0x9010000004023000 :=
  nodePacked 48 0 false
    [(0xfceef9ec9dc4bde, .force 0 32 (.fork 5 10 53)),
    (0x20000000000420, .force 32 0 (.force 42 47 (.force 34 46 (.force 36 39 (.force 35 33 (.fork 44 40 41))))))]
    [0, 28, 32, 44, 61, 62] (by decide +kernel)
    ⟨moveForcesPacked 39 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 51 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100410602d001_c063000212200)),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1004102029001_8063200010200,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1004102029001_8063020010200,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1004102029001_8263000010200,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1004102029001_8073000010200,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1004102029001_80e3000010200,
     True.intro⟩

public theorem win_6022218000_9080000004023000 : Winning 26 0x6022218000 0x9080000004023000 :=
  nodePacked 42 0 false
    [(0x471000000000531, .force 34 46 (.force 36 39 (.force 32 47 (.force 35 33 (.fork 44 40 41))))),
    (0x30e6b9ec9dc4ace, .force 59 8 (.force 5 53 (.force 32 47 (.fork 0 10 48)))),
    (0x800100000000, .force 5 53 (.force 10 0 (.force 39 36 (.force 8 59 (.force 51 27 (.force 11 9 (.force 7 3 (.force 6 4 (.fork 22 52 54)))))))))]
    [28, 44, 59, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_800a000081408800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_800a800001408800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_800e000001408800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_880a000001408800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2601e000008_808a000001408800,
     True.intro⟩

public theorem win_6022218000_b000000004023000 : Winning 26 0x6022218000 0xb000000004023000 :=
  nodePacked 62 0 false
    [(0x606ef0fc8044f6f, .force 4 55 (.force 36 39 (.force 20 52 (.force 28 24 (.fork 22 19 23))))),
    (0x141000001080000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))),
    (0x9000900000, .force 5 53 (.force 4 55 (.force 7 6 (.force 3 11 (.force 0 10 (.force 2 1 (.fork 22 42 52))))))),
    (0x400000, .force 5 53 (.force 4 55 (.force 6 7 (.force 10 0 (.force 14 2 (.force 30 46 (.force 28 31 (.force 20 24 (.fork 36 39 52))))))))),
    (0x808000000000000, .force 39 36 (.force 53 5 (.force 55 4 (.force 7 23 (.fork 52 22 54))))),
    (0x20000000000000, .force 55 4 (.force 39 36 (.force 23 7 (.force 27 51 (.force 31 19 (.force 28 30 (.fork 20 22 24)))))))]
    [4, 7, 28, 44, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402819001_8000105700400,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402819001_8000105700200,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402819001_8000105740000,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402819001_8000145700000,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402819001_8000105700040,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402819001_8000105700020,
     True.intro⟩

public theorem win_6022218000_d000000004023000 : Winning 26 0x6022218000 0xd000000004023000 :=
  nodePacked 61 0 false
    [(0xddded9dc9dc4ddd, .force 53 5 (.force 57 49 (.fork 41 1 9))),
    (0x202020200000222, .force 4 55 (.force 36 39 (.force 20 52 (.force 28 24 (.fork 22 19 23))))),
    (0x20000000000000, .force 36 39 (.force 41 1 (.force 44 35 (.force 32 40 (.force 47 42 (.fork 45 33 46))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402119001_8000105e40000,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402119001_8000145e00000,
     True.intro⟩

public theorem win_6022a00001_b000008000122000 : Winning 26 0x6022a00001 0xb000008000122000 :=
  nodePacked 62 1 false
    [(0x777ff1fdd4dceee, .force 4 55 (.fork 12 8 51)),
    (0x888000000001110, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 2 22 (.force 3 1 (.force 34 46 (.fork 33 18 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6022a00001_d000008000122000 : Winning 26 0x6022a00001 0xd000008000122000 :=
  nodePacked 61 1 false
    [(0x777ff1fdd4dceee, .force 4 55 (.fork 12 8 51)),
    (0x888000000001110, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60240c0004_12724000 : Winning 26 0x60240c0004 0x12724000 :=
  nodePacked 23 0 false
    [(0xfff6ff0f40003ffb, .force 15 48 (.force 27 31 (.fork 39 36 51))),
    (0x9000000008000, .force 36 39 (.force 34 50 (.force 42 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))),
    (0x9088000000, .force 48 15 (.force 50 34 (.force 51 49 (.fork 3 33 35))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60248c0004_12734000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60248c0004_13724000,
     True.intro⟩

public theorem win_60240c0004_12e24000 : Winning 26 0x60240c0004 0x12e24000 :=
  nodePacked 20 0 false
    [(0xfff0ff91c9010ff1, .force 48 15 (.force 50 34 (.force 51 49 (.fork 3 33 35)))),
    (0xb00000000b00a, .force 36 39 (.force 34 50 (.force 42 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))),
    (0x4000e00000000, .force 36 39 (.force 4 52 (.force 48 15 (.force 12 24 (.force 0 8 (.force 32 16 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200104_4800440002404000 : Winning 26 0x6024200104 0x4800440002404000 :=
  nodePacked 30 0 false
    [(0xb7ffbb9f0996befb, .fork 31 16 28),
    (0x80010000, .force 5 53 (.force 4 55 (.force 0 12 (.fork 15 10 48)))),
    (0x80000, .force 28 31 (.force 5 53 (.force 15 48 (.force 0 10 (.fork 4 12 55)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6062400802_2100220084202000,
     True.intro⟩

public theorem win_6024200104_4800440002480000 : Winning 26 0x6024200104 0x4800440002480000 :=
  nodePacked 28 0 false
    [(0xb7ffbb9f0996befb, .fork 31 16 30),
    (0x4000, .force 30 31 (.force 4 55 (.force 12 0 (.force 36 39 (.fork 48 15 24))))),
    (0xc0010000, .force 14 50 (.force 4 55 (.force 5 53 (.fork 6 7 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200104_4800440012400000 : Winning 26 0x6024200104 0x4800440012400000 :=
  nodePacked 19 0 false
    [(0xb31bbb9fc997ba0b, .force 14 50 (.force 6 10 (.force 5 53 (.fork 4 7 55)))),
    (0x4e40000000004f0, .force 31 16 (.force 15 48 (.force 27 23 (.fork 39 36 51))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024280104_4800440012404000,
     True.intro⟩

public theorem win_6024218000_10010c3000001 : Winning 26 0x6024218000 0x10010c3000001 :=
  nodePacked 12 1 false
    [(0xfffaff8f18de0ffe, .fork 14 13 50),
    (0x4000000006000, .force 53 5 (.force 55 4 (.force 52 54 (.force 7 22 (.force 3 11 (.force 23 39 (.fork 63 43 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024280004_4000440012400100 : Winning 26 0x6024280004 0x4000440012400100 :=
  nodePacked 59 0 false
    [(0x465000000008461, .force 39 36 (.force 31 16 (.force 23 27 (.fork 55 4 7)))),
    (0xb39abb9fc9973a9a, .force 14 50 (.force 5 53 (.force 10 6 (.fork 15 0 48))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_2410c402100_80284a802000000,
     True.intro⟩

public theorem win_6024280004_4000440012404000 : Winning 26 0x6024280004 0x4000440012404000 :=
  nodePacked 30 0 false
    [(0xb77fbb0f0006be6b, .force 31 16 (.force 23 27 (.force 39 36 (.fork 55 4 7)))),
    (0x80009089910090, .force 15 48 (.force 45 60 (.force 61 13 (.fork 41 1 33))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6062410002_2000220084202800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6062410002_2100220084202000,
     True.intro⟩

public theorem win_6024280004_4800440012400000 : Winning 26 0x6024280004 0x4800440012400000 :=
  nodePacked 8 0 false
    [(0xb31bbb9fc997ba0b, .force 14 50 (.force 6 10 (.force 5 53 (.fork 4 7 55)))),
    (0x4e40000000004f0, .force 31 16 (.force 15 48 (.force 27 23 (.fork 39 36 51))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024280104_4800440012404000,
     True.intro⟩

public theorem win_6024280100_800440012400004 : Winning 26 0x6024280100 0x800440012400004 :=
  nodePacked 62 0 false
    [(0x339abb9fc9973a9b, .force 50 14 (.force 58 54 (.force 53 5 (.fork 48 15 63)))),
    (0x846500000000c460, .force 31 16 (.force 55 4 (.force 39 36 (.fork 23 7 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024280100_4800440012400000 : Winning 26 0x6024280100 0x4800440012400000 :=
  nodePacked 2 0 false
    [(0xb31bbb9fc997ba0b, .force 14 50 (.force 6 10 (.force 5 53 (.fork 4 7 55)))),
    (0x4e40000000004f0, .force 31 16 (.force 15 48 (.force 27 23 (.fork 39 36 51))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024280104_4800440012404000,
     True.intro⟩

public theorem win_6024400802_40222000d : Winning 26 0x6024400802 0x40222000d :=
  nodePacked 51 4 false
    [(0x7ff0fb9bd99d33b0, .force 50 14 (.fork 48 15 49)),
    (0x6000000004440, .force 18 30 (.force 39 36 (.fork 15 27 48))),
    (0x1000000008000, .force 54 6 (.force 57 60 (.force 56 41 (.force 58 59 (.fork 50 14 62)))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080421800_8000c40022208000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080421800_8000c00022208001,
     True.intro⟩

public theorem win_6024400802_4000222000d : Winning 26 0x6024400802 0x4000222000d :=
  nodePacked 63 4 false
    [(0x66e6f99bd99d7250, .force 52 7 (.force 48 15 (.fork 56 41 60))),
    (0x11110200000084a0, .force 46 12 (.force 14 50 (.fork 30 18 62)))]
    [8, 34, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080420801_8800840022208000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080420801_8000c40022208000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080420801_8000840022209000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080420801_8000840022208100,
     True.intro⟩

end TicTacToe.Qubic
