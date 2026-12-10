module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1006004602824_24070000049088 : Winning 23 0x1006004602824 0x24070000049088 :=
  nodePacked 43 0 false
    [(0xf7d8f09ff09b4551, .force 9 1 (.force 27 59 (.fork 25 24 49))),
    (0x202, .force 6 54 (.force 27 59 (.fork 25 24 49))),
    (0x80200000b000000, .force 6 54 (.force 10 14 (.fork 9 1 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006004602824_240e0000049088 : Winning 23 0x1006004602824 0x240e0000049088 :=
  nodePacked 40 0 false
    [(0x9000800180010001, .force 23 20 (.force 6 54 (.force 9 1 (.fork 10 8 14)))),
    (0x100202, .force 6 54 (.force 16 31 (.force 32 0 (.fork 36 39 44)))),
    (0x6fda709e7b0a4550, .force 9 1 (.force 16 31 (.force 0 32 (.fork 20 23 60))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016004602824_240e0000849088,
     True.intro⟩

public theorem win_1006004602a04_7000004d0c8 : Winning 23 0x1006004602a04 0x7000004d0c8 :=
  nodePacked 43 0 false
    [(0xffdef09ffb9b0511, .fork 5 1 53),
    (0x20000000000022, .force 4 55 (.force 25 49 (.fork 27 24 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006004602a04_e000004d0c8 : Winning 23 0x1006004602a04 0xe000004d0c8 :=
  nodePacked 40 0 false
    [(0x7fdef09ffb1b0511, .fork 5 1 53),
    (0x20000000000022, .force 4 55 (.force 16 31 (.force 0 32 (.fork 20 23 60)))),
    (0x8000000000000000, .force 23 20 (.fork 5 1 53))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016004602a04_e000084d0c8,
     True.intro⟩

public theorem win_1006004a02228_8020020022109082 : Winning 23 0x1006004a02228 0x8020020022109082 :=
  nodePacked 46 0 false
    [(0x3fd83d9d19090d55, .force 14 50 (.force 18 33 (.fork 30 22 62))),
    (0x6000000004000, .force 33 18 (.force 34 42 (.force 32 35 (.fork 16 0 31)))),
    (0x4000800240460000, .force 31 16 (.force 19 27 (.force 51 35 (.fork 50 14 49))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10a20242010e0_8020004080c2a018,
     True.intro⟩

public theorem win_1006004a02228_8020020082109082 : Winning 23 0x1006004a02228 0x8020020082109082 :=
  nodePacked 47 0 false
    [(0x7fd8399859490d51, .force 18 33 (.force 50 14 (.force 42 32 (.fork 34 2 46)))),
    (0x700060004, .force 39 36 (.force 35 43 (.force 50 14 (.fork 51 19 49)))),
    (0x6000000004000, .force 39 36 (.force 35 43 (.force 33 18 (.fork 32 34 42)))),
    (0x40000000000, .force 50 14 (.force 51 49 (.force 35 19 (.fork 39 36 43))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_104208e804208_820000002168b800,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_104208e804208_820040000168b800,
     True.intro⟩

public theorem win_1006004a02228_8020420002109082 : Winning 23 0x1006004a02228 0x8020420002109082 :=
  nodePacked 29 0 false
    [(0x7fdcbd9d08084d55, .force 31 16 (.force 18 33 (.fork 30 22 28))),
    (0x11010000, .force 50 14 (.force 18 33 (.force 2 34 (.force 22 30 (.force 62 42 (.fork 54 6 58)))))),
    (0x240460000, .force 31 16 (.force 19 27 (.force 51 35 (.fork 50 14 49)))),
    (0x2000000000000, .force 31 16 (.force 19 27 (.force 33 18 (.force 35 51 (.force 39 36 (.force 32 34 (.fork 47 42 43)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006024a02228_8020420082109082,
     True.intro⟩

public theorem win_1006004c02a10_8000100100d4c8 : Winning 23 0x1006004c02a10 0x8000100100d4c8 :=
  nodePacked 2 0 false
    [(0xff5eff8ffa0f0101, .force 5 1 (.fork 21 20 53)),
    (0x20000000300002, .force 25 49 (.fork 41 56 57))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006004c02a14_8000100100d4e8,
     True.intro⟩

public theorem win_10060064020c4_d204000004d008 : Winning 23 0x10060064020c4 0xd204000004d008 :=
  nodePacked 53 0 false
    [(0xff0cfb9ff99b0f03, .fork 5 4 21),
    (0x10, .force 19 28 (.force 5 21 (.force 9 1 (.force 41 57 (.force 56 11 (.force 36 39 (.force 44 35 (.force 40 32 (.fork 24 8 27))))))))),
    (0x20, .force 58 63 (.force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.force 0 32 (.force 29 30 (.force 45 61 (.force 41 33 (.force 57 9 (.fork 56 11 59))))))))))),
    (0x200000, .force 19 28 (.force 5 4 (.force 9 1 (.force 41 57 (.force 56 11 (.force 36 39 (.force 44 35 (.force 40 32 (.fork 24 8 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100600a001429_a048004408144 : Winning 23 0x100600a001429 0xa048004408144 :=
  nodePacked 62 1 false
    [(0x20200000200a0002, .force 24 36 (.force 16 32 (.force 28 20 (.force 44 60 (.force 41 35 (.fork 33 18 45)))))),
    (0x9dd4fb1cd1906a90, .force 18 33 (.force 21 53 (.force 17 29 (.fork 16 19 32)))),
    (0x100010000, .force 36 24 (.force 21 53 (.force 29 17 (.force 63 46 (.force 61 60 (.force 41 1 (.fork 33 18 45))))))),
    (0x200000200000000, .force 24 36 (.force 53 21 (.force 63 58 (.force 60 61 (.force 28 44 (.fork 20 16 40))))))]
    [18, 21] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_3084014689000_8088003082842008,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_3084014689000_9008003082842008,
     True.intro⟩

public theorem win_100600a001429_a048004448140 : Winning 23 0x100600a001429 0xa048004448140 :=
  nodePacked 30 1 false
    [(0x3bd4b31f01026a92, .force 53 21 (.force 63 58 (.force 29 46 (.force 31 28 (.fork 23 19 43))))),
    (0x8400480000880000, .force 16 32 (.force 21 53 (.force 24 36 (.force 28 20 (.fork 29 17 31))))),
    (0x10100000, .force 21 53 (.force 29 17 (.force 46 63 (.force 1 2 (.force 62 14 (.force 9 13 (.fork 41 57 61))))))),
    (0x40000000a0000000, .force 2 1 (.force 21 53 (.force 4 55 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))),
    (0x20000000000000, .force 16 32 (.force 24 36 (.force 28 20 (.force 29 31 (.force 21 17 (.force 4 55 (.force 44 60 (.force 41 35 (.fork 1 2 61)))))))))]
    [2, 16, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100604a001429_a048004448144,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100604a201429_2a048004458140),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100604a001429_a048004648140,
     True.intro⟩

public theorem win_100600a001429_a048004608140 : Winning 23 0x100600a001429 0xa048004608140 :=
  nodePacked 60 1 false
    [(0xaff4ea0ea00a6a92, .force 16 32 (.force 24 36 (.fork 28 20 44))),
    (0x800000, .force 20 40 (.force 24 36 (.fork 16 28 32))),
    (0x4000011101000000, .force 2 1 (.force 44 28 (.force 41 35 (.fork 33 18 45)))),
    (0x40000000, .force 18 33 (.force 44 28 (.force 36 24 (.fork 40 20 32))))]
    [2, 16, 18, 20, 28, 44] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_3044014689000_9008003082842008,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_3044014689000_9048003082042008,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_3044014689000_9088003082042008,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_3044014689000_d008003082042008,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9022040411429_1010240106288204),
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9022040411429_1010240906208204),
     True.intro⟩

public theorem win_100608050080b_1100020204211084 : Winning 23 0x100608050080b 0x1100020204211084 :=
  nodePacked 51 4 false
    [(0xeef0ed906982c770, .force 19 35 (.force 49 50 (.fork 25 13 28))),
    (0x6000002042000, .force 19 35 (.force 39 36 (.fork 27 15 23))),
    (0xd00080000, .force 39 36 (.force 15 27 (.force 5 10 (.force 13 9 (.fork 49 25 50)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2000124609109_b000842002012410,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2000124609109_d000842002012410,
     True.intro⟩

public theorem win_100608050080b_1100020214211004 : Winning 23 0x100608050080b 0x1100020214211004 :=
  nodePacked 44 4 false
    [(0x10009000000010, .force 15 7 (.force 47 63 (.force 42 32 (.fork 46 34 45)))),
    (0xeeeeed0d6b8ee760, .force 36 39 (.fork 52 4 7))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1022882025011_c005004292108,
     True.intro⟩

public theorem win_100608050080b_1100120204211004 : Winning 23 0x100608050080b 0x1100120204211004 :=
  nodePacked 28 4 false
    [(0xeeeeed9d6b8e6770, .fork 7 15 52),
    (0x10000000008080, .force 19 25 (.force 27 23 (.force 35 51 (.force 39 36 (.fork 43 47 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006080a02228_8020820022009082 : Winning 23 0x1006080a02228 0x8020820022009082 :=
  nodePacked 46 0 false
    [(0x7fdc3d9d19084d55, .force 18 33 (.force 22 20 (.fork 26 16 30))),
    (0x2000244070000, .force 4 55 (.force 20 22 (.fork 36 39 52))),
    (0x500000, .force 16 26 (.force 18 33 (.fork 19 17 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006080a02228_8020c20002009082 : Winning 23 0x1006080a02228 0x8020c20002009082 :=
  nodePacked 29 0 false
    [(0x7fde0d9f080a4d55, .force 22 20 (.force 26 16 (.fork 30 18 28))),
    (0x100005050000, .force 45 61 (.force 4 55 (.force 36 39 (.fork 20 22 52)))),
    (0x50500000, .force 18 33 (.force 19 27 (.fork 16 17 26)))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10060a0a02228_8020e20002009082,
     True.intro⟩

public theorem win_1006910520100_1048111400001011 : Winning 23 0x1006910520100 0x1048111400001011 :=
  nodePacked 57 1 false
    [(0xe5b66a82eda5eeee, .force 25 19 (.fork 42 47 59)),
    (0x800840002080000, .force 16 24 (.force 21 23 (.fork 26 15 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100700240b004_e008405044001 : Winning 23 0x100700240b004 0xe008405044001 :=
  nodePacked 17 1 false
    [(0xff60ff0bd8090f6a, .force 21 29 (.force 20 23 (.fork 4 52 55))),
    (0x90000020b00090, .force 6 54 (.force 3 9 (.force 28 19 (.fork 60 41 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100700240b004_e008405064000 : Winning 23 0x100700240b004 0xe008405064000 :=
  nodePacked 0 1 false
    [(0x800000628, .force 8 4 (.fork 42 59 62)),
    (0xfff0ff03f8b009d0, .force 1 3 (.fork 5 9 10)),
    (0x80000, .force 16 32 (.force 7 52 (.fork 3 1 11)))]
    [1, 16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100700240b005_e008405064002,
     moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100700248b005_e008415074000),
     True.intro⟩

public theorem win_10070083c1000_80d7410001 : Winning 23 0x10070083c1000 0x80d7410001 :=
  nodePacked 29 1 false
    [(0xff6eff0f0082efee, .fork 4 52 55),
    (0x90000000000010, .force 53 5 (.fork 63 46 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_10070282c1000_80d7410001 : Winning 23 0x10070282c1000 0x80d7410001 :=
  nodePacked 20 1 false
    [(0xff6eff0f0082efee, .fork 4 52 55),
    (0x90000000000010, .force 53 5 (.fork 63 46 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_100708200b008_a00800d884080 : Winning 23 0x100708200b008 0xa00800d884080 :=
  nodePacked 55 0 false
    [(0x7b54730770570b47, .force 63 47 (.force 53 58 (.fork 21 4 5))),
    (0x84208c0800200430, .force 33 18 (.force 41 45 (.fork 9 6 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100800020322d_800200b00c442 : Winning 23 0x100800020322d 0x800200b00c442 :=
  nodePacked 26 4 false
    [(0xfff6ff5e70de0990, .fork 16 31 32),
    (0x180010000, .force 18 33 (.force 22 30 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008000207229_800200b008446 : Winning 23 0x1008000207229 0x800200b008446 :=
  nodePacked 26 4 false
    [(0xfff6ff5e70de0990, .fork 16 31 32),
    (0x180010000, .force 38 50 (.fork 4 8 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008001207228_800300a008446 : Winning 23 0x1008001207228 0x800300a008446 :=
  nodePacked 0 4 false
    [(0x88d0084000000190, .force 16 32 (.force 20 28 (.force 22 23 (.fork 60 40 41)))),
    (0x7726f30ff41f0800, .force 4 8 (.force 55 38 (.force 23 7 (.fork 63 42 43)))),
    (0x40000c00000, .force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008003209049_1048007008020220 : Winning 23 0x1008003209049 0x1048007008020220 :=
  nodePacked 57 1 false
    [(0x532fb0ff0dd0c86, .force 13 14 (.force 42 63 (.fork 8 4 59))),
    (0xe804000004004110, .force 16 32 (.force 20 28 (.force 23 22 (.fork 7 11 55)))),
    (0x80040000002000, .force 1 2 (.force 41 61 (.force 8 4 (.force 56 40 (.fork 11 7 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008003209049_1208007008020220 : Winning 23 0x1008003209049 0x1208007008020220 :=
  nodePacked 54 1 false
    [(0x8810000000000112, .force 13 14 (.force 16 32 (.force 20 28 (.force 23 22 (.fork 7 11 55))))),
    (0x65a6fb0ff4cd4c84, .force 8 4 (.fork 42 59 63)),
    (0x40000102000, .force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008004203219_804000b0081e0 : Winning 23 0x1008004203219 0x804000b0081e0 :=
  nodePacked 59 1 false
    [(0xf6f6fa7e70de4c06, .fork 16 31 32),
    (0x180010000, .force 1 2 (.force 41 61 (.force 56 11 (.fork 60 22 52))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_10e2082100508_180011010c210801,
     transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_10e2082100508_180001110c210801,
     True.intro⟩

public theorem win_1008004203229_800200b008446 : Winning 23 0x1008004203229 0x800200b008446 :=
  nodePacked 14 4 false
    [(0xfff6ff5e70de0990, .fork 16 31 32),
    (0x180010000, .force 38 50 (.fork 4 8 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008004203229_800200b00c442 : Winning 23 0x1008004203229 0x800200b00c442 :=
  nodePacked 2 4 false
    [(0xfff6ff5e70de0990, .fork 16 31 32),
    (0x180010000, .force 18 33 (.force 22 30 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008004203289_804000b008170 : Winning 23 0x1008004203289 0x804000b008170 :=
  nodePacked 59 1 false
    [(0xf6f6fa7e70de4c06, .fork 16 31 32),
    (0x180010000, .force 23 55 (.force 18 33 (.fork 22 20 30)))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_10460c0421404_4008400d04214001,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_10460c0421404_4008400704214001,
     True.intro⟩

public theorem win_1008004203289_80804000b008070 : Winning 23 0x1008004203289 0x80804000b008070 :=
  nodePacked 8 1 false
    [(0xf776f37e70564406, .force 55 23 (.fork 16 31 32)),
    (0x80180890000, .force 11 10 (.force 41 56 (.fork 1 2 61)))]
    [11, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008004203389_80804000b008870,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008004203389_88804000b008070,
     True.intro⟩

public theorem win_1008004203309_80804000b008070 : Winning 23 0x1008004203309 0x80804000b008070 :=
  nodePacked 7 1 false
    [(0xf776f37e70564406, .force 55 23 (.fork 16 31 32)),
    (0x80180890000, .force 11 10 (.force 41 56 (.fork 1 2 61)))]
    [11, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008004203389_80804000b008870,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008004203389_88804000b008070,
     True.intro⟩

public theorem win_1008042c05041_d004087004000008 : Winning 23 0x1008042c05041 0xd004087004000008 :=
  nodePacked 61 1 false
    [(0xbbaf70fb93f0b92, .force 15 13 (.fork 10 2 5)),
    (0xa424, .force 21 20 (.force 29 17 (.fork 28 19 31)))]
    [54, 58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_101a80220408c_40080e000840b800,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_101a80220408c_48080e000840b000,
     True.intro⟩

public theorem win_1008090720408_1008000028898021 : Winning 23 0x1008090720408 0x1008000028898021 :=
  nodePacked 38 1 false
    [(0xef26df0f07047b06, .force 54 6 (.force 36 37 (.fork 4 52 55))),
    (0x80000000000010, .force 33 18 (.force 1 49 (.force 41 61 (.force 35 44 (.force 32 34 (.force 47 43 (.fork 37 36 42))))))),
    (0xc0, .force 4 55 (.fork 36 37 52)),
    (0x1000000000, .force 33 18 (.force 1 49 (.force 41 61 (.force 35 44 (.force 32 34 (.force 47 43 (.fork 37 42 45))))))),
    (0x2000000000, .force 4 55 (.force 36 52 (.force 12 24 (.fork 6 9 54)))),
    (0x10000000000000, .force 4 55 (.force 36 37 (.force 12 24 (.fork 6 9 54))))]
    [30, 45, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c090720408_1008000068898021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c090720408_1008200028898021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c090720408_1048000028898021,
     True.intro⟩

public theorem win_1008090720408_1008000048898021 : Winning 23 0x1008090720408 0x1008000048898021 :=
  nodePacked 45 1 false
    [(0x2002000022002002, .force 33 18 (.force 37 41 (.force 52 7 (.fork 36 4 38)))),
    (0xcdb4dd7d05005bd4, .force 33 18 (.force 1 49 (.force 61 41 (.fork 29 13 25))))]
    [18, 33, 41, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008000079018021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008001078018021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008004078018021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208000078018021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048000078018021,
     True.intro⟩

public theorem win_1008090720408_10080000488c8021 : Winning 23 0x1008090720408 0x10080000488c8021 :=
  nodePacked 45 1 false
    [(0xedb6df7f22007bd6, .fork 16 24 26),
    (0x1000000, .force 29 25 (.force 26 16 (.force 61 13 (.force 1 41 (.force 49 33 (.force 58 42 (.fork 53 57 63))))))),
    (0x4000000, .force 24 16 (.force 36 12 (.force 4 52 (.fork 38 37 55))))]
    [16, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008000079018021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208000079008021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048000079008021,
     True.intro⟩

public theorem win_1008090720408_1008000248888021 : Winning 23 0x1008090720408 0x1008000248888021 :=
  nodePacked 45 1 false
    [(0xedb6df7d22047bd6, .fork 16 24 26),
    (0x1000000, .force 29 25 (.force 26 16 (.force 58 42 (.force 63 53 (.force 12 46 (.force 6 9 (.force 14 2 (.fork 38 50 54)))))))),
    (0x4000000, .force 24 16 (.force 36 12 (.force 4 52 (.fork 38 37 55))))]
    [16, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008001078018021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208001078008021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048001078008021,
     True.intro⟩

public theorem win_1008090720408_1008000448888021 : Winning 23 0x1008090720408 0x1008000448888021 :=
  nodePacked 45 1 false
    [(0xedb6df7b22047bd6, .fork 16 24 26),
    (0x5010000, .force 33 18 (.force 1 49 (.fork 41 37 61)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208010078008021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048010078008021,
     True.intro⟩

public theorem win_1008090720408_1048000008898021 : Winning 23 0x1008090720408 0x1048000008898021 :=
  nodePacked 57 1 false
    [(0xedb6df7f05047bd6, .fork 29 25 30),
    (0x200002000000, .force 30 29 (.fork 18 26 33)),
    (0x20000000, .force 33 18 (.force 1 49 (.force 41 61 (.force 9 25 (.force 12 6 (.force 11 8 (.force 26 56 (.force 42 58 (.force 36 24 (.force 40 43 (.fork 37 38 45)))))))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_280401020068d_42102482162,
     True.intro⟩

public theorem win_1008090720408_10480000088c8021 : Winning 23 0x1008090720408 0x10480000088c8021 :=
  nodePacked 57 1 false
    [(0xedb6df7f05017bd6, .fork 29 25 30),
    (0x22000000, .fork 16 24 26),
    (0x200000000000, .force 30 29 (.fork 16 24 26))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_280401020068d_42102482132,
     True.intro⟩

public theorem win_1008090720408_1048000208888021 : Winning 23 0x1008090720408 0x1048000208888021 :=
  nodePacked 57 1 false
    [(0xedb6df7d05057bd6, .fork 29 25 30),
    (0x22000000, .fork 16 24 26),
    (0x200000000000, .force 30 29 (.fork 16 24 26))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_280401020068d_80042102482122,
     True.intro⟩

public theorem win_1008090720408_1048000408888021 : Winning 23 0x1008090720408 0x1048000408888021 :=
  nodePacked 57 1 false
    [(0xedb6ff7903017bd6, .force 30 29 (.fork 18 26 33)),
    (0x224040000, .force 24 16 (.force 36 12 (.force 4 52 (.fork 38 37 55))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_280401020068d_10042102482122,
     True.intro⟩

public theorem win_1008090720408_1208000008898021 : Winning 23 0x1008090720408 0x1208000008898021 :=
  nodePacked 54 1 false
    [(0xedb6ff7d03007bd6, .force 30 29 (.fork 18 26 33)),
    (0x224040000, .force 38 6 (.force 36 37 (.fork 4 52 55)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200411020068d_842002482162,
     True.intro⟩

public theorem win_1008090720408_12080000088c8021 : Winning 23 0x1008090720408 0x12080000088c8021 :=
  nodePacked 54 1 false
    [(0xedb6ff7f02007bd6, .force 30 29 (.fork 16 24 26)),
    (0x25010000, .force 38 6 (.force 36 37 (.fork 4 52 55)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200411020068d_842002482132,
     True.intro⟩

public theorem win_1008090720408_1208000208888021 : Winning 23 0x1008090720408 0x1208000208888021 :=
  nodePacked 54 1 false
    [(0xedb6ff7d02047bd6, .force 30 29 (.fork 16 24 26)),
    (0x25010000, .force 38 6 (.force 4 55 (.fork 36 37 52)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200411020068d_80842002482122,
     True.intro⟩

public theorem win_1008090720408_1208000408888021 : Winning 23 0x1008090720408 0x1208000408888021 :=
  nodePacked 54 1 false
    [(0xedb6ff7903017bd6, .force 30 29 (.fork 18 26 33)),
    (0x224040000, .force 38 6 (.force 4 55 (.fork 36 37 52)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200411020068d_10842002482122,
     True.intro⟩

public theorem win_1008406422009_c00400804d044 : Winning 23 0x1008406422009 0xc00400804d044 :=
  nodePacked 10 1 false
    [(0xfff2ff3a51980bb2, .force 16 32 (.fork 21 29 31)),
    (0x1a0210000, .force 37 49 (.force 52 7 (.fork 60 41 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008406422009_c00400804d404 : Winning 23 0x1008406422009 0xc00400804d404 :=
  nodePacked 6 1 false
    [(0xfff2ff3a51980bb2, .force 16 32 (.fork 21 29 31)),
    (0x1a0210000, .force 37 49 (.force 52 7 (.fork 60 41 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008490700408_10080000488a8021 : Winning 23 0x1008490700408 0x10080000488a8021 :=
  nodePacked 45 1 false
    [(0xedb6df7b22047bd6, .fork 16 24 26),
    (0x5010000, .force 18 33 (.force 2 50 (.force 14 6 (.force 42 62 (.force 38 46 (.force 36 37 (.fork 4 52 55)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1208490700408_10480000488a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1208490700408_12080000488a8021,
     True.intro⟩

public theorem win_1008490700408_10480000088a8021 : Winning 23 0x1008490700408 0x10480000088a8021 :=
  nodePacked 57 1 false
    [(0xedb6df7b22047bd6, .fork 16 24 26),
    (0x10000, .force 18 33 (.force 2 50 (.force 14 6 (.force 62 42 (.fork 30 26 29))))),
    (0x200001000000, .force 30 29 (.fork 26 16 18)),
    (0x4000000, .force 18 33 (.force 2 50 (.force 14 6 (.force 62 42 (.fork 30 29 46)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1280401020060d_421024821a2,
     True.intro⟩

public theorem win_1008490700408_12080000088a8021 : Winning 23 0x1008490700408 0x12080000088a8021 :=
  nodePacked 54 1 false
    [(0xedb6df7b22047bd6, .fork 16 24 26),
    (0x4010000, .force 18 33 (.force 2 50 (.fork 6 14 38))),
    (0x200001000000, .force 30 29 (.fork 26 16 18))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1014101282085_4012042012510100,
     True.intro⟩

public theorem win_1008816620800_80002288d8008 : Winning 23 0x1008816620800 0x80002288d8008 :=
  nodePacked 31 0 false
    [(0xf0f67075401070f7, .force 43 47 (.force 41 56 (.force 42 40 (.force 10 58 (.fork 8 9 59))))),
    (0x400850001000500, .force 56 41 (.force 52 60 (.force 37 7 (.force 38 36 (.force 55 4 (.fork 54 6 53)))))),
    (0xa00000000000200, .force 41 56 (.force 43 47 (.force 42 40 (.force 58 10 (.fork 63 0 53)))))]
    [41, 43, 56] (by decide +kernel)
    ⟨moveForcesPacked 43 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1088896620800_88202288d8008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008896620800_80802288d8008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008896620800_1080002288d8008,
     True.intro⟩

public theorem win_1008880621480_800200809802b : Winning 23 0x1008880621480 0x800200809802b :=
  nodePacked 2 4 false
    [(0xff76ff5777044950, .fork 23 20 55),
    (0x80000000900000, .force 14 6 (.force 62 42 (.force 30 46 (.fork 29 25 28))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008880621484_800200809822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008880621484_800200809a02b,
     True.intro⟩

public theorem win_1008880621480_800200809802d : Winning 23 0x1008880621480 0x800200809802d :=
  nodePacked 1 4 false
    [(0xff76ff5777046b50, .fork 23 20 55),
    (0x80000000900000, .force 29 25 (.force 28 30 (.force 41 61 (.fork 44 38 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100900020322c_2800000b00c442 : Winning 23 0x100900020322c 0x2800000b00c442 :=
  nodePacked 26 0 false
    [(0x8080840180890111, .force 33 18 (.force 37 38 (.force 41 45 (.force 56 11 (.fork 60 22 52))))),
    (0x7f567b0e70560880, .force 16 31 (.force 0 32 (.force 38 37 (.fork 4 8 55)))),
    (0x6000000000, .force 18 33 (.force 22 30 (.force 20 23 (.force 52 4 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a086420408_28040008298021 : Winning 23 0x100a086420408 0x28040008298021 :=
  nodePacked 63 1 false
    [(0x7fd6fb5d31907bd6, .fork 18 30 33),
    (0x240040000, .force 7 52 (.fork 23 43 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_101049e000028_1008000041138401 : Winning 23 0x101049e000028 0x1008000041138401 :=
  nodePacked 45 1 false
    [(0xedb6defb20247bd6, .fork 19 22 23),
    (0x400000, .force 18 33 (.force 23 19 (.force 43 63 (.force 42 41 (.fork 59 8 11))))),
    (0x800000, .force 22 19 (.force 18 33 (.force 2 50 (.force 42 62 (.force 43 41 (.fork 59 8 11))))))]
    [19, 54, 57] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 50 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_20881d4208188_80084202ac92800)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10184c4481020_1208000008178401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10184c4481020_1048000008178401,
     True.intro⟩

public theorem win_101049e000028_1048000001138401 : Winning 23 0x101049e000028 0x1048000001138401 :=
  nodePacked 57 1 false
    [(0xedb6defb20247bd6, .fork 19 22 23),
    (0x480000, .force 18 33 (.force 41 9 (.force 11 56 (.fork 43 42 59)))),
    (0x200000800000, .force 30 29 (.fork 22 18 19))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_208801420818c_480084200a482800,
     True.intro⟩

public theorem win_101049e000028_1208000001138401 : Winning 23 0x101049e000028 0x1208000001138401 :=
  nodePacked 54 1 false
    [(0xedb6defb20247bd6, .fork 19 22 23),
    (0x80000, .force 18 33 (.force 50 2 (.force 62 58 (.force 14 38 (.fork 30 22 29))))),
    (0x400000, .force 18 33 (.force 50 2 (.force 62 58 (.force 14 38 (.fork 30 29 46))))),
    (0x200000800000, .force 30 29 (.fork 22 18 19))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym21 (by decide +kernel) (by decide +kernel) win_1280401020060d_421024821a2,
     True.intro⟩

public theorem win_1010c00709001_1000764000810010 : Winning 23 0x1010c00709001 0x1000764000810010 :=
  nodePacked 47 1 false
    [(0xeada0893fb0e23ce, .force 37 26 (.fork 5 10 53)),
    (0x524002004004c20, .force 33 32 (.force 3 18 (.fork 51 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010c00709001_1000d64000810010 : Winning 23 0x1010c00709001 0x1000d64000810010 :=
  nodePacked 45 1 false
    [(0xebde0892fb0e6bce, .force 5 10 (.fork 37 26 53)),
    (0x420002004000420, .force 32 33 (.force 17 51 (.force 29 25 (.fork 13 14 61)))),
    (0x100000000, .force 37 26 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_101280220408c_40080e000840b000 : Winning 23 0x101280220408c 0x40080e000840b000 :=
  nodePacked 39 0 false
    [(0xb776f007f51f0763, .force 38 36 (.fork 55 4 23)),
    (0x80005000800010, .force 0 1 (.force 32 16 (.fork 33 18 34)))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a80220408c_40080e000840b800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a80220408c_48080e000840b000,
     True.intro⟩

end TicTacToe.Qubic
