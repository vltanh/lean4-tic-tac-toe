module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002622000_300002000000b : Winning 27 0x2002622000 0x300002000000b :=
  nodePacked 2 4 false
    [(0xeff0fedc4000dff0, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))),
    (0x1009d880000, .force 5 53 (.force 7 52 (.force 6 4 (.force 14 10 (.force 12 15 (.fork 38 51 54)))))),
    (0x1000000000100000, .force 19 28 (.force 52 7 (.force 53 5 (.force 54 55 (.force 62 42 (.force 50 58 (.fork 18 16 34)))))))]
    [16, 18, 32, 33, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_300002001000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_300002004000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_300012000000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_300022000000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_700002000000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_b00002000000b,
     True.intro⟩

public theorem win_2002622000_3000020010003 : Winning 27 0x2002622000 0x3000020010003 :=
  nodePacked 32 2 false
    [(0x60, .force 42 47 (.force 7 52 (.force 23 20 (.force 55 39 (.force 59 8 (.force 51 63 (.fork 38 4 12))))))),
    (0xff00ff8edd0c5b00, .force 53 5 (.force 20 23 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x60000000008400, .force 20 23 (.force 28 19 (.force 52 7 (.force 36 4 (.force 44 40 (.force 12 60 (.fork 38 39 51))))))),
    (0x1000900000, .force 52 7 (.force 53 5 (.force 42 47 (.force 55 54 (.force 59 8 (.force 51 63 (.fork 38 4 12))))))),
    (0x4000000000, .force 42 47 (.force 8 59 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.force 56 24 (.force 41 43 (.force 9 57 (.fork 11 10 26))))))))))]
    [2, 3, 4, 7, 50, 51, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002780100_110811011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002780100_1000010811011,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_24004e10800_10000008018808c),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002780100_2000010811011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002780100_100010811011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002780100_1000000010811011,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_24004e10800_10000008018c088),
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24804644002_201c10004008000c)),
     True.intro⟩

public theorem win_2002622000_3000020800003 : Winning 27 0x2002622000 0x3000020800003 :=
  nodePacked 2 3 false
    [(0x4800ff8edd0c0a08, .force 5 53 (.force 7 52 (.force 6 4 (.force 14 10 (.force 12 15 (.fork 38 51 54)))))),
    (0x2c0001000100570, .force 7 52 (.force 19 28 (.force 16 18 (.force 31 26 (.force 42 62 (.force 47 32 (.force 15 63 (.force 3 11 (.force 12 14 (.fork 51 35 38)))))))))),
    (0x4000009000, .force 42 62 (.force 8 59 (.force 7 52 (.force 5 53 (.force 6 4 (.force 10 14 (.force 19 28 (.force 16 18 (.fork 26 31 58))))))))),
    (0x8000000000004000, .force 42 62 (.force 53 5 (.force 52 7 (.force 32 47 (.force 8 59 (.force 19 28 (.force 16 18 (.force 55 54 (.force 4 38 (.force 36 20 (.force 40 44 (.force 24 56 (.fork 26 27 31))))))))))))),
    (0x2530000000000000, .force 42 62 (.force 19 28 (.force 16 18 (.force 31 26 (.force 47 32 (.force 59 8 (.force 63 15 (.force 51 55 (.force 3 35 (.force 12 38 (.force 9 6 (.fork 41 57 60)))))))))))),
    (0x1000000000000000, .force 42 62 (.force 52 7 (.force 32 47 (.force 8 59 (.force 28 19 (.force 53 5 (.force 55 54 (.force 4 38 (.force 36 20 (.force 40 44 (.force 56 24 (.force 41 43 (.force 11 26 (.fork 9 10 57))))))))))))))]
    [7, 16, 32, 50, 51] (by decide +kernel)
    ⟨moveForcesPacked 42 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24804644002_200c10004010001c)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_3000020810003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_3000120800003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_7000020800003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_b000020800003,
     True.intro⟩

