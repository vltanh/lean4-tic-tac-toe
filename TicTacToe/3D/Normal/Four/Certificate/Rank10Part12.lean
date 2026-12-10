module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_101280220408c_40080e800040b000 : Winning 23 0x101280220408c 0x40080e800040b000 :=
  nodePacked 27 0 false
    [(0xbfd6f057f59f0b03, .force 5 53 (.fork 6 4 10)),
    (0x20000000000470, .force 18 33 (.force 26 24 (.fork 50 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101280a204088_80e800040b004 : Winning 23 0x101280a204088 0x80e800040b004 :=
  nodePacked 62 0 false
    [(0xbf52f017f09f0f03, .force 5 53 (.force 26 24 (.force 4 6 (.fork 38 50 55)))),
    (0xa4004000000070, .force 18 33 (.force 26 24 (.force 16 31 (.fork 17 19 29)))),
    (0x5000000, .force 18 33 (.force 17 29 (.force 16 19 (.force 0 32 (.force 60 20 (.force 53 5 (.fork 63 58 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101280a204088_40080e800040b000 : Winning 23 0x101280a204088 0x40080e800040b000 :=
  nodePacked 2 0 false
    [(0xbfd6f057f59f0b03, .force 5 53 (.fork 6 4 10)),
    (0x20000000000470, .force 18 33 (.force 26 24 (.fork 50 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014011600409_1400140006011104 : Winning 23 0x1014011600409 0x1400140006011104 :=
  nodePacked 59 1 false
    [(0x6376e2bfe80eeae2, .force 23 20 (.force 63 43 (.fork 55 4 51))),
    (0x80000000000010, .force 23 20 (.force 15 5 (.force 43 63 (.fork 11 7 27)))),
    (0x8008080000900000, .force 4 55 (.force 5 15 (.fork 6 7 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014014620108_1008001002191011 : Winning 23 0x1014014620108 0x1008001002191011 :=
  nodePacked 52 1 false
    [(0xeda6feada980eee6, .fork 18 30 33),
    (0x200000240040000, .force 54 6 (.fork 37 7 15))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1026000222588_a008002009073,
     True.intro⟩

public theorem win_1014014620108_1018000002191011 : Winning 23 0x1014014620108 0x1018000002191011 :=
  nodePacked 36 1 false
    [(0xeda6fe0fe9846ee6, .fork 37 15 39),
    (0x20000a000008000, .force 54 6 (.fork 18 30 33))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1015014620108_1058000002191011,
     True.intro⟩

public theorem win_1014014620108_1048000002191011 : Winning 23 0x1014014620108 0x1048000002191011 :=
  nodePacked 57 1 false
    [(0xeda6feada980eee6, .fork 18 30 33),
    (0x240040000, .force 56 24 (.force 11 41 (.fork 15 7 37)))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1026008222508_a008002009073,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1026008222508_a0080020090b3,
     True.intro⟩

public theorem win_1014101282005_4002042012510080 : Winning 23 0x1014101282005 0x4002042012510080 :=
  nodePacked 52 1 false
    [(0xbe6cfa9eec86ce6a, .force 8 56 (.fork 4 12 55)),
    (0x180000000001010, .force 3 1 (.force 33 18 (.fork 35 34 51)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_200411020068d_10842002482122,
     True.intro⟩

public theorem win_1014101282005_4002042012510100 : Winning 23 0x1014101282005 0x4002042012510100 :=
  nodePacked 59 1 false
    [(0xb7ecea8eec86ce7a, .fork 36 12 44),
    (0x101000001000, .force 3 1 (.force 35 51 (.fork 33 18 34)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_202401880818c_48000c2102482800,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_202401880818c_48008c2002482800,
     True.intro⟩

public theorem win_1014101282005_4012042012510000 : Winning 23 0x1014101282005 0x4012042012510000 :=
  nodePacked 7 1 false
    [(0xb7ecea8eec86ce7a, .fork 36 12 44),
    (0x1000001000, .force 4 55 (.force 5 6 (.fork 1 3 9))),
    (0x800100000000000, .force 8 56 (.fork 12 4 36))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014101282085_4012042012510100,
     True.intro⟩

public theorem win_10141102000a5_40b0042001510000 : Winning 23 0x10141102000a5 0x40b0042001510000 :=
  nodePacked 54 1 false
    [(0xaf0eea8eee8eee0a, .force 4 6 (.force 44 36 (.fork 12 8 60))),
    (0x50, .force 36 44 (.force 3 1 (.fork 15 10 11))),
    (0x1000101000001100, .force 4 6 (.force 3 1 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10141102000a5_40d0042001510000 : Winning 23 0x10141102000a5 0x40d0042001510000 :=
  nodePacked 53 1 false
    [(0x1000008c0a, .force 4 6 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 46 58))))),
    (0xbb0aea8eee8e7350, .force 36 44 (.force 3 1 (.fork 15 10 11))),
    (0x4100000000000, .force 58 63 (.force 3 1 (.fork 15 10 11)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2000414b0010d_8000c028a4a0002,
     True.intro⟩

public theorem win_1014202509001_1008263140000100 : Winning 23 0x1014202509001 0x1008263140000100 :=
  nodePacked 47 1 false
    [(0xedb6588cbdab6cb6, .force 3 18 (.fork 6 9 54)),
    (0x40248, .force 21 23 (.force 29 17 (.fork 63 31 46))),
    (0x200000000000000, .force 54 6 (.force 21 23 (.force 29 17 (.fork 63 31 46))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1024481428009_104800800e250002,
     True.intro⟩

public theorem win_1014202509001_1048263040000100 : Winning 23 0x1014202509001 0x1048263040000100 :=
  nodePacked 57 1 false
    [(0xedb65884aca66ef6, .force 28 19 (.fork 16 24 32)),
    (0x10008, .force 13 14 (.force 5 10 (.force 21 23 (.force 17 29 (.fork 1 9 49))))),
    (0x800811080000, .force 32 16 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 3 6 18)))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1044028208249_8000421007001c02,
     True.intro⟩

public theorem win_101480020440d_e0404009842 : Winning 23 0x101480020440d 0xe0404009842 :=
  nodePacked 56 4 false
    [(0xe6eef0b3f3cf23b0, .fork 60 20 52),
    (0x1010000000100000, .force 16 32 (.force 19 51 (.fork 18 17 33)))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_10c00a6004448_8400d04000409804,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_10c00a6004448_8400e04000409804,
     True.intro⟩

public theorem win_101480020440d_1000e0404009042 : Winning 23 0x101480020440d 0x1000e0404009042 :=
  nodePacked 11 4 false
    [(0xfef45090fbd023b0, .force 16 32 (.force 18 33 (.fork 19 17 51))),
    (0x100010000, .force 51 19 (.force 49 50 (.force 55 4 (.force 60 20 (.force 57 54 (.force 53 61 (.fork 63 58 59))))))),
    (0xaa022000e0000, .force 4 55 (.force 32 16 (.force 36 44 (.fork 20 52 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1016004602804_e000004d0c8 : Winning 23 0x1016004602804 0xe000004d0c8 :=
  nodePacked 9 0 false
    [(0x7fdef09ffb1b0511, .fork 5 1 53),
    (0x20000000000022, .force 4 55 (.force 16 31 (.force 0 32 (.fork 20 23 60)))),
    (0x8000000000000000, .force 23 20 (.fork 5 1 53))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016004602a04_e000084d0c8,
     True.intro⟩

public theorem win_1016004602804_e000084d088 : Winning 23 0x1016004602804 0xe000084d088 :=
  nodePacked 63 0 false
    [(0x7bdef00ffb1b0513, .force 39 36 (.fork 53 5 58)),
    (0x420000000000220, .force 6 54 (.force 55 4 (.force 51 59 (.fork 49 25 50)))),
    (0x9000000000, .force 55 4 (.fork 53 5 58))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_18066024018100_1101010502220401,
     True.intro⟩

public theorem win_101a802204088_80e000840b004 : Winning 23 0x101a802204088 0x80e000840b004 :=
  nodePacked 62 0 false
    [(0xb776f007f51f0763, .force 38 36 (.fork 55 4 23)),
    (0x80005000800010, .force 33 18 (.force 34 32 (.force 53 5 (.force 63 58 (.force 61 60 (.force 17 29 (.fork 49 1 57)))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_9240020500851_1080004042a28088,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_9240020500851_108000c042228088,
     True.intro⟩

public theorem win_101a802204088_80e000840b800 : Winning 23 0x101a802204088 0x80e000840b800 :=
  nodePacked 59 0 false
    [(0xb676f007f11f0763, .force 38 36 (.fork 55 4 23)),
    (0x80000000800010, .force 33 18 (.force 36 38 (.fork 32 34 44))),
    (0x5000000000, .force 53 5 (.force 58 63 (.force 56 57 (.force 55 23 (.fork 52 54 60)))))]
    [2, 26, 56, 62] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_204c884101088_d020008e88002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_204c884101088_d02000ae88000,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_204c884101088_d020018e88000,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_204c884101088_200d020008e88000,
     True.intro⟩

public theorem win_101a802204088_8080e000840b000 : Winning 23 0x101a802204088 0x8080e000840b000 :=
  nodePacked 11 0 false
    [(0xb776f00775170763, .force 55 23 (.fork 38 4 36)),
    (0x80880010, .force 36 38 (.force 32 44 (.fork 33 18 34))),
    (0x5000000000, .force 5 53 (.force 6 4 (.force 2 10 (.force 0 1 (.force 32 16 (.fork 33 18 34))))))]
    [2, 55, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a802204888_8080e000840b004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a802204888_8880e000840b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a802204888_48080e000840b000,
     True.intro⟩

public theorem win_101a802204088_40080e000840b000 : Winning 23 0x101a802204088 0x40080e000840b000 :=
  nodePacked 2 0 false
    [(0xb776f007f51f0763, .force 38 36 (.fork 55 4 23)),
    (0x80005000800010, .force 0 1 (.force 32 16 (.fork 33 18 34)))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a80220408c_40080e000840b800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a80220408c_48080e000840b000,
     True.intro⟩

public theorem win_1020834141001_10480000026b0008 : Winning 23 0x1020834141001 0x10480000026b0008 :=
  nodePacked 57 1 false
    [(0xeda6fda7c880eea6, .force 36 24 (.fork 4 8 52)),
    (0x10001001000150, .force 38 44 (.force 14 50 (.fork 15 13 37)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_2020a42218081_10190020044e0008,
     True.intro⟩

public theorem win_1020834141001_12080000026b0008 : Winning 23 0x1020834141001 0x12080000026b0008 :=
  nodePacked 54 1 false
    [(0xeda6fde7c880eee6, .force 36 24 (.fork 4 8 52)),
    (0x10001001000110, .force 38 44 (.force 14 50 (.fork 15 13 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c16240010_80001000b1309 : Winning 23 0x1020c16240010 0x80001000b1309 :=
  nodePacked 6 1 false
    [(0xff72edb2e9d0e0a2, .force 2 50 (.fork 38 44 55)),
    (0x80104000000004, .force 1 61 (.force 5 7 (.fork 37 15 53))),
    (0x4000000000400, .force 11 56 (.fork 38 44 55))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c16240050_80001000b1b09,
     True.intro⟩

public theorem win_1020c16240040_80001000b1219 : Winning 23 0x1020c16240040 0x80001000b1219 :=
  nodePacked 8 1 false
    [(0x2040104040400002, .force 2 50 (.force 10 14 (.fork 42 58 59))),
    (0xdfb6edb2a990eca4, .force 1 61 (.force 22 30 (.fork 38 44 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c16240040_80001000b1309 : Winning 23 0x1020c16240040 0x80001000b1309 :=
  nodePacked 4 1 false
    [(0xff72edb2e9d0e0a2, .force 2 50 (.fork 38 44 55)),
    (0x80104000000004, .force 1 61 (.force 5 7 (.fork 37 15 53))),
    (0x4000000000400, .force 11 56 (.fork 38 44 55))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c16240050_80001000b1b09,
     True.intro⟩

public theorem win_1020c82248010_80020000b1309 : Winning 23 0x1020c82248010 0x80020000b1309 :=
  nodePacked 6 1 false
    [(0x2000000000000002, .force 2 50 (.fork 38 44 55)),
    (0xdf76ed937dd060a4, .force 1 61 (.fork 38 44 55)),
    (0x4000000000, .force 2 50 (.force 61 1 (.force 63 47 (.force 58 53 (.force 62 60 (.force 42 22 (.fork 10 14 26))))))),
    (0x100000000000, .force 2 50 (.force 38 55 (.force 22 54 (.fork 42 46 62)))),
    (0x80000000000000, .force 2 50 (.force 38 44 (.force 22 54 (.fork 42 46 62))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c82248050_80020000b1709,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c82248050_80020000b1b09,
     True.intro⟩

public theorem win_1020c82248040_80020000b1219 : Winning 23 0x1020c82248040 0x80020000b1219 :=
  nodePacked 8 1 false
    [(0x104000000002, .force 2 50 (.force 42 59 (.force 43 40 (.fork 47 39 63)))),
    (0x5776a9937dd06ca4, .force 1 61 (.force 42 59 (.fork 38 44 46))),
    (0xa880440000000000, .force 38 44 (.force 22 54 (.force 26 30 (.fork 50 2 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c82248040_80020000b1309 : Winning 23 0x1020c82248040 0x80020000b1309 :=
  nodePacked 4 1 false
    [(0x2000000000000002, .force 2 50 (.fork 38 44 55)),
    (0xdf76ed937dd060a4, .force 1 61 (.fork 38 44 55)),
    (0x4000000000, .force 2 50 (.force 61 1 (.force 63 47 (.force 58 53 (.force 62 60 (.force 42 22 (.fork 10 14 26))))))),
    (0x100000000000, .force 2 50 (.force 38 55 (.force 22 54 (.fork 42 46 62)))),
    (0x80000000000000, .force 2 50 (.force 38 44 (.force 22 54 (.fork 42 46 62))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c82248050_80020000b1709,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c82248050_80020000b1b09,
     True.intro⟩

public theorem win_1022812405001_e10420408000a : Winning 23 0x1022812405001 0xe10420408000a :=
  nodePacked 17 2 false
    [(0xfff0ec84e8a4aff4, .force 16 32 (.fork 24 20 36)),
    (0x11101110000, .force 8 4 (.force 21 29 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024016804005_4044040001709000 : Winning 23 0x1024016804005 0x4044040001709000 :=
  nodePacked 58 1 false
    [(0x802008000000000a, .force 11 56 (.force 10 6 (.fork 9 8 57))),
    (0x3b9af1bfe80f2ff0, .force 3 1 (.fork 63 43 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024016804005_4404040001709000 : Winning 23 0x1024016804005 0x4404040001709000 :=
  nodePacked 54 1 false
    [(0xb0baf9bfe80f20ba, .force 10 6 (.force 9 57 (.fork 11 8 56))),
    (0xb00000000000f40, .force 3 1 (.force 35 44 (.force 32 16 (.fork 33 18 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024481420009_100800000e258002 : Winning 23 0x1024481420009 0x100800000e258002 :=
  nodePacked 39 2 false
    [(0xedb6dd0b30986ff4, .fork 36 12 37),
    (0x200003000001000, .force 54 6 (.force 42 46 (.force 43 40 (.fork 35 44 47))))]
    [30, 45, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c481420009_100800004e258002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c481420009_100820000e258002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c481420009_104800000e258002,
     True.intro⟩

public theorem win_1024481420009_100800800e250002 : Winning 23 0x1024481420009 0x100800800e250002 :=
  nodePacked 15 2 false
    [(0xedb6fd2b70986db4, .force 12 36 (.fork 6 9 54)),
    (0x1000001240, .force 42 46 (.force 43 40 (.fork 63 23 47))),
    (0x200000000000000, .force 54 6 (.force 42 46 (.force 43 40 (.fork 63 23 47))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024481428009_104800800e250002,
     True.intro⟩

public theorem win_1024481420009_104800000e250002 : Winning 23 0x1024481420009 0x104800000e250002 :=
  nodePacked 57 2 false
    [(0xeca6b02b70886ee4, .force 12 36 (.force 42 46 (.force 8 4 (.fork 40 43 56)))),
    (0x1100c0000100110, .force 35 44 (.force 33 32 (.force 37 45 (.fork 36 12 39)))),
    (0x1000, .force 42 46 (.force 2 62 (.force 43 40 (.force 63 23 (.force 47 15 (.force 39 35 (.fork 37 32 36))))))),
    (0x1000000000, .force 35 44 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))),
    (0x10000000000, .force 44 35 (.force 12 36 (.force 46 42 (.force 63 29 (.fork 47 15 45))))),
    (0x400000000000, .force 35 44 (.force 12 36 (.force 8 4 (.force 40 56 (.force 43 42 (.force 63 23 (.fork 47 15 39)))))))]
    [15, 39] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060020509428_1008012002222281,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060020509428_1000012402222281,
     True.intro⟩

public theorem win_1024488420009_1008000007350002 : Winning 23 0x1024488420009 0x1008000007350002 :=
  nodePacked 28 2 false
    [(0x6db6b0bb6000fff4, .force 23 19 (.force 42 46 (.fork 43 40 63))),
    (0x90000880000, .force 29 30 (.force 46 42 (.force 12 63 (.fork 6 9 54)))),
    (0x8200040000000000, .force 54 6 (.force 23 19 (.force 35 44 (.force 33 32 (.force 37 45 (.force 7 52 (.fork 39 36 55))))))),
    (0x400000000000, .force 54 6 (.force 23 19 (.force 35 44 (.force 32 33 (.force 43 63 (.force 47 39 (.fork 42 37 40)))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024498420009_1048000007350002,
     True.intro⟩

public theorem win_1024488420009_1008000017250002 : Winning 23 0x1024488420009 0x1008000017250002 :=
  nodePacked 20 2 false
    [(0x6db6a0bb6000eff4, .force 23 19 (.force 42 46 (.fork 43 40 63))),
    (0x8000010000881000, .force 44 35 (.force 46 42 (.force 45 47 (.force 37 33 (.force 52 7 (.fork 36 4 39)))))),
    (0x200440000000000, .force 54 6 (.force 23 19 (.force 63 43 (.force 15 47 (.force 7 11 (.force 37 52 (.fork 39 36 55))))))),
    (0x80000000000, .force 44 35 (.force 54 6 (.force 23 19 (.force 46 42 (.force 47 45 (.force 15 63 (.force 7 11 (.force 37 52 (.fork 39 36 55)))))))))]
    [44, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024488520009_1008100017250002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024488520009_1048000017250002,
     True.intro⟩

public theorem win_1024488420009_1048000007250002 : Winning 23 0x1024488420009 0x1048000007250002 :=
  nodePacked 57 2 false
    [(0x6db6b0bb6000fff4, .force 42 46 (.force 23 19 (.fork 43 40 63))),
    (0x8000000000880000, .force 35 44 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))),
    (0x10000000000, .force 35 44 (.force 32 33 (.force 23 19 (.force 43 63 (.force 59 11 (.force 47 39 (.fork 42 37 46))))))),
    (0xc0000000000, .force 35 44 (.force 33 32 (.force 23 19 (.force 37 45 (.force 7 52 (.fork 39 36 55)))))),
    (0x400000000000, .force 35 44 (.force 32 33 (.force 23 19 (.force 43 63 (.force 59 11 (.force 47 39 (.fork 42 37 40)))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060000529428_1000212022202281,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060000529428_3000012022202281,
     True.intro⟩

public theorem win_1026000604c40_4004100400908e : Winning 23 0x1026000604c40 0x4004100400908e :=
  nodePacked 0 4 false
    [(0xefbec980eb9e2330, .force 32 16 (.force 35 44 (.fork 33 34 45))),
    (0x100b10010000, .force 9 8 (.force 25 57 (.force 17 29 (.force 49 13 (.fork 51 34 50))))),
    (0x1000200400000000, .force 9 8 (.force 16 32 (.force 20 23 (.force 28 24 (.fork 25 19 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008222108_a008002009033 : Winning 23 0x1026008222108 0xa008002009033 :=
  nodePacked 10 2 false
    [(0xfff4dd1df5d94a04, .fork 33 18 45),
    (0x200200040000, .force 11 9 (.force 56 26 (.fork 60 22 52)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222508_a008002009073,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222508_a0080020090b3,
     True.intro⟩

public theorem win_1026008222408_a008002009033 : Winning 23 0x1026008222408 0xa008002009033 :=
  nodePacked 8 2 false
    [(0xfff4dd1df5d94a04, .fork 33 18 45),
    (0x200200040000, .force 11 9 (.force 56 26 (.fork 60 22 52)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222508_a008002009073,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222508_a0080020090b3,
     True.intro⟩

public theorem win_102a000223408_a00400b008023 : Winning 23 0x102a000223408 0xa00400b008023 :=
  nodePacked 26 2 false
    [(0xfff4dd1df0d94bd4, .fork 33 18 45),
    (0x200200040000, .force 11 56 (.fork 9 6 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a004223008_a00400b008023 : Winning 23 0x102a004223008 0xa00400b008023 :=
  nodePacked 10 2 false
    [(0xfff4dd1df0d94bd4, .fork 33 18 45),
    (0x200200040000, .force 11 56 (.fork 9 6 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c0600000c9_8098402004441000 : Winning 23 0x102c0600000c9 0x8098402004441000 :=
  nodePacked 59 1 false
    [(0x7706bd1f9bbb6306, .force 15 11 (.fork 5 4 10)),
    (0x8c30, .force 35 44 (.force 47 43 (.force 1 2 (.force 21 61 (.force 17 25 (.force 32 16 (.fork 33 34 49)))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_9240020500851_108000c042228088,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_9240020500851_1080004042a28088,
     True.intro⟩

public theorem win_1036c10200040_1048141100001208 : Winning 23 0x1036c10200040 0x1048141100001208 :=
  nodePacked 57 0 false
    [(0xcd94e882efdfcd95, .force 53 5 (.fork 61 1 49)),
    (0x2022000000002022, .force 26 15 (.force 14 50 (.force 16 31 (.force 24 20 (.fork 56 8 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1036c10200200_1208141100001048 : Winning 23 0x1036c10200200 0x1208141100001048 :=
  nodePacked 54 0 false
    [(0xed06e882efdfed07, .force 53 5 (.fork 55 4 52)),
    (0xb00000000000b0, .force 61 1 (.force 45 33 (.force 29 13 (.force 31 30 (.fork 26 15 16)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040006804069_400071b014 : Winning 23 0x1040006804069 0x400071b014 :=
  nodePacked 55 1 false
    [(0x7766f3afe80e0e82, .force 59 8 (.fork 63 43 51)),
    (0x808000000000100, .force 58 10 (.fork 63 43 53)),
    (0x8000080010000000, .force 24 27 (.force 10 58 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))]
    [24, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10480844a1081_800002a248d08,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10480844a1081_80800002a248c08,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10480844a1081_808002a248c08,
     True.intro⟩

public theorem win_1040006804069_400171b004 : Winning 23 0x1040006804069 0x400171b004 :=
  nodePacked 28 1 false
    [(0x7bcef39fe80e0b02, .force 4 7 (.force 58 10 (.fork 63 43 53))),
    (0x430002000000480, .force 59 8 (.force 43 63 (.force 11 27 (.fork 41 40 56)))),
    (0x80000000000, .force 7 4 (.force 55 39 (.force 58 10 (.force 59 8 (.fork 63 51 53))))),
    (0x8000000000000000, .force 59 8 (.force 7 4 (.force 55 39 (.force 58 10 (.force 56 57 (.force 11 41 (.force 27 43 (.force 31 19 (.force 52 60 (.force 54 53 (.force 62 50 (.fork 30 29 46))))))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040016804069_400171b014,
     True.intro⟩

public theorem win_1040080405231_24004212d40 : Winning 23 0x1040080405231 0x24004212d40 :=
  nodePacked 56 1 false
    [(0xceeee9a77a8e808c, .force 52 60 (.fork 36 20 24)),
    (0x1000001001100000, .force 62 2 (.force 46 30 (.force 63 29 (.force 58 53 (.force 59 57 (.force 50 54 (.fork 51 49 55))))))),
    (0x10000000000000, .force 62 2 (.force 46 30 (.force 63 29 (.force 58 53 (.force 57 59 (.force 54 50 (.fork 60 51 61)))))))]
    [1, 35, 44, 61] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10404c4581020_1008000018878401,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10404c4581020_1208000010878401,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10404c4581020_1048000010878401,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10404c4581020_1008008010878401,
     True.intro⟩

public theorem win_1040080405231_100004004212d40 : Winning 23 0x1040080405231 0x100004004212d40 :=
  nodePacked 41 1 false
    [(0xe6fef0bf738e8086, .force 40 43 (.fork 60 3 20)),
    (0x1000010000000008, .force 24 36 (.force 25 57 (.force 28 19 (.force 30 29 (.fork 62 2 46))))),
    (0x800080008100000, .force 2 62 (.fork 3 1 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042008805058_808800d000208280 : Winning 23 0x1042008805058 0x808800d000208280 :=
  nodePacked 59 0 false
    [(0x2000101, .force 33 18 (.force 41 45 (.fork 43 11 40))),
    (0x7776fb0f75572c26, .force 31 19 (.fork 8 0 25)),
    (0x80080000, .force 47 32 (.fork 8 0 25))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042014821041_40004401718010 : Winning 23 0x1042014821041 0x40004401718010 :=
  nodePacked 55 1 false
    [(0x600020004020e, .force 58 10 (.force 60 44 (.force 63 53 (.force 59 51 (.fork 56 52 57))))),
    (0xff28fb89ea086da0, .force 3 9 (.force 1 2 (.fork 33 18 49)))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_30600a1400029_100000020e270402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_30600a1400029_100000020e2b0402,
     True.intro⟩

public theorem win_1042082421404_4008000704210041 : Winning 23 0x1042082421404 0x4008000704210041 :=
  nodePacked 35 1 false
    [(0xaff08b9009940bba, .force 13 49 (.force 15 14 (.force 28 19 (.force 30 29 (.fork 60 44 45))))),
    (0x100670407008e000, .force 8 59 (.force 9 11 (.force 24 36 (.force 40 56 (.fork 41 43 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042082421404_4008000d04210041 : Winning 23 0x1042082421404 0x4008000d04210041 :=
  nodePacked 33 1 false
    [(0xaff6d9d07998ebb2, .force 3 18 (.fork 41 45 60)),
    (0x1000220000040008, .force 19 28 (.fork 49 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042280421404_4008000d04210009 : Winning 23 0x1042280421404 0x4008000d04210009 :=
  nodePacked 19 1 false
    [(0x2002020012002002, .force 6 14 (.force 38 54 (.fork 36 24 39))),
    (0x9ff4f9d06994cbf0, .force 49 1 (.fork 25 13 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_10424a0401404_4008000106270001 : Winning 23 0x10424a0401404 0x4008000106270001 :=
  nodePacked 19 1 false
    [(0x3ff6bb9a5110ebfa, .force 27 23 (.fork 46 38 63)),
    (0x8800000, .force 24 36 (.fork 46 38 63)),
    (0x8000404000000000, .force 52 7 (.force 60 56 (.fork 28 30 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10424a0401404_4008000107230001 : Winning 23 0x10424a0401404 0x4008000107230001 :=
  nodePacked 27 1 false
    [(0x3ff6bb9a4004ebfa, .force 19 23 (.fork 46 38 63)),
    (0x400000080000, .force 18 50 (.force 3 33 (.fork 6 9 14))),
    (0x8000004000900000, .force 28 30 (.force 52 7 (.fork 60 44 56)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10424a8401404_4008000117230001,
     True.intro⟩

public theorem win_104400488280a_200802000870d000 : Winning 23 0x104400488280a 0x200802000870d000 :=
  nodePacked 39 0 false
    [(0x5bd6f13ff30703f5, .force 63 43 (.fork 58 10 53)),
    (0x8420080000000400, .force 33 18 (.force 37 36 (.fork 49 17 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044012d10002_7000020189280000 : Winning 23 0x1044012d10002 0x7000020189280000 :=
  nodePacked 63 0 false
    [(0x776f9be6406eefd, .force 51 12 (.fork 59 8 55)),
    (0x888000000001100, .force 58 53 (.force 26 10 (.force 18 30 (.fork 3 33 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104401a510002_7000020181a80000 : Winning 23 0x104401a510002 0x7000020181a80000 :=
  nodePacked 63 0 false
    [(0xff6b9b04406effd, .force 46 34 (.fork 12 29 51)),
    (0x8400e20001000, .force 53 58 (.force 54 6 (.force 52 55 (.force 36 4 (.fork 37 7 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044080401e08_20104210147 : Winning 23 0x1044080401e08 0x20104210147 :=
  nodePacked 61 4 false
    [(0xdfeef90e7a9e6030, .force 7 15 (.force 37 52 (.fork 36 24 39))),
    (0x1000b001008080, .force 25 51 (.force 28 19 (.force 29 30 (.fork 46 34 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044080401e08_2000020104210145 : Winning 23 0x1044080401e08 0x2000020104210145 :=
  nodePacked 1 4 false
    [(0xe0b0, .force 51 25 (.force 49 50 (.fork 33 17 18))),
    (0xdffef9be7b9e0000, .force 15 7 (.fork 13 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044082841021_8000045710410 : Winning 23 0x1044082841021 0x8000045710410 :=
  nodePacked 28 1 false
    [(0x20000624e, .force 46 34 (.force 63 29 (.force 47 15 (.fork 44 45 60)))),
    (0xffe6fbad280a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092841021_8001045710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092841021_18000045710410,
     True.intro⟩

end TicTacToe.Qubic
