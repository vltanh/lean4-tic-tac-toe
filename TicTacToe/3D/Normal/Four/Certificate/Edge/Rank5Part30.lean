module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100401009_400040040010400 : Winning 28 0x100401009 0x400040040010400 :=
  nodePacked 26 1 false
    [(0xebffe8eeaaaeebf6, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011100000, .force 2 1 (.force 6 9 (.force 8 4 (.force 38 54 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_410040000040400 : Winning 28 0x100401009 0x410040000040400 :=
  nodePacked 26 1 false
    [(0xebefe0eeebabebf6, .force 60 41 (.force 44 28 (.fork 40 20 36))),
    (0x10001b1010100000, .force 6 9 (.force 38 54 (.force 48 16 (.force 15 37 (.fork 14 13 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_800040000010104 : Winning 28 0x100401009 0x800040000010104 :=
  nodePacked 25 1 false
    [(0xe5fff9fefdbeecb2, .force 41 60 (.fork 9 6 57)),
    (0x1200020000000240, .force 19 28 (.fork 51 35 38))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_801040000000104 : Winning 28 0x100401009 0x801040000000104 :=
  nodePacked 25 1 false
    [(0xe7fee9feedb7eef2, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 6 9 (.fork 38 51 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_1000044000010004 : Winning 28 0x100401009 0x1000044000010004 :=
  nodePacked 34 1 false
    [(0xeff7fbb0ffb4eff2, .force 35 33 (.fork 51 17 19)),
    (0x80000000a0000, .force 4 8 (.force 6 9 (.force 7 5 (.force 33 35 (.force 52 37 (.force 36 20 (.fork 48 18 24))))))),
    (0x200000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 51 17 (.force 19 35 (.force 25 28 (.force 52 37 (.force 36 20 (.force 24 48 (.force 27 26 (.fork 15 11 39)))))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_1000044800010004,
     True.intro⟩

public theorem win_100401009_1040040000010004 : Winning 28 0x100401009 0x1040040000010004 :=
  nodePacked 51 1 false
    [(0xefb7fbf0ffb0eff2, .force 35 19 (.fork 34 17 33)),
    (0xe000e0000, .force 4 8 (.force 6 9 (.force 7 5 (.force 52 37 (.force 20 36 (.force 21 23 (.fork 38 25 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_1040040000010040 : Winning 28 0x100401009 0x1040040000010040 :=
  nodePacked 51 1 false
    [(0xefb7fbb6edb6efb6, .force 19 35 (.fork 25 28 38)),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 25 38 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))),
    (0x4012000000, .force 35 19 (.fork 34 17 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040100c_111001000100 : Winning 28 0x10040100c 0x111001000100 :=
  nodePacked 56 0 false
    [(0x1011020010110003, .force 42 62 (.force 6 9 (.force 38 54 (.force 34 46 (.force 50 18 (.fork 14 10 26)))))),
    (0xeeeeeceeeeaeeef0, .force 0 1 (.force 48 16 (.fork 60 41 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040100c_100111000000100 : Winning 28 0x10040100c 0x100111000000100 :=
  nodePacked 24 0 false
    [(0xecb3ee2ef0bf20b3, .force 6 9 (.force 38 54 (.force 25 51 (.force 26 27 (.fork 14 10 50))))),
    (0x124c00c00e00ce40, .force 0 1 (.force 42 62 (.force 37 47 (.force 16 48 (.force 52 7 (.force 20 28 (.fork 21 23 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040100c_100111001000000 : Winning 28 0x10040100c 0x100111001000000 :=
  nodePacked 8 0 false
    [(0x13, .force 9 6 (.force 42 62 (.force 25 59 (.fork 41 57 60)))),
    (0xfeffeeeefebfeee0, .fork 0 1 4)]
    [] (by decide +kernel)
    True.intro

public theorem win_10040100c_1000111000000001 : Winning 28 0x10040100c 0x1000111000000001 :=
  nodePacked 20 1 false
    [(0xadb7a8a0fda7edb2, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 34 33 (.fork 42 46 62)))))),
    (0x240, .force 23 21 (.force 42 62 (.force 63 43 (.force 46 29 (.force 34 38 (.force 18 50 (.fork 33 35 48))))))),
    (0x248024e02080000, .force 21 23 (.force 6 9 (.force 42 62 (.force 37 47 (.force 5 53 (.fork 7 4 52)))))),
    (0x4000440000000000, .force 6 9 (.force 14 10 (.force 15 13 (.force 21 23 (.force 38 54 (.force 4 55 (.fork 7 5 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401048_846000000200 : Winning 28 0x100401048 0x846000000200 :=
  nodePacked 36 0 false
    [(0xefff208aefbfedb7, .force 44 40 (.fork 60 28 41)),
    (0x80010000000, .force 48 24 (.force 40 44 (.force 0 16 (.force 20 60 (.fork 4 8 52))))),
    (0x1000130000000000, .force 48 24 (.force 0 16 (.force 2 1 (.force 10 14 (.force 5 15 (.fork 4 7 8))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_302001208_872000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_302001208_8e2000000040,
     True.intro⟩

public theorem win_100408009_4000210050 : Winning 28 0x100408009 0x4000210050 :=
  nodePacked 55 1 false
    [(0x6010862000000006, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))),
    (0x9f6f799e7b9e7720, .force 7 11 (.force 2 1 (.force 42 62 (.fork 37 47 52)))),
    (0x880, .force 5 10 (.force 41 60 (.force 2 1 (.force 42 62 (.force 43 40 (.force 63 23 (.fork 47 31 37)))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a200041_100000100120a,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a200041_100100120a,
     True.intro⟩

public theorem win_100408009_4004210040 : Winning 28 0x100408009 0x4004210040 :=
  nodePacked 31 1 false
    [(0x7b6b3b9a7b9e3326, .force 47 63 (.force 37 42 (.fork 7 11 52))),
    (0x10002000000880, .force 2 1 (.force 62 42 (.force 63 47 (.fork 60 41 61)))),
    (0x8400c40400000400, .force 60 41 (.force 30 45 (.force 28 29 (.force 40 20 (.fork 44 12 36)))))]
    [4, 14, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408009_4004210050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408009_4004214040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408009_4004004210040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408009_80004004210040,
     True.intro⟩

public theorem win_100408009_4080210040 : Winning 28 0x100408009 0x4080210040 :=
  nodePacked 26 1 false
    [(0xee7ffdbe7b9e7726, .force 41 60 (.fork 11 7 56)),
    (0x1100020000000880, .force 18 30 (.fork 48 33 37))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_4080210050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104408009_80004080210040,
     True.intro⟩

public theorem win_100408009_40000070004 : Winning 28 0x100408009 0x40000070004 :=
  nodePacked 19 1 false
    [(0xefebe8eaeca06fe2, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25)))),
    (0x1010131013101010, .force 11 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100488009_40400070004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100488009_4040000070004,
     True.intro⟩

public theorem win_100408009_400000b0004 : Winning 28 0x100408009 0x400000b0004 :=
  nodePacked 18 1 false
    [(0xfffefbdcbbb07ff2, .force 26 30 (.fork 48 33 37)),
    (0x1002244000000, .force 10 5 (.force 11 7 (.force 9 8 (.force 60 41 (.force 40 20 (.force 44 36 (.fork 12 6 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_400000d0004 : Winning 28 0x100408009 0x400000d0004 :=
  nodePacked 17 1 false
    [(0xefe7d9d0ffb07772, .force 34 51 (.force 7 11 (.force 33 35 (.force 37 52 (.fork 41 45 60))))),
    (0x880, .force 5 10 (.force 41 60 (.force 34 51 (.force 33 35 (.force 37 45 (.force 21 53 (.fork 1 49 61))))))),
    (0x8000a00000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41))))))),
    (0x1010222000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 34 51 (.fork 33 35 49)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100428009_404000d0004,
     True.intro⟩

public theorem win_100408009_40002010104 : Winning 28 0x100408009 0x40002010104 :=
  nodePacked 59 1 false
    [(0xe6eed9dcf9ba7072, .force 41 60 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26))))),
    (0x200040880, .force 60 41 (.force 40 20 (.force 44 36 (.force 45 30 (.force 47 46 (.force 63 31 (.force 51 55 (.force 39 27 (.fork 35 19 43))))))))),
    (0x1111202004000600, .force 11 7 (.force 27 43 (.force 51 39 (.force 35 19 (.fork 34 17 33))))),
    (0x20000000000, .force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.force 60 45 (.force 40 20 (.force 36 44 (.force 38 39 (.force 6 54 (.fork 5 4 10))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_40400050004 : Winning 28 0x100408009 0x40400050004 :=
  nodePacked 50 1 false
    [(0xfbaabb9afbb03002, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 26 14 (.fork 37 48 52)))))),
    (0x1000000000010, .force 7 11 (.force 5 10 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0x40000004004fe0, .force 60 41 (.force 40 20 (.force 30 45 (.force 44 36 (.force 28 12 (.force 31 29 (.force 63 47 (.force 23 43 (.fork 19 25 27))))))))),
    (0x410002000000000, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 38 54 (.force 26 14 (.fork 41 56 60)))))))]
    [17, 19, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a240001_80000110b0000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a240001_80000011b0000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a240001_80000010b0008,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a240001_80008010b0000,
     True.intro⟩

public theorem win_100408009_70200000004 : Winning 28 0x100408009 0x70200000004 :=
  nodePacked 43 1 false
    [(0xfeeed0dcfbbe7772, .force 7 11 (.force 37 52 (.fork 48 16 26))),
    (0x880, .force 5 10 (.force 23 63 (.force 21 20 (.force 37 53 (.fork 48 16 26))))),
    (0x111000004010000, .force 23 63 (.force 11 7 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2018009008_47402000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2018009008_47042000,
     True.intro⟩

public theorem win_100408009_1004000200050 : Winning 28 0x100408009 0x1004000200050 :=
  nodePacked 55 1 false
    [(0x6010862000000006, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))),
    (0x9f6e799eff9f7720, .force 7 11 (.force 2 1 (.force 42 62 (.fork 37 47 52)))),
    (0x880, .force 5 10 (.force 41 60 (.force 2 1 (.force 42 62 (.force 43 40 (.force 63 23 (.fork 47 31 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_1004000200210 : Winning 28 0x100408009 0x1004000200210 :=
  nodePacked 55 1 false
    [(0x6010862000002026, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))),
    (0x9f6e799eff9f5540, .force 2 1 (.force 42 62 (.force 37 47 (.fork 7 11 52)))),
    (0x880, .force 41 60 (.force 2 1 (.force 42 62 (.force 43 40 (.force 63 23 (.fork 47 31 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_1004000200410 : Winning 28 0x100408009 0x1004000200410 :=
  nodePacked 55 1 false
    [(0x6010862000000006, .force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))),
    (0x9f6e799eff9f7360, .force 2 1 (.force 42 62 (.force 37 47 (.fork 7 11 52)))),
    (0x880, .force 41 60 (.force 2 1 (.force 42 62 (.force 43 40 (.force 63 23 (.fork 47 31 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_1006000000042 : Winning 28 0x100408009 0x1006000000042 :=
  nodePacked 39 2 false
    [(0xfff4ff10f7b57fb4, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0xa000e080a0000, .force 7 11 (.force 23 55 (.force 21 20 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_1006000000084 : Winning 28 0x100408009 0x1006000000084 :=
  nodePacked 39 1 false
    [(0xfff6ff10f7b57f72, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0x400020000, .force 60 41 (.force 20 40 (.force 23 21 (.force 43 63 (.force 35 47 (.fork 51 19 27)))))),
    (0x8000208080000, .force 60 41 (.force 45 30 (.force 40 20 (.force 44 36 (.force 47 46 (.force 43 35 (.fork 63 23 31)))))))]
    [35] (by decide +kernel)
    ⟨moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_6102441000_9001404000041),
     True.intro⟩

public theorem win_100408009_1007000000040 : Winning 28 0x100408009 0x1007000000040 :=
  nodePacked 39 1 false
    [(0xfff6ff00f6b56fb6, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0x8000e080a0000, .force 7 11 (.force 23 55 (.force 21 20 (.fork 63 42 43))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800201009_800e000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800201009_800e008000020,
     True.intro⟩

public theorem win_100408009_1007000000080 : Winning 28 0x100408009 0x1007000000080 :=
  nodePacked 39 1 false
    [(0xfff6ff00f6b56f76, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0x8000e080a0000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800201009_800e000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800201009_800e008000010,
     True.intro⟩

public theorem win_100408009_100e000000040 : Winning 28 0x100408009 0x100e000000040 :=
  nodePacked 36 1 false
    [(0xeffeec06ffaf7fb6, .force 40 44 (.fork 60 20 41)),
    (0x1000000000100000, .force 2 1 (.force 40 44 (.force 42 62 (.force 63 21 (.fork 43 23 41))))),
    (0x110800000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 40 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_100e000000080 : Winning 28 0x100408009 0x100e000000080 :=
  nodePacked 36 1 false
    [(0xef7eec06ff2f7f76, .force 40 44 (.fork 60 20 41)),
    (0x1000000000100000, .force 2 1 (.force 40 44 (.force 42 62 (.force 63 21 (.fork 43 23 41))))),
    (0x110800000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x20000000000, .force 2 1 (.force 10 5 (.force 44 40 (.force 42 62 (.force 26 58 (.force 30 18 (.force 45 60 (.force 47 46 (.fork 63 21 31)))))))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_302009001_1222020002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_302009001_2001222000002000,
     True.intro⟩

public theorem win_100408009_1040002000104 : Winning 28 0x100408009 0x1040002000104 :=
  nodePacked 59 1 false
    [(0xf776f070f5357672, .force 11 7 (.force 27 43 (.force 51 39 (.force 35 19 (.fork 34 17 33))))),
    (0x88088e088a0880, .force 10 5 (.force 60 41 (.force 40 20 (.force 44 36 (.force 12 28 (.force 45 30 (.force 46 47 (.force 13 14 (.fork 29 61 63))))))))),
    (0x10000000000, .force 41 60 (.force 11 7 (.force 27 43 (.force 51 39 (.force 35 19 (.fork 34 17 33))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_5024400008_9000402000001040,
     True.intro⟩

public theorem win_100408009_1044400000004 : Winning 28 0x100408009 0x1044400000004 :=
  nodePacked 46 1 false
    [(0xeffa08a2bfab7ff2, .force 60 41 (.force 40 20 (.force 45 30 (.fork 44 36 47)))),
    (0x10000100000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 13 1 (.force 41 60 (.force 25 57 (.fork 37 49 52)))))))),
    (0xb01840000000, .force 5 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 37 52 (.force 21 53 (.force 20 23 (.force 25 49 (.force 28 19 (.force 24 16 (.force 40 60 (.force 56 8 (.force 44 36 (.force 45 47 (.fork 29 17 61))))))))))))))))]
    [18, 50, 60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000189008_8008000e00080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000189008_88000000e00080,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000189048_9000000e00280),
     True.intro⟩

public theorem win_100408009_1444000000004 : Winning 28 0x100408009 0x1444000000004 :=
  nodePacked 34 1 false
    [(0xfff6bbb0ffb57ff2, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 5 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_4040000050004 : Winning 28 0x100408009 0x4040000050004 :=
  nodePacked 34 1 false
    [(0xfff3fbf0ffb07ff2, .force 35 33 (.fork 51 17 19)),
    (0x80000, .force 17 51 (.force 7 11 (.force 33 35 (.force 37 52 (.fork 41 45 60))))),
    (0x8000a00000000, .force 5 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500408009_4040000070004,
     True.intro⟩

public theorem win_100408009_80004000210040 : Winning 28 0x100408009 0x80004000210040 :=
  nodePacked 4 1 false
    [(0xff57ff9e799e6006, .force 8 12 (.force 10 5 (.fork 11 7 9))),
    (0x28002002000ea0, .force 12 8 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x1100, .force 2 1 (.force 7 11 (.force 42 62 (.fork 37 47 52))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100408019_80004004210040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100408019_80004080210040,
     True.intro⟩

public theorem win_100408009_81004000200040 : Winning 28 0x100408009 0x81004000200040 :=
  nodePacked 4 1 false
    [(0xff5eff1eff1f6006, .force 10 5 (.force 11 7 (.fork 8 9 12))),
    (0x2000a000800ea0, .force 12 8 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x1100, .force 2 1 (.force 7 11 (.force 42 62 (.fork 37 47 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_81004000200200 : Winning 28 0x100408009 0x81004000200200 :=
  nodePacked 4 1 false
    [(0xff7effbeff9f7006, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 60 41 (.force 40 20 (.force 44 36 (.fork 12 8 28)))),
    (0x100, .force 2 1 (.force 42 62 (.force 37 47 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_81004000200400 : Winning 28 0x100408009 0x81004000200400 :=
  nodePacked 4 1 false
    [(0xff5eff9eff9f6006, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x20000000001360, .force 2 1 (.force 42 62 (.force 37 47 (.fork 7 11 52)))),
    (0x2000000080, .force 12 8 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x800, .force 60 41 (.force 40 20 (.force 44 36 (.fork 12 8 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_800040000010104 : Winning 28 0x100408009 0x800040000010104 :=
  nodePacked 25 1 false
    [(0xe7ffe8eeeda06ef2, .force 28 19 (.force 60 41 (.force 40 20 (.fork 44 12 36)))),
    (0x1000020000001000, .force 7 11 (.force 19 28 (.force 51 35 (.force 27 39 (.force 37 52 (.fork 26 24 48)))))),
    (0x1110101e0000, .force 5 10 (.force 41 60 (.force 9 57 (.force 13 1 (.fork 12 6 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_800040002010004 : Winning 28 0x100408009 0x800040002010004 :=
  nodePacked 8 1 false
    [(0xf7fffbfefdbe7052, .force 10 5 (.fork 11 7 9)),
    (0xca0, .force 12 4 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x200, .force 7 11 (.force 4 12 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_801040002000004 : Winning 28 0x100408009 0x801040002000004 :=
  nodePacked 8 1 false
    [(0xf7fefbfefdbf7052, .force 10 5 (.fork 11 7 9)),
    (0xca0, .force 12 4 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x200, .force 5 10 (.force 7 11 (.fork 4 6 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408009_8001006000000040 : Winning 28 0x100408009 0x8001006000000040 :=
  nodePacked 39 1 false
    [(0x7bd6ff10f7b57fb6, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0x80004080a0000, .force 7 11 (.force 60 41 (.force 20 40 (.fork 23 21 55)))),
    (0xa00000000, .force 1 2 (.force 7 11 (.force 23 55 (.force 21 20 (.fork 41 60 61)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800201009_1048006000000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800201009_1208006000000020,
     True.intro⟩

public theorem win_10040800a_842000000084 : Winning 28 0x10040800a 0x842000000084 :=
  nodePacked 12 0 false
    [(0xffff7bdeffbf0911, .force 13 14 (.fork 9 5 6)),
    (0x6660, .force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040800a_842000000804 : Winning 28 0x10040800a 0x842000000804 :=
  nodePacked 51 0 false
    [(0xfff03b90ffb077f1, .force 35 19 (.force 33 34 (.force 49 17 (.fork 48 18 50)))),
    (0x7404e000f0000, .force 39 27 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 7 (.fork 63 43 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040800a_862000000004 : Winning 28 0x10040800a 0x862000000004 :=
  nodePacked 43 0 false
    [(0x8000000080200001, .force 11 7 (.force 27 59 (.force 51 39 (.force 35 19 (.force 33 34 (.force 49 17 (.fork 48 18 50))))))),
    (0x77f7510475177670, .force 11 7 (.force 23 63 (.force 27 59 (.force 51 39 (.fork 19 31 35))))),
    (0x800001002000100, .force 7 11 (.force 23 63 (.force 39 55 (.force 51 27 (.force 35 19 (.force 33 34 (.force 49 17 (.fork 48 18 50)))))))),
    (0x8000008080000, .force 7 11 (.force 23 63 (.force 21 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 12 9 (.force 14 13 (.force 26 50 (.force 16 31 (.force 18 30 (.fork 48 0 33)))))))))))),
    (0xc800000000, .force 11 7 (.force 23 63 (.force 21 20 (.force 27 59 (.force 31 19 (.force 26 16 (.force 18 30 (.force 33 48 (.force 17 49 (.fork 25 24 29))))))))))]
    [7, 11, 23, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_201800c008_6482080,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_201800c008_6482800,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_201800c008_8006482000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_201800c008_46482000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_201800c008_64c2000,
     True.intro⟩

public theorem win_10040800a_1000842000000004 : Winning 28 0x10040800a 0x1000842000000004 :=
  nodePacked 0 4 false
    [(0xeff47350ffb07ff0, .force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0xb088e000f0000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408048_842000200001 : Winning 28 0x100408048 0x842000200001 :=
  nodePacked 63 1 false
    [(0x6d97699aed956d96, .force 38 54 (.force 12 9 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x2001200, .force 54 38 (.force 43 23 (.force 11 7 (.force 59 27 (.force 60 41 (.fork 51 55 57)))))),
    (0x2481044100a0000, .force 60 41 (.force 45 30 (.force 61 62 (.force 29 13 (.fork 12 9 46))))),
    (0x1000020000000000, .force 38 54 (.force 43 23 (.force 11 7 (.force 59 27 (.force 12 9 (.fork 51 25 55))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206401100_1101020000040008,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206401100_1011020000040008,
     True.intro⟩

public theorem win_100408048_842004000400 : Winning 28 0x100408048 0x842004000400 :=
  nodePacked 58 0 false
    [(0xe9b70996e9b769b7, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))),
    (0x200, .force 54 38 (.force 60 41 (.force 57 51 (.force 56 59 (.force 48 52 (.force 63 53 (.fork 62 50 61))))))),
    (0x200002001000, .force 38 54 (.force 7 11 (.force 4 5 (.force 41 60 (.force 44 35 (.force 36 40 (.force 20 52 (.fork 21 23 55)))))))),
    (0x8000010080000, .force 54 38 (.force 11 7 (.force 60 41 (.force 12 9 (.force 62 50 (.force 14 13 (.fork 30 45 46))))))),
    (0x200400800000000, .force 38 54 (.force 60 41 (.force 12 9 (.force 25 51 (.fork 28 19 44))))),
    (0x1040104000000000, .force 7 11 (.force 5 4 (.force 9 12 (.force 1 13 (.force 0 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x20000000000, .force 38 54 (.force 12 9 (.force 13 14 (.force 25 51 (.force 28 19 (.force 60 44 (.force 45 30 (.force 29 61 (.force 21 17 (.force 23 20 (.fork 63 43 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408048_9000000030001 : Winning 28 0x100408048 0x9000000030001 :=
  nodePacked 34 1 false
    [(0x240104000000002, .force 7 11 (.force 37 52 (.force 33 35 (.fork 41 45 60)))),
    (0xedb0edb0ffb07fb4, .force 38 54 (.force 35 33 (.fork 41 44 60))),
    (0x1000020a00000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 42 62 (.fork 38 46 54)))))]
    [18, 19, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206001102_2000222000202000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206001102_2000222020200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206001102_2020222000200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206001102_2000222000200020,
     True.intro⟩

public theorem win_100408048_9000400010001 : Winning 28 0x100408048 0x9000400010001 :=
  nodePacked 17 1 false
    [(0x4000840000007706, .force 7 11 (.force 4 5 (.force 38 54 (.force 21 55 (.force 52 37 (.fork 20 23 36)))))),
    (0xbfe07bdaffbc0010, .force 12 9 (.force 14 13 (.force 2 10 (.force 42 62 (.force 37 47 (.fork 7 11 52)))))),
    (0x100020000008a0, .force 12 9 (.force 13 14 (.force 60 41 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100428048_b000400010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100428048_d000400010001,
     True.intro⟩

public theorem win_100408048_b000000010001 : Winning 28 0x100408048 0xb000000010001 :=
  nodePacked 50 1 false
    [(0xedb0ffbafbbc0db6, .force 38 54 (.force 12 9 (.fork 14 13 26))),
    (0x200000004007200, .force 7 11 (.force 37 52 (.force 42 47 (.force 62 2 (.fork 54 38 58))))),
    (0x1040004000000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 42 62 (.force 37 47 (.fork 7 11 52))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206001120_2020222000200000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_206001120_20222000200002,
     True.intro⟩

public theorem win_100408048_d000000010001 : Winning 28 0x100408048 0xd000000010001 :=
  nodePacked 49 1 false
    [(0xffe0ff9af9bc0036, .force 7 11 (.force 12 9 (.force 13 14 (.fork 37 25 52)))),
    (0x10000004000d80, .force 12 9 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 13 14 37))))),
    (0x2007200, .force 38 54 (.force 7 11 (.force 4 5 (.force 55 21 (.force 39 23 (.fork 37 36 52)))))),
    (0x6000000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 62 42 (.force 60 41 (.fork 30 45 46))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2048200003_17440000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2048200003_74c0000,
     True.intro⟩

public theorem win_100408048_400842000000400 : Winning 28 0x100408048 0x400842000000400 :=
  nodePacked 26 0 false
    [(0xebff59debbbb7bb7, .force 30 18 (.fork 60 41 45)),
    (0x1000220040040000, .force 12 9 (.force 38 54 (.fork 14 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100408048_8000842000000001 : Winning 28 0x100408048 0x8000842000000001 :=
  nodePacked 21 1 false
    [(0x7f3f7b9eff9f7706, .force 7 11 (.force 4 5 (.fork 38 54 55))),
    (0xc00040000008b0, .force 12 9 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100409001_40000b00020 : Winning 28 0x100409001 0x40000b00020 :=
  nodePacked 37 1 false
    [(0xfffefbdefb0e6fde, .fork 48 16 26),
    (0x1000004010000, .force 4 8 (.force 13 14 (.force 7 52 (.force 3 11 (.force 9 6 (.force 25 49 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040a008_842000001080 : Winning 28 0x10040a008 0x842000001080 :=
  nodePacked 0 1 false
    [(0x226, .force 48 16 (.force 18 33 (.force 30 26 (.fork 60 41 45)))),
    (0xffff7bdeffbf4950, .force 1 2 (.fork 5 9 10)),
    (0x400, .force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040a008_842000004080 : Winning 28 0x10040a008 0x842000004080 :=
  nodePacked 0 1 false
    [(0x666, .force 60 41 (.force 40 20 (.force 36 44 (.force 48 16 (.force 24 12 (.fork 56 8 52)))))),
    (0xffff7bdeffbf1910, .force 1 2 (.fork 5 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_100418008_1842080000000 : Winning 28 0x100418008 0x1842080000000 :=
  nodePacked 12 0 false
    [(0x6da7, .force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))),
    (0xfffe7bde7fbe0010, .force 13 14 (.force 9 6 (.force 5 1 (.force 11 7 (.fork 10 0 8))))),
    (0x240, .force 60 41 (.force 28 44 (.force 24 20 (.force 25 19 (.force 27 26 (.fork 51 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100601001_820002010200 : Winning 28 0x100601001 0x820002010200 :=
  nodePacked 57 1 false
    [(0xedef0ca6fd0eecee, .force 20 23 (.force 40 60 (.force 36 44 (.fork 4 8 52)))),
    (0x4000000110, .force 42 63 (.force 20 23 (.force 60 40 (.force 2 62 (.force 3 1 (.force 51 54 (.force 35 19 (.fork 34 17 33)))))))),
    (0x10311800900000, .force 4 8 (.force 38 55 (.force 54 6 (.force 51 60 (.force 34 17 (.fork 42 46 63)))))),
    (0x1000400000000000, .force 20 23 (.force 4 8 (.force 52 36 (.force 37 7 (.force 53 5 (.fork 55 38 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100601001_200820002010000 : Winning 28 0x100601001 0x200820002010000 :=
  nodePacked 9 1 false
    [(0xc00004000000004e, .force 20 23 (.force 40 60 (.force 36 44 (.fork 4 8 52)))),
    (0x3dff79fefd9eedb0, .force 3 6 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100601010_842080008000 : Winning 28 0x100601010 0x842080008000 :=
  nodePacked 63 0 false
    [(0x7f760b9e599d6fef, .force 38 55 (.force 29 46 (.fork 25 17 51))),
    (0x88704022020000, .force 20 23 (.force 36 52 (.force 48 24 (.fork 0 8 16))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_204209020_1001000040440008,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_204209020_1020040440008,
     True.intro⟩

public theorem win_100601010_1842000008000 : Winning 28 0x100601010 0x1842000008000 :=
  nodePacked 26 0 false
    [(0x9110711000900101, .force 31 16 (.force 30 18 (.force 28 29 (.force 38 55 (.fork 25 19 51))))),
    (0x6eee0ace7b0f6eee, .force 20 23 (.force 36 52 (.force 40 44 (.fork 0 8 60))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104601010_1842080008000,
     True.intro⟩

public theorem win_100809001_40000700004 : Winning 28 0x100809001 0x40000700004 :=
  nodePacked 62 1 false
    [(0xc10002004000ffa, .force 14 13 (.force 30 46 (.force 60 45 (.force 44 28 (.force 36 40 (.fork 48 16 24)))))),
    (0x2000, .force 48 16 (.force 26 37 (.force 24 36 (.force 25 27 (.force 38 51 (.force 14 50 (.force 30 46 (.force 60 45 (.force 44 28 (.force 41 35 (.fork 56 11 52))))))))))),
    (0x4000, .force 48 16 (.force 26 37 (.force 24 36 (.force 27 25 (.force 39 51 (.force 7 55 (.force 3 11 (.force 5 10 (.fork 6 4 9))))))))),
    (0xb3effbdef90f0000, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2201604000_800100100000b000,
     True.intro⟩

public theorem win_100809001_40000700020 : Winning 28 0x100809001 0x40000700020 :=
  nodePacked 37 1 false
    [(0xbffefbdefb0e6fda, .fork 48 16 26),
    (0x10000, .force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.fork 48 24 26))))),
    (0x4000000, .force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.fork 48 16 24))))),
    (0x1000000000000, .force 13 14 (.force 25 49 (.force 51 38 (.force 34 17 (.force 27 39 (.force 19 31 (.fork 35 3 33)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_280209001_222004000820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_280209001_100222004000020,
     True.intro⟩

end TicTacToe.Qubic