public theorem win_2002622000_3000120000003 : Winning 27 0x2002622000 0x3000120000003 :=
  nodePacked 16 2 false
    [(0xfff0ffdecd90dff0, .fork 19 18 28),
    (0x100c0000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [2, 3, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002632000_3000120000007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002632000_300012000000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002632000_7000120000003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002632000_b000120000003,
     True.intro⟩

public theorem win_2002622000_7000020000003 : Winning 27 0x2002622000 0x7000020000003 :=
  nodePacked 51 2 false
    [(0xeff0fed80100dff0, .force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))),
    (0x10000106dc9c0000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 38 4 12))))]
    [2, 3, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2012e00008_8008800880180000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2012e00008_8008000880188000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2012e00008_8088000880180000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2012e00008_8808000880180000,
     True.intro⟩

public theorem win_2002622000_a000020000007 : Winning 27 0x2002622000 0xa000020000007 :=
  nodePacked 3 4 false
    [(0xfff0ffdb0100dff0, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))),
    (0x4dc9d0000, .force 5 53 (.force 7 52 (.force 15 11 (.force 12 14 (.fork 6 4 9)))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622008_b000020000007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622008_e000020000007,
     True.intro⟩

public theorem win_2002622000_a00002000000b : Winning 27 0x2002622000 0xa00002000000b :=
  nodePacked 2 4 false
    [(0xfff0ffdd0100dff0, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))),
    (0x2dc050000, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x100000, .force 5 53 (.force 7 52 (.force 4 6 (.force 19 28 (.force 16 18 (.force 31 26 (.force 23 27 (.fork 55 38 39)))))))),
    (0x800000, .force 42 62 (.force 7 52 (.force 5 53 (.force 6 4 (.force 10 14 (.force 19 28 (.force 18 16 (.fork 26 30 58))))))))]
    [19, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_a00002008000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_b00002000000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_e00002000000b,
     True.intro⟩

public theorem win_2002622000_a000020800003 : Winning 27 0x2002622000 0xa000020800003 :=
  nodePacked 2 3 false
    [(0xbbb0bb9a08009bb8, .force 19 28 (.force 18 16 (.force 50 34 (.force 62 42 (.force 54 58 (.force 38 6 (.fork 26 14 30))))))),
    (0x4040, .force 19 28 (.force 18 16 (.force 50 34 (.force 52 7 (.force 62 42 (.force 54 58 (.fork 53 5 55))))))),
    (0x400, .force 5 53 (.force 7 52 (.force 6 4 (.force 19 28 (.force 18 16 (.force 30 26 (.force 50 34 (.force 54 38 (.fork 62 42 58))))))))),
    (0x4400444545050000, .force 5 53 (.force 7 52 (.force 6 4 (.force 14 10 (.force 12 15 (.force 3 9 (.force 28 19 (.fork 60 41 44)))))))),
    (0x90080000, .force 5 53 (.force 7 52 (.force 6 4 (.force 10 14 (.force 42 62 (.force 8 59 (.force 9 11 (.force 3 12 (.fork 41 57 60))))))))),
    (0x40000000100000, .force 7 52 (.force 19 28 (.force 16 18 (.force 31 26 (.force 42 62 (.force 47 32 (.force 15 63 (.force 3 11 (.force 12 14 (.force 6 9 (.fork 5 4 53)))))))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_b000020800003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622004_e000020800003,
     True.intro⟩

public theorem win_2002622000_b000020000003 : Winning 27 0x2002622000 0xb000020000003 :=
  nodePacked 50 2 false
    [(0xfff0ffdc0100dff0, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))),
    (0x2dc0c0000, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x100000, .force 52 7 (.force 53 5 (.force 54 55 (.force 62 58 (.force 2 42 (.force 18 34 (.fork 19 16 28)))))))]
    [2, 3, 16, 23, 32] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2812620000_8000120090009,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2812620000_9000020090009,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2812620000_800002009000b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2812620000_28000020090009,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2812620000_800002009000d,
     True.intro⟩

public theorem win_2002622000_e000020000003 : Winning 27 0x2002622000 0xe000020000003 :=
  nodePacked 48 2 false
    [(0xfff0ffdb09905ff0, .force 19 28 (.force 16 18 (.fork 26 15 31))),
    (0x4d40d8000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002781000_1000100110810001,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002781000_1001100010810001,
     True.intro⟩

public theorem win_2002640400_400040804080008 : Winning 27 0x2002640400 0x400040804080008 :=
  nodePacked 51 0 false
    [(0x8021000420028021, .force 7 52 (.force 23 20 (.force 38 12 (.fork 39 36 55)))),
    (0x7bd6fbd3d9917bd6, .force 17 29 (.force 5 53 (.fork 0 15 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640400_408040004080008 : Winning 27 0x2002640400 0x408040004080008 :=
  nodePacked 35 0 false
    [(0xd9d5d9d5d991dbd5, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2202220220022002, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x20, .force 17 29 (.force 49 13 (.force 1 33 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.force 53 54 (.fork 61 41 57))))))))),
    (0x20000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 20 23 (.force 52 7 (.force 36 4 (.force 44 40 (.fork 38 39 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002808011_8000000701020 : Winning 27 0x2002808011 0x8000000701020 :=
  nodePacked 42 1 false
    [(0xfff67bdef90e6fce, .force 32 47 (.fork 48 16 26)),
    (0x800100010000, .force 8 59 (.force 26 48 (.force 10 58 (.force 24 27 (.force 56 40 (.fork 11 9 41)))))),
    (0x1000004000000, .force 59 8 (.force 47 32 (.force 31 63 (.force 27 19 (.force 43 11 (.force 35 39 (.force 41 40 (.force 45 33 (.fork 44 38 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002808011_8000000701400 : Winning 27 0x2002808011 0x8000000701400 :=
  nodePacked 3 1 false
    [(0x7ff6775770076be6, .force 63 43 (.force 31 47 (.force 27 19 (.fork 26 24 48)))),
    (0x800088888d080000, .force 1 2 (.force 7 11 (.force 13 49 (.fork 5 6 9)))),
    (0x1000000000000, .force 11 7 (.force 43 63 (.force 59 27 (.force 42 8 (.force 41 40 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002808201_80000a0000400028 : Winning 27 0x2002808201 0x80000a0000400028 :=
  nodePacked 60 1 false
    [(0x6eeee4ce380a6cc6, .force 40 20 (.force 48 26 (.force 56 52 (.force 32 16 (.force 24 8 (.fork 36 12 44)))))),
    (0x111001181110110, .force 13 49 (.force 45 30 (.force 12 14 (.force 51 38 (.force 17 34 (.fork 29 21 61)))))),
    (0x100000001000, .force 40 20 (.force 48 26 (.force 56 52 (.force 32 16 (.force 42 47 (.fork 8 24 59)))))),
    (0x44240000, .force 13 49 (.force 12 14 (.force 28 44 (.force 4 8 (.force 38 51 (.force 36 39 (.fork 20 40 52)))))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802408011_8124010001080,
     True.intro⟩

public theorem win_2002808201_80000b0000000028 : Winning 27 0x2002808201 0x80000b0000000028 :=
  nodePacked 42 1 false
    [(0x6efe70def93e75d6, .force 48 26 (.fork 32 16 47)),
    (0x101800104010800, .force 13 49 (.force 12 14 (.fork 8 4 59)))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2402401028_8040020220041,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2402401028_8008000020220041,
     True.intro⟩

public theorem win_2002808201_80000e0000000028 : Winning 27 0x2002808201 0x80000e0000000028 :=
  nodePacked 40 1 false
    [(0x6000000111390002, .force 49 13 (.force 48 26 (.force 51 50 (.force 39 27 (.fork 38 12 36))))),
    (0xafef0dee80671d4, .force 48 26 (.force 16 32 (.force 20 60 (.force 22 21 (.fork 28 19 24))))),
    (0x501000004400c00, .force 60 20 (.force 13 49 (.force 12 14 (.force 44 28 (.force 36 32 (.fork 38 39 51))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2180401018_1040004210081,
     True.intro⟩

public theorem win_2002808201_90000a0000000028 : Winning 27 0x2002808201 0x90000a0000000028 :=
  nodePacked 22 1 false
    [(0xffee0df00376dd6, .force 19 28 (.force 27 31 (.fork 26 24 48))),
    (0x1000e8001000, .force 48 26 (.force 16 32 (.force 20 21 (.fork 28 19 24)))),
    (0x1000015080000, .force 13 49 (.force 12 14 (.force 4 8 (.force 20 21 (.fork 52 7 36)))))]
    [40, 42, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c08201_90000b0000000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c08201_90000e0000000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c08201_b0000a0000000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c08201_d0000a0000000028,
     True.intro⟩

public theorem win_2002808201_b000080000000028 : Winning 27 0x2002808201 0xb000080000000028 :=
  nodePacked 62 1 false
    [(0x48200620060006, .force 13 49 (.force 12 14 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 8 4 59)))))),
    (0xdb0d599d9791dd0, .force 41 57 (.force 49 13 (.force 48 26 (.force 51 50 (.force 17 34 (.fork 33 1 45)))))),
    (0x206004000006000, .force 26 48 (.force 27 24 (.force 19 31 (.force 22 28 (.force 42 2 (.force 8 59 (.fork 10 11 58))))))),
    (0x4000000, .force 13 49 (.force 12 14 (.force 38 51 (.force 39 36 (.force 55 7 (.fork 4 8 21)))))),
    (0x1000000000000, .force 13 49 (.force 12 14 (.force 51 38 (.force 27 39 (.force 19 31 (.force 22 28 (.force 42 2 (.fork 8 4 59))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1024480000028_8000840200008401,
     True.intro⟩

public theorem win_2002808201_d000080000000028 : Winning 27 0x2002808201 0xd000080000000028 :=
  nodePacked 61 1 false
    [(0xdddf5dffd3f5dd6, .force 49 13 (.fork 57 41 53)),
    (0x202000000002000, .force 26 48 (.force 27 24 (.force 51 39 (.force 17 34 (.force 21 29 (.fork 31 16 19)))))),
    (0x20000000400000, .force 41 57 (.force 13 49 (.fork 45 29 33)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2080401418_400040004210081,
     True.intro⟩

public theorem win_2002808201_e000080000000028 : Winning 27 0x2002808201 0xe000080000000028 :=
  nodePacked 60 1 false
    [(0xeeef4dff90f7506, .force 48 26 (.force 52 56 (.force 22 7 (.fork 20 21 40)))),
    (0x1110300047008d0, .force 13 49 (.force 12 14 (.force 28 44 (.force 30 45 (.force 31 29 (.force 27 19 (.fork 51 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002809100_8800c000000090 : Winning 27 0x2002809100 0x8800c000000090 :=
  nodePacked 21 0 false
    [(0x7775ff1ffd5f0e0f, .fork 13 14 49),
    (0x2000000006040, .force 5 53 (.force 0 10 (.fork 42 59 63))),
    (0x8000000000000000, .force 59 42 (.fork 13 14 49))]
    [5, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002a09100_8800c0000000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002a09100_88800c000000090,
     True.intro⟩

public theorem win_2002809100_88800c000000080 : Winning 27 0x2002809100 0x88800c000000080 :=
  nodePacked 63 0 false
    [(0x7775ff1ffd5f0e6f, .fork 13 14 49),
    (0x2000000206000, .force 4 0 (.force 31 47 (.force 27 19 (.fork 26 24 48))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5084401008_800800b880000,
     True.intro⟩

public theorem win_2002809400_4710020 : Winning 27 0x2002809400 0x4710020 :=
  nodePacked 31 0 false
    [(0xfffdffdf280a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 27 19 (.fork 51 38 39))]
    [18, 24, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082809400_4750020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082809400_5710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082809400_14710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082809400_44710020,
     True.intro⟩

public theorem win_2002809400_4740020 : Winning 27 0x2002809400 0x4740020 :=
  nodePacked 30 0 false
    [(0xfffdffdf390a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 45 60 (.force 41 33 (.force 9 57 (.force 11 8 (.fork 3 6 7)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2028408408_7230020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2028408408_87220020,
     True.intro⟩

public theorem win_2002809400_44700020 : Winning 27 0x2002809400 0x44700020 :=
  nodePacked 18 0 false
    [(0xfffdffdf390a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 38 51 (.force 36 39 (.force 48 24 (.force 3 33 (.force 9 6 (.fork 11 7 8))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002849400_44710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002849400_c4700020,
     True.intro⟩

public theorem win_2002809400_84700020 : Winning 27 0x2002809400 0x84700020 :=
  nodePacked 16 0 false
    [(0xfffdffdf390a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 38 51 (.force 36 39 (.force 48 24 (.force 32 0 (.force 42 47 (.force 34 46 (.force 35 33 (.fork 44 40 41))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002819400_84740020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002819400_c4700020,
     True.intro⟩

public theorem win_2002c00048_200040002000b0 : Winning 27 0x2002c00048 0x200040002000b0 :=
  nodePacked 55 0 false
    [(0xed5ffd9ffd1fed07, .force 41 60 (.fork 9 12 57)),
    (0x1200020000001200, .force 19 28 (.force 63 43 (.fork 51 35 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c08001_8041000280008 : Winning 27 0x2002c08001 0x8041000280008 :=
  nodePacked 35 1 false
    [(0xfbe5fbc7f9170002, .force 5 10 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 13 14 49))))),
    (0x100000000059d4, .force 5 10 (.force 13 49 (.force 9 1 (.force 41 57 (.force 33 45 (.force 32 34 (.fork 48 16 26))))))),
    (0x2000000002220, .force 48 26 (.force 16 32 (.force 52 7 (.force 60 56 (.force 45 30 (.force 41 33 (.force 20 40 (.force 44 38 (.fork 28 12 24))))))))),
    (0x400000004000400, .force 7 52 (.force 13 49 (.force 12 14 (.force 4 8 (.force 6 5 (.force 38 54 (.force 44 41 (.force 60 28 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c08002_24008200018 : Winning 27 0x2002c08002 0x24008200018 :=
  nodePacked 55 0 false
    [(0xff6fed17f51f7f65, .fork 7 39 52),
    (0x10008000000080, .force 19 28 (.force 49 13 (.force 17 33 (.force 26 48 (.fork 18 16 30)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400038_8000400420c200,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400038_84004004208200,
     True.intro⟩

public theorem win_2002c08002_24008202008 : Winning 27 0x2002c08002 0x24008202008 :=
  nodePacked 63 0 false
    [(0x7f766d9501135fe5, .force 31 47 (.force 26 48 (.force 28 19 (.fork 30 18 29)))),
    (0x1000274040000, .force 7 52 (.force 55 39 (.force 59 51 (.force 42 8 (.fork 47 31 32))))),
    (0x8000000080000, .force 47 31 (.force 7 52 (.force 26 48 (.force 42 32 (.force 62 2 (.force 60 61 (.fork 30 18 45))))))),
    (0x800080000000, .force 7 52 (.force 55 39 (.force 59 51 (.force 42 8 (.force 62 2 (.force 60 61 (.force 26 48 (.fork 30 18 45))))))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400029_80004004288200,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400029_400428c200,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400029_4004004288200,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400029_4004288210,
     True.intro⟩

public theorem win_2002c08002_24808200008 : Winning 27 0x2002c08002 0x24808200008 :=
  nodePacked 44 0 false
    [(0xff7ced9501105fe5, .force 19 28 (.force 49 13 (.force 26 48 (.force 18 30 (.fork 17 16 33))))),
    (0x10002f4070000, .force 13 49 (.force 5 9 (.force 0 10 (.force 7 52 (.force 4 6 (.fork 12 8 14))))))]
    [4, 13, 19, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2822408010_124040201002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2822408010_124040201080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2822408010_124050201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2822408010_10124040201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2822408010_2000124040201000,
     True.intro⟩

public theorem win_2002c08002_124008200008 : Winning 27 0x2002c08002 0x124008200008 :=
  nodePacked 35 0 false
    [(0xff7ced95a1105fe5, .force 49 13 (.force 17 33 (.force 26 48 (.force 18 30 (.fork 19 16 28))))),
    (0x2000, .force 19 28 (.force 7 52 (.force 55 39 (.force 26 48 (.force 18 30 (.force 17 16 (.force 33 49 (.force 32 34 (.force 42 47 (.force 10 58 (.force 5 0 (.force 6 4 (.fork 2 14 62))))))))))))),
    (0x10002540f0000, .force 7 52 (.force 13 49 (.force 5 9 (.force 0 10 (.force 4 6 (.fork 12 8 14))))))]
    [4, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082401820_2100020004208040,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082401820_100020004288040,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082401820_100020004208042,
     True.intro⟩

public theorem win_2002c08002_2024008200008 : Winning 27 0x2002c08002 0x2024008200008 :=
  nodePacked 42 0 false
    [(0x77656916751f7e65, .force 7 52 (.force 47 32 (.force 55 39 (.force 59 8 (.fork 63 31 51))))),
    (0x810008000000180, .force 26 48 (.force 28 19 (.force 47 32 (.force 31 63 (.fork 30 18 29))))),
    (0x800180000000, .force 7 52 (.force 2 62 (.force 19 28 (.force 26 48 (.force 10 58 (.force 6 14 (.fork 5 0 4))))))),
    (0x8008000000000000, .force 48 26 (.force 19 28 (.force 32 47 (.force 52 7 (.force 8 59 (.force 56 60 (.force 24 40 (.force 12 36 (.fork 0 4 16)))))))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004220108_100042002042001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004220108_100042102040001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004220108_100842002040001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004220108_102042002040001,
     True.intro⟩

public theorem win_2002c08002_80024008200008 : Winning 27 0x2002c08002 0x80024008200008 :=
  nodePacked 4 0 false
    [(0xff0ded97f51f5d05, .force 7 52 (.force 13 49 (.fork 5 6 9))),
    (0x2000000002220, .force 28 19 (.force 48 26 (.force 52 7 (.force 36 20 (.force 12 24 (.fork 60 44 56)))))),
    (0x700000000000c0, .force 13 49 (.force 5 9 (.force 12 14 (.fork 0 8 10))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c08012_80024808200008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c08012_80124008200008,
     True.intro⟩

public theorem win_2002c08002_2000020020202008 : Winning 27 0x2002c08002 0x2000020020202008 :=
  nodePacked 45 0 false
    [(0xcffedddd991b5ff5, .force 26 48 (.fork 30 18 60)),
    (0x1001000244040000, .force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c08400_421040004000008 : Winning 27 0x2002c08400 0x421040004000008 :=
  nodePacked 63 0 false
    [(0x7bde7bdd61337bf7, .force 31 47 (.fork 19 27 28)),
    (0x800098080000, .force 21 20 (.force 29 17 (.force 12 46 (.fork 13 14 49))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004200049_80004e0000801000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004200049_80000e0020801000,
     True.intro⟩

public theorem win_2002c08400_8420040004000008 : Winning 27 0x2002c08400 0x8420040004000008 :=
  nodePacked 48 0 false
    [(0x111090021, .force 21 20 (.force 7 52 (.force 49 13 (.force 51 50 (.fork 39 27 55))))),
    (0x7bdefbdee8067bd6, .force 0 5 (.force 16 32 (.force 20 21 (.fork 28 19 24)))),
    (0x300000, .force 0 5 (.force 13 49 (.force 12 14 (.force 36 24 (.fork 38 39 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c48000_111040200000008 : Winning 27 0x2002c48000 0x111040200000008 :=
  nodePacked 60 0 false
    [(0xeeeedbddb93b7ff7, .fork 30 26 45),
    (0x200044000000, .force 28 19 (.force 12 44 (.fork 13 14 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c48000_1011040200000008 : Winning 27 0x2002c48000 0x1011040200000008 :=
  nodePacked 56 0 false
    [(0xeeeefbcd20336ff7, .force 26 30 (.force 27 24 (.fork 19 28 31))),
    (0xcd001000, .force 21 20 (.force 17 29 (.fork 19 16 28))),
    (0x1010080000, .force 26 30 (.force 13 49 (.force 27 24 (.force 12 14 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00001_40004108420 : Winning 27 0x2002e00001 0x40004108420 :=
  nodePacked 58 1 false
    [(0xfb67fb0bd90d6b4e, .force 7 52 (.force 17 29 (.force 55 39 (.force 51 34 (.fork 38 4 12))))),
    (0x9800d400000090, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 17 29 (.force 34 51 (.force 19 28 (.force 16 18 (.force 32 48 (.force 33 35 (.fork 49 1 13))))))),
    (0x20020000, .force 7 52 (.force 55 39 (.force 4 38 (.force 28 19 (.force 12 8 (.force 60 44 (.force 41 3 (.force 61 1 (.force 63 62 (.force 51 59 (.fork 57 9 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00001_8444000120000 : Winning 27 0x2002e00001 0x8444000120000 :=
  nodePacked 34 1 false
    [(0xffd6bb9b60047bde, .force 5 53 (.force 19 28 (.force 31 27 (.force 15 10 (.fork 26 16 48))))),
    (0x20000000000020, .force 19 28 (.force 7 52 (.force 31 27 (.force 16 26 (.force 32 48 (.force 33 35 (.force 41 45 (.force 1 61 (.fork 3 2 60))))))))),
    (0x9d098400, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61))))),
    (0x1000000000000, .force 19 28 (.force 5 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 15 10 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00004_8004000010110008 : Winning 27 0x2002e00004 0x8004000010110008 :=
  nodePacked 24 0 false
    [(0x7f4bff0fe80ebf03, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x9000d0040040d0, .force 5 53 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))),
    (0x20000000000020, .force 7 52 (.force 26 27 (.force 48 15 (.force 36 12 (.fork 39 38 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00004_8004000011100008 : Winning 27 0x2002e00004 0x8004000011100008 :=
  nodePacked 16 0 false
    [(0x7ff3bfd70800eff3, .force 17 29 (.force 18 19 (.fork 26 30 31))),
    (0x84008e40e1000, .force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00004_8004000020101008 : Winning 27 0x2002e00004 0x8004000020101008 :=
  nodePacked 46 0 false
    [(0x7b4abf0fdd0fed03, .force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x4b100d0000000b0, .force 19 28 (.force 31 27 (.force 62 42 (.force 30 14 (.fork 26 16 18)))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600800_1800000000148401,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600800_1800000000148021,
     True.intro⟩

public theorem win_2002e00004_8004400020100008 : Winning 27 0x2002e00004 0x8004400020100008 :=
  nodePacked 12 0 false
    [(0x7f63bf0fdd0fef63, .force 7 52 (.force 55 39 (.fork 38 4 51))),
    (0x9000c000000090, .force 19 28 (.force 31 27 (.force 13 49 (.force 15 14 (.fork 26 16 48))))),
    (0x8001000000000, .force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_80018000100081 : Winning 27 0x2002e00010 0x80018000100081 :=
  nodePacked 60 1 false
    [(0xef7ffe5f0100ff6e, .force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))),
    (0xfc0f0000, .force 5 53 (.force 13 49 (.force 1 9 (.fork 41 3 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8000004000108088 : Winning 27 0x2002e00010 0x8000004000108088 :=
  nodePacked 11 0 false
    [(0x7ff37f1f40003767, .force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))),
    (0xc00801d0d4000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 59 42 (.force 27 43 (.fork 19 28 31)))))))]
    [17, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00810_8000004000128088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00810_8000004080108088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00810_8000804000108088,
     True.intro⟩

public theorem win_2002e00010_8000004000108880 : Winning 27 0x2002e00010 0x8000004000108880 :=
  nodePacked 3 0 false
    [(0x7fff3f9f01006767, .force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))),
    (0x40007c0f1000, .force 5 53 (.force 13 49 (.force 1 9 (.fork 41 60 61))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00018_8000004080108880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00018_8000804000108880,
     True.intro⟩

public theorem win_2002e00010_8000004000128080 : Winning 27 0x2002e00010 0x8000004000128080 :=
  nodePacked 3 0 false
    [(0x49dc7d9f7d0d5d45, .force 5 53 (.force 13 49 (.force 1 9 (.fork 41 60 61)))),
    (0x3200000000000202, .force 19 28 (.force 31 27 (.force 49 13 (.force 51 35 (.force 48 50 (.force 18 33 (.fork 26 16 30))))))),
    (0x423000000002020, .force 41 60 (.force 9 57 (.force 12 6 (.force 0 8 (.fork 1 2 61))))),
    (0x20000000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 0 2 (.force 8 12 (.force 19 28 (.force 31 27 (.force 16 26 (.force 42 59 (.fork 32 47 48))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00018_8000004080128080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00018_8000804000128080,
     True.intro⟩

public theorem win_2002e00010_8000004080108080 : Winning 27 0x2002e00010 0x8000004080108080 :=
  nodePacked 47 0 false
    [(0x59dc5d9f5d0d5545, .force 5 53 (.force 29 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x623000000000220, .force 42 32 (.force 8 59 (.force 2 62 (.force 0 12 (.force 3 1 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0x220020020000, .force 13 49 (.force 5 53 (.force 42 32 (.force 8 59 (.force 1 9 (.force 2 62 (.fork 0 3 12)))))))]
    [1, 3, 11, 13, 61] (by decide +kernel)
    ⟨moveForcesPacked 42 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 62 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_24007284010_86000008411101)),
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082620004_800002408000b,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082620004_82408000b,
     moveForcesPacked 42 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_24007280210_280000008411103)),
     moveForcesPacked 49 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2024087200210_280002018011103))),
     True.intro⟩

public theorem win_2002e00010_8000804000108080 : Winning 27 0x2002e00010 0x8000804000108080 :=
  nodePacked 31 0 false
    [(0x7fff7f9f65077767, .fork 19 27 28),
    (0x18080000, .force 29 17 (.force 13 49 (.force 61 45 (.force 5 53 (.fork 1 9 41)))))]
    [3, 11] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082620002_800002408000d,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082620002_82408000d,
     True.intro⟩

public theorem win_2002e00010_8080000000120180 : Winning 27 0x2002e00010 0x8080000000120180 :=
  nodePacked 51 0 false
    [(0x7f76ff5f00047e6f, .force 19 28 (.force 27 31 (.force 15 39 (.fork 26 24 48)))),
    (0x10080dd098000, .force 49 13 (.force 53 5 (.force 57 61 (.force 60 54 (.fork 41 3 9))))),
    (0x20000000, .force 49 13 (.force 48 50 (.force 15 26 (.force 39 27 (.fork 38 12 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8080000040120080 : Winning 27 0x2002e00010 0x8080000040120080 :=
  nodePacked 51 0 false
    [(0x6f76af0f04046f6f, .force 19 28 (.force 38 12 (.force 39 36 (.fork 27 15 31)))),
    (0x150d099099000, .force 53 5 (.force 49 13 (.force 57 61 (.force 60 54 (.fork 41 3 9))))),
    (0x1000000020000000, .force 49 13 (.force 48 50 (.force 15 26 (.force 39 27 (.fork 38 12 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8080040000120080 : Winning 27 0x2002e00010 0x8080040000120080 :=
  nodePacked 51 0 false
    [(0x7f76fb5f00047f6f, .force 19 28 (.force 27 31 (.force 15 39 (.fork 26 24 48)))),
    (0x10080dd098000, .force 49 13 (.force 53 5 (.force 57 61 (.force 60 54 (.fork 41 3 9))))),
    (0x20000000, .force 49 13 (.force 19 28 (.force 48 50 (.force 31 27 (.fork 26 15 16)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8080200000120080 : Winning 27 0x2002e00010 0x8080200000120080 :=
  nodePacked 51 0 false
    [(0x7f76df5f00047f6f, .force 19 28 (.force 27 31 (.force 15 39 (.fork 26 24 48)))),
    (0x4008000, .force 19 28 (.force 3 35 (.force 60 41 (.force 54 57 (.fork 38 6 12))))),
    (0x10080f9090000, .force 12 38 (.force 0 8 (.force 13 49 (.force 15 14 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8088000000100180 : Winning 27 0x2002e00010 0x8088000000100180 :=
  nodePacked 59 0 false
    [(0x7777bfdf0100ee6f, .force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))),
    (0x4000dc0d1000, .force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x20000, .force 53 5 (.force 19 28 (.force 27 31 (.force 11 43 (.force 49 13 (.force 57 61 (.force 56 58 (.fork 41 9 26)))))))),
    (0x20000000, .force 49 13 (.force 19 28 (.force 53 5 (.force 61 57 (.force 31 27 (.force 16 26 (.force 1 41 (.fork 17 18 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8088000040100080 : Winning 27 0x2002e00010 0x8088000040100080 :=
  nodePacked 59 0 false
    [(0x7777ff5f00007f6f, .force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))),
    (0x809d0f8000, .force 13 49 (.force 5 53 (.force 8 42 (.force 1 9 (.force 0 12 (.force 3 2 (.fork 41 60 61))))))),
    (0x20000000, .force 13 49 (.force 8 42 (.force 12 0 (.force 15 14 (.force 19 28 (.force 31 27 (.fork 26 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8088040000100080 : Winning 27 0x2002e00010 0x8088040000100080 :=
  nodePacked 59 0 false
    [(0x7777bbdf0100ef6f, .force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))),
    (0x4000dc0d1000, .force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x20000, .force 53 5 (.force 19 28 (.force 27 31 (.force 11 43 (.force 49 13 (.force 57 61 (.force 56 58 (.fork 41 9 26)))))))),
    (0x20000000, .force 49 13 (.force 19 28 (.force 53 5 (.force 61 57 (.force 31 27 (.force 16 26 (.force 1 41 (.fork 17 18 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8088200000100080 : Winning 27 0x2002e00010 0x8088200000100080 :=
  nodePacked 59 0 false
    [(0x7777df5f40007f6f, .force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))),
    (0x809d0f8000, .force 13 49 (.force 5 53 (.force 8 42 (.force 1 9 (.force 0 12 (.force 3 2 (.fork 41 60 61))))))),
    (0x20000000, .force 13 49 (.force 8 42 (.force 12 0 (.force 15 14 (.force 19 28 (.force 31 27 (.fork 26 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8880000000100180 : Winning 27 0x2002e00010 0x8880000000100180 :=
  nodePacked 51 0 false
    [(0x7776ff5f00067e6f, .force 19 28 (.force 27 31 (.force 15 39 (.fork 26 24 48)))),
    (0x10080dd098000, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x20000000, .force 49 13 (.force 48 50 (.force 12 38 (.force 24 36 (.fork 26 15 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8880000040100080 : Winning 27 0x2002e00010 0x8880000040100080 :=
  nodePacked 51 0 false
    [(0x4420021101, .force 19 28 (.force 31 27 (.force 49 13 (.force 48 50 (.fork 26 15 16))))),
    (0x7777ff9b9d0dee6e, .force 12 38 (.force 0 8 (.fork 17 29 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8880040000100080 : Winning 27 0x2002e00010 0x8880040000100080 :=
  nodePacked 51 0 false
    [(0x404420021101, .force 49 13 (.force 19 28 (.force 48 50 (.force 31 27 (.fork 26 15 16))))),
    (0x7777bb9bdd0dee6e, .force 17 29 (.force 0 34 (.fork 12 8 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00010_8880200000100080 : Winning 27 0x2002e00010 0x8880200000100080 :=
  nodePacked 51 0 false
    [(0x7777d7df4000f76f, .force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))),
    (0x800bd0f0800, .force 5 53 (.force 12 38 (.force 0 8 (.force 13 49 (.fork 15 10 14)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
