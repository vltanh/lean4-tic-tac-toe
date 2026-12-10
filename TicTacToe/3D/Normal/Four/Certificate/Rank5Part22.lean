module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_501201_80444000000040 : Winning 28 0x501201 0x80444000000040 :=
  nodePacked 34 1 false
    [(0xe70eaaaafcaeecae, .force 4 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x871000001010110, .force 21 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 17 29 51))))),
    (0x1000111102000000, .force 8 4 (.force 21 23 (.force 10 11 (.force 5 15 (.force 1 13 (.force 37 53 (.force 41 61 (.force 17 51 (.fork 33 45 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501401_400042004008000 : Winning 28 0x501401 0x400042004008000 :=
  nodePacked 48 1 false
    [(0xfbfe7b0eeaae6bfe, .force 24 36 (.fork 16 28 32)),
    (0x1001010000, .force 60 40 (.force 8 4 (.force 9 11 (.fork 3 6 41)))),
    (0x80c010000000, .force 32 16 (.force 4 8 (.fork 36 24 52)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1409041_100200e002000,
     True.intro⟩

public theorem win_501401_400042104000000 : Winning 28 0x501401 0x400042104000000 :=
  nodePacked 47 1 false
    [(0xebdf00deab8f6bde, .force 15 5 (.force 60 40 (.force 44 28 (.fork 45 30 46)))),
    (0x20600050200020, .force 8 4 (.force 9 11 (.force 60 40 (.fork 3 6 41)))),
    (0x10001b0000000000, .force 15 5 (.force 14 13 (.force 8 4 (.force 6 2 (.fork 9 3 11)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_10a008028_20842000200001,
     True.intro⟩

public theorem win_501401_400842004000000 : Winning 28 0x501401 0x400842004000000 :=
  nodePacked 32 1 false
    [(0xfbee7bce708eeaee, .force 48 16 (.force 36 24 (.fork 4 8 52))),
    (0x1000108a200110, .force 60 40 (.force 28 44 (.fork 16 24 48))),
    (0x1000001010000, .force 15 5 (.force 4 8 (.force 36 52 (.fork 40 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501401_401040004008000 : Winning 28 0x501401 0x401040004008000 :=
  nodePacked 37 1 false
    [(0x73cefbcff9af6a6e, .force 4 8 (.fork 52 7 36)),
    (0x110, .force 60 40 (.force 44 28 (.force 41 3 (.force 38 35 (.force 54 6 (.fork 51 25 57)))))),
    (0x810001002000080, .force 8 4 (.force 60 40 (.force 9 11 (.fork 3 6 41))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000501401_421040004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000501401_8401040004008000,
     True.intro⟩

public theorem win_501401_421040004000000 : Winning 28 0x501401 0x421040004000000 :=
  nodePacked 63 1 false
    [(0x6bdef0df7b0e6bd6, .force 60 40 (.force 23 21 (.fork 3 41 43))),
    (0x10000b2000000008, .force 15 5 (.force 21 23 (.force 46 29 (.force 4 8 (.force 38 55 (.force 14 13 (.fork 6 2 54))))))),
    (0x80a10020, .force 60 40 (.force 8 4 (.force 9 11 (.fork 3 6 41))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_2004414001_200400200b000,
     True.intro⟩

public theorem win_501401_8401040004000000 : Winning 28 0x501401 0x8401040004000000 :=
  nodePacked 53 1 false
    [(0x330afb8ff90f6aee, .force 4 8 (.force 52 36 (.force 55 54 (.fork 21 23 38)))),
    (0x48d4007002a00110, .force 15 5 (.force 14 13 (.force 6 2 (.force 60 40 (.fork 3 9 41)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_180601010_8000842004008000,
     True.intro⟩

public theorem win_501408_80e1 : Winning 28 0x501408 0x80e1 :=
  nodePacked 4 1 false
    [(0xefeeeda7eeae6b06, .force 36 52 (.force 60 41 (.force 28 44 (.fork 24 16 48)))),
    (0x11001001010000, .force 21 23 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55))))),
    (0x124810000000, .force 23 21 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 58 42 (.fork 63 43 53))))))),
    (0x1000000000000000, .force 21 23 (.force 36 52 (.force 38 55 (.force 39 37 (.force 25 51 (.force 28 19 (.fork 24 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501408_8008008021 : Winning 28 0x501408 0x8008008021 :=
  nodePacked 51 1 false
    [(0x1240027000002242, .force 19 35 (.force 28 25 (.force 21 23 (.force 16 24 (.force 26 31 (.fork 18 17 30)))))),
    (0xedb7fd0ff7af4994, .force 6 9 (.force 54 38 (.fork 60 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_501408_8000008008021 : Winning 28 0x501408 0x8000008008021 :=
  nodePacked 39 1 false
    [(0x7707fb0bf70d6906, .force 23 21 (.force 7 55 (.force 37 52 (.force 38 36 (.fork 6 9 54))))),
    (0x88b0040000a00090, .force 6 9 (.force 60 41 (.force 28 44 (.force 38 54 (.force 24 16 (.fork 36 37 48)))))),
    (0x40000000000240, .force 60 41 (.force 28 44 (.force 25 19 (.force 16 24 (.force 21 23 (.force 31 26 (.fork 29 17 30))))))),
    (0x7000000000, .force 41 60 (.force 6 9 (.force 2 14 (.force 42 62 (.force 43 40 (.fork 23 21 63))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_220208041_1000001041208,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_220208041_1001000041208,
     True.intro⟩

public theorem win_501408_8008000008021 : Winning 28 0x501408 0x8008000008021 :=
  nodePacked 27 1 false
    [(0xeff7ed33e0a46bd6, .force 60 41 (.force 28 44 (.force 25 19 (.fork 24 16 26)))),
    (0x1000124817090000, .force 9 6 (.force 11 8 (.force 23 21 (.fork 43 59 63))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a08201_1001000041048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a08201_1001200001048,
     True.intro⟩

public theorem win_501801_1000000048088 : Winning 28 0x501801 0x1000000048088 :=
  nodePacked 33 1 false
    [(0x7776bb19d9006666, .force 4 8 (.force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x800040000000110, .force 60 40 (.force 28 44 (.force 21 23 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))),
    (0x84044200b0000, .force 8 4 (.force 21 23 (.force 40 60 (.force 42 63 (.force 43 41 (.fork 59 25 27)))))),
    (0x8080008000a00000, .force 8 4 (.force 9 10 (.force 60 40 (.force 28 44 (.force 25 19 (.force 57 41 (.fork 51 38 54))))))),
    (0x2000000, .force 21 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 63 42 (.force 29 46 (.fork 31 26 30)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200501801_1000004048088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200501801_1002000048088,
     True.intro⟩

public theorem win_501801_1000004008088 : Winning 28 0x501801 0x1000004008088 :=
  nodePacked 37 1 false
    [(0x6e6ef70dfb0b6666, .force 4 8 (.force 21 23 (.force 36 52 (.fork 38 39 55)))),
    (0x8190088000000110, .force 60 40 (.force 28 44 (.force 25 19 (.force 51 38 (.force 17 34 (.fork 21 23 29)))))),
    (0xa00000, .force 60 40 (.force 4 8 (.force 28 44 (.force 36 52 (.force 25 19 (.fork 38 39 51)))))),
    (0x1000005000000000, .force 8 4 (.force 9 10 (.force 21 23 (.force 5 53 (.force 13 1 (.force 25 49 (.fork 42 59 63)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000501801_1000004048088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000501801_1000204008088,
     True.intro⟩

public theorem win_501801_1000200008088 : Winning 28 0x501801 0x1000200008088 :=
  nodePacked 18 1 false
    [(0xeffeeecce8a06776, .force 60 40 (.force 28 44 (.force 19 25 (.fork 16 17 24)))),
    (0x1131130b0000, .force 26 30 (.force 8 4 (.force 10 9 (.force 42 58 (.fork 21 23 63))))),
    (0x1000000000000000, .force 21 23 (.force 63 42 (.force 29 46 (.force 4 8 (.force 25 17 (.fork 38 51 55))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_541801_1000204008088,
     True.intro⟩

public theorem win_501801_1002000008088 : Winning 28 0x501801 0x1002000008088 :=
  nodePacked 26 1 false
    [(0xeefedcddbaab6666, .force 56 41 (.force 40 60 (.fork 8 4 24))),
    (0x200000110, .force 18 30 (.force 21 23 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x1100230041000000, .force 8 4 (.force 10 9 (.force 42 58 (.fork 21 23 63))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1609080_800400e004000,
     True.intro⟩

public theorem win_508048_10005000200010 : Winning 28 0x508048 0x10005000200010 :=
  nodePacked 55 0 false
    [(0x20000000004427, .force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.force 25 28 (.force 41 60 (.fork 9 12 57))))))),
    (0xcf4fe006ff8f3b80, .force 60 41 (.force 0 40 (.force 10 5 (.fork 2 1 14)))),
    (0x30001f0900000000, .force 11 7 (.force 9 12 (.force 10 8 (.force 0 5 (.fork 2 1 14)))))]
    [37, 39] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_101600011_1001111000001000,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_101600011_1111010001000,
     True.intro⟩

public theorem win_508048_10007000000010 : Winning 28 0x508048 0x10007000000010 :=
  nodePacked 39 0 false
    [(0xff6fff0fff0f7727, .force 7 11 (.fork 23 21 55)),
    (0x800880, .force 60 41 (.force 0 40 (.force 10 5 (.fork 2 1 14)))),
    (0x80000000000000, .force 21 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_102280003_9000e00000008,
     True.intro⟩

public theorem win_508048_1000d000000010 : Winning 28 0x508048 0x1000d000000010 :=
  nodePacked 37 0 false
    [(0xee6edd0dfb8b7fa7, .force 41 60 (.force 33 45 (.fork 48 18 26))),
    (0x1181220204040000, .force 21 23 (.force 7 11 (.force 12 9 (.force 14 13 (.force 10 2 (.fork 5 0 53))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000208015_7448,
     True.intro⟩

public theorem win_508048_1000010400020001 : Winning 28 0x508048 0x1000010400020001 :=
  nodePacked 51 1 false
    [(0xefb7febbfdad6db6, .force 38 54 (.fork 12 9 25)),
    (0x40004002001200, .force 7 11 (.force 4 5 (.fork 52 36 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_508048_1008010000020001 : Winning 28 0x508048 0x1008010000020001 :=
  nodePacked 34 1 false
    [(0xeda7fecbffad7706, .force 7 11 (.force 4 5 (.fork 52 36 37))),
    (0x100030000008b0, .force 23 21 (.force 63 43 (.force 31 47 (.force 12 9 (.force 29 46 (.force 28 30 (.fork 19 25 27))))))),
    (0x200000000000000, .force 54 38 (.force 7 11 (.force 4 5 (.fork 52 36 37))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_100602011_2842002000100,
     True.intro⟩

public theorem win_508048_1048010000000001 : Winning 28 0x508048 0x1048010000000001 :=
  nodePacked 57 1 false
    [(0xeda7fecbffad7706, .force 7 11 (.force 4 5 (.fork 52 36 37))),
    (0x100030000008b0, .force 23 21 (.force 12 9 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.fork 19 25 27)))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_18440a000_2842002000100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_18440a000_802842002000000,
     True.intro⟩

public theorem win_508048_1240010000000001 : Winning 28 0x508048 0x1240010000000001 :=
  nodePacked 51 1 false
    [(0xedb7feb7eda76db6, .force 19 35 (.force 12 9 (.fork 25 28 38))),
    (0x4812081200, .force 7 11 (.force 4 5 (.fork 52 36 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_508048_7000010000000001 : Winning 28 0x508048 0x7000010000000001 :=
  nodePacked 63 1 false
    [(0xffff6ffff0f7fb6, .fork 23 21 43),
    (0x80000a00000, .force 7 11 (.force 4 5 (.fork 52 36 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_508048_d000010000000001 : Winning 28 0x508048 0xd000010000000001 :=
  nodePacked 61 1 false
    [(0xfeffacfff8f7706, .force 7 11 (.force 4 5 (.fork 52 36 37))),
    (0x100430000008b0, .force 21 23 (.force 12 9 (.force 13 14 (.force 29 45 (.force 25 17 (.fork 38 51 54))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_286008080_10222000400008,
     True.intro⟩

public theorem win_509001_1000000040888 : Winning 28 0x509001 0x1000000040888 :=
  nodePacked 33 1 false
    [(0x6f5ed45dbf0b6056, .force 5 10 (.force 21 23 (.force 60 40 (.force 45 30 (.fork 37 41 53))))),
    (0x10202b2000000720, .force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))))),
    (0x8080008000a00000, .force 4 8 (.force 10 5 (.force 14 13 (.force 2 6 (.force 60 40 (.force 30 45 (.fork 62 42 46))))))),
    (0x40000000, .force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_1000200000888 : Winning 28 0x509001 0x1000200000888 :=
  nodePacked 18 1 false
    [(0xeffedefdbbab6776, .force 60 40 (.fork 30 26 45)),
    (0x1000210044000000, .force 4 8 (.force 10 5 (.force 14 13 (.force 2 6 (.force 21 23 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_1042004000400 : Winning 28 0x509001 0x1042004000400 :=
  nodePacked 58 1 false
    [(0x2bfe00cc0b8e0bfe, .force 60 40 (.force 30 45 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62)))))),
    (0x206000, .force 8 4 (.force 60 40 (.force 28 44 (.force 25 19 (.force 41 3 (.force 57 9 (.fork 51 38 54))))))),
    (0xd0007b12f0010000, .force 21 23 (.force 14 13 (.force 4 8 (.force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104605000_8401040000010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104605000_8021040000010001,
     True.intro⟩

public theorem win_509001_1042104000000 : Winning 28 0x509001 0x1042104000000 :=
  nodePacked 47 1 false
    [(0xebfe00deabaf6bfe, .force 60 40 (.force 44 28 (.fork 45 30 46))),
    (0x14007b0050000000, .force 10 5 (.force 14 13 (.force 8 4 (.force 6 2 (.fork 9 3 11)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_10a008009_8000842000200020,
     True.intro⟩

public theorem win_509001_1842004000000 : Winning 28 0x509001 0x1842004000000 :=
  nodePacked 32 1 false
    [(0xeaee0acefbaf6aee, .force 40 60 (.force 36 44 (.fork 4 8 52))),
    (0x510701000000110, .force 10 5 (.force 14 13 (.force 6 2 (.force 60 40 (.fork 3 9 41))))),
    (0x1000010000000000, .force 10 5 (.force 8 4 (.force 14 13 (.force 6 2 (.fork 9 3 11)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100509001_1842004000400,
     True.intro⟩

public theorem win_509001_1000000004210008 : Winning 28 0x509001 0x1000000004210008 :=
  nodePacked 31 1 false
    [(0xefefff0f7b8e6a06, .force 4 8 (.force 52 36 (.force 7 37 (.fork 5 6 10)))),
    (0x1000d000000190, .force 63 47 (.force 14 13 (.force 46 29 (.force 62 30 (.force 2 42 (.fork 10 5 6)))))),
    (0x2000000460, .force 8 4 (.force 14 13 (.force 63 47 (.force 46 29 (.force 62 30 (.force 42 2 (.force 38 34 (.fork 25 51 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_1000000080210008 : Winning 28 0x509001 0x1000000080210008 :=
  nodePacked 26 1 false
    [(0xefeeffcf7b8e6e66, .force 4 8 (.force 52 36 (.fork 37 7 48))),
    (0x11003000000190, .force 14 13 (.force 38 50 (.force 6 54 (.fork 10 2 5))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509040_7000010000000001 : Winning 28 0x509040 0x7000010000000001 :=
  nodePacked 63 1 false
    [(0xffff6ffff0f6db6, .force 3 9 (.fork 23 21 43)),
    (0x80000a00208, .force 14 13 (.force 29 46 (.force 31 47 (.force 28 30 (.force 38 54 (.fork 25 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509040_9000010000200001 : Winning 28 0x509040 0x9000010000200001 :=
  nodePacked 42 1 false
    [(0xffffaffff8f0bba, .force 14 13 (.fork 2 10 62)),
    (0x6004, .force 3 9 (.force 7 11 (.force 52 37 (.fork 4 5 36)))),
    (0x2000000000000400, .force 62 2 (.force 14 13 (.force 46 30 (.fork 38 34 54))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_200028100a_8004012400040,
     True.intro⟩

public theorem win_509040_b000010000000001 : Winning 28 0x509040 0xb000010000000001 :=
  nodePacked 62 1 false
    [(0xfffdaffdf8f0bba, .force 14 13 (.fork 2 10 42)),
    (0x240020006004, .force 21 23 (.force 3 9 (.force 7 11 (.force 52 37 (.fork 4 5 36))))),
    (0x200400, .force 42 2 (.force 14 13 (.force 46 30 (.fork 38 34 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509040_d000010000000001 : Winning 28 0x509040 0xd000010000000001 :=
  nodePacked 61 1 false
    [(0xfeffacfff8f6006, .force 3 9 (.force 7 11 (.force 52 37 (.fork 4 5 36)))),
    (0x8, .force 38 54 (.force 51 25 (.force 39 27 (.force 14 13 (.force 37 36 (.fork 26 48 50)))))),
    (0x10043000000fb0, .force 21 23 (.force 13 14 (.force 29 45 (.force 25 17 (.fork 38 51 54)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_541801_1000204008088,
     True.intro⟩

public theorem win_510401_400044004004000 : Winning 28 0x510401 0x400044004004000 :=
  nodePacked 50 1 false
    [(0xeafa3a0aeaaeaaee, .force 24 28 (.force 48 32 (.force 12 36 (.force 40 60 (.fork 8 4 56))))),
    (0x180b100001010, .force 15 5 (.force 60 40 (.force 30 45 (.force 21 23 (.force 28 24 (.force 25 19 (.fork 29 17 31))))))),
    (0x1100010011000100, .force 48 32 (.force 23 21 (.force 51 49 (.force 15 5 (.force 27 39 (.force 19 31 (.fork 17 18 34)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a0128_b411,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a0128_d411,
     True.intro⟩

public theorem win_510401_400044404000000 : Winning 28 0x510401 0x400044404000000 :=
  nodePacked 46 1 false
    [(0xeafa3a00eaaeaaee, .force 40 60 (.force 48 32 (.force 24 28 (.force 12 36 (.fork 8 4 56))))),
    (0x801011001110, .force 5 15 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 32 (.fork 60 40 56)))))),
    (0x110101ab00000000, .force 28 24 (.force 21 23 (.force 25 19 (.force 29 17 (.force 15 5 (.force 31 30 (.fork 63 12 47)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1425040_2e210000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1425040_ae200000,
     True.intro⟩

public theorem win_510401_400444004000000 : Winning 28 0x510401 0x400444004000000 :=
  nodePacked 34 1 false
    [(0xfbf3bbbbe8a0abfe, .force 17 51 (.force 19 18 (.fork 28 24 25))),
    (0x80000130e1000, .force 48 32 (.force 60 40 (.force 15 5 (.force 41 3 (.force 45 30 (.force 37 33 (.fork 52 7 56)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a2108_d411,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a2108_d031,
     True.intro⟩

public theorem win_510401_404044004000000 : Winning 28 0x510401 0x404044004000000 :=
  nodePacked 14 1 false
    [(0x100003000000004e, .force 15 5 (.force 24 28 (.force 48 32 (.fork 12 13 36)))),
    (0xabbbb8bbfbaebbb0, .force 2 6 (.force 3 1 (.fork 60 40 41)))]
    [34, 46, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_514401_404044404000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_514401_404444004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_514401_444044004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_514401_4404044004000000,
     True.intro⟩

public theorem win_541008_1000011010001 : Winning 28 0x541008 0x1000011010001 :=
  nodePacked 32 1 false
    [(0xeca6edb6eca2edb6, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x50004000000240, .force 23 21 (.force 63 43 (.force 29 46 (.force 60 41 (.force 61 62 (.force 45 13 (.fork 30 15 26))))))),
    (0x1308120802080000, .force 6 9 (.force 21 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_541008_1000111010000 : Winning 28 0x541008 0x1000111010000 :=
  nodePacked 0 1 false
    [(0xeffefcfeeeaaeff6, .fork 60 40 41),
    (0x1000030000000000, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_588008_814210000 : Winning 28 0x588008 0x814210000 :=
  nodePacked 31 0 false
    [(0x7fff77f760067ff7, .force 23 27 (.fork 63 43 47)),
    (0x800088000b800000, .force 7 11 (.force 52 37 (.force 4 36 (.force 5 6 (.force 0 10 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_588008_1000810010001 : Winning 28 0x588008 0x1000810010001 :=
  nodePacked 32 1 false
    [(0x7ffe73f667067ff6, .force 23 21 (.force 31 27 (.fork 63 43 47))),
    (0xa00000, .force 60 41 (.force 30 45 (.force 26 18 (.force 7 11 (.force 37 52 (.force 42 47 (.force 58 10 (.force 62 2 (.force 50 54 (.fork 14 38 46)))))))))),
    (0x80008c0088000000, .force 21 23 (.force 7 11 (.force 52 37 (.force 4 36 (.force 6 5 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_588008_1000910010000 : Winning 28 0x588008 0x1000910010000 :=
  nodePacked 0 1 false
    [(0xeffefcf0efa67ff6, .fork 60 40 41),
    (0x1000030000000000, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_588009_1000b10010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_588009_1000d10010000,
     True.intro⟩

public theorem win_600019_8000008108100 : Winning 28 0x600019 0x8000008108100 :=
  nodePacked 39 1 false
    [(0x3000020000000006, .force 55 38 (.force 23 7 (.fork 63 42 43))),
    (0xcff7fd7ff78f7ee0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8008000108100 : Winning 28 0x600019 0x8008000108100 :=
  nodePacked 27 1 false
    [(0x6, .force 60 41 (.force 38 55 (.force 6 54 (.force 7 5 (.force 52 37 (.force 48 56 (.force 16 32 (.force 26 31 (.fork 18 30 33))))))))),
    (0xcff7fd7ff78f7ee0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1048000000000082 : Winning 28 0x600019 0x1048000000000082 :=
  nodePacked 57 2 false
    [(0x6db7f3ffff0fff64, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 12 8 (.force 9 6 (.force 25 41 (.force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1048000000000084 : Winning 28 0x600019 0x1048000000000084 :=
  nodePacked 57 1 false
    [(0x6db7f3ffff0fff62, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 12 8 (.force 9 6 (.force 25 41 (.force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1208000000000082 : Winning 28 0x600019 0x1208000000000082 :=
  nodePacked 54 2 false
    [(0xed37ffbfff9fff24, .fork 38 6 55),
    (0x80004000000040, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1208000000000084 : Winning 28 0x600019 0x1208000000000084 :=
  nodePacked 54 1 false
    [(0xed37ffbfff9fff22, .fork 38 6 55),
    (0x80004000000040, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8088000000100020 : Winning 28 0x600019 0x8088000000100020 :=
  nodePacked 59 1 false
    [(0x6, .force 12 8 (.force 9 6 (.force 41 60 (.force 57 25 (.force 56 58 (.force 26 11 (.force 18 30 (.force 48 33 (.fork 16 31 32))))))))),
    (0x4777fdffff8fffc0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8088000000102000 : Winning 28 0x600019 0x8088000000102000 :=
  nodePacked 59 1 false
    [(0x6, .force 41 60 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))),
    (0x4777fdffff8fdfe0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8088000000120000 : Winning 28 0x600019 0x8088000000120000 :=
  nodePacked 59 1 false
    [(0x6, .force 8 12 (.force 25 42 (.force 41 60 (.force 57 9 (.force 56 58 (.force 26 11 (.fork 24 27 40))))))),
    (0x4777fdffff8dffe0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8088000000800020 : Winning 28 0x600019 0x8088000000800020 :=
  nodePacked 59 1 false
    [(0x6, .force 12 8 (.force 60 41 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x4777fd7fff1fff40, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_184408008_10000080d0001,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_184408008_1000008070001,
     True.intro⟩

public theorem win_600019_8088000000820000 : Winning 28 0x600019 0x8088000000820000 :=
  nodePacked 59 1 false
    [(0x6, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 6 5 (.fork 12 8 9)))))),
    (0x4777fd7fff1dff60, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_184408008_10000000d0401,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_184408008_1000000070401,
     True.intro⟩

public theorem win_600019_8088000200100000 : Winning 28 0x600019 0x8088000200100000 :=
  nodePacked 59 1 false
    [(0x6, .force 8 12 (.force 25 42 (.force 41 60 (.force 57 9 (.force 56 58 (.force 26 11 (.fork 24 27 40))))))),
    (0x4777fdfdff8fffe0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8088000400100000 : Winning 28 0x600019 0x8088000400100000 :=
  nodePacked 59 1 false
    [(0x6, .force 8 12 (.force 25 42 (.force 41 60 (.force 57 9 (.force 56 58 (.force 26 11 (.fork 24 27 40))))))),
    (0x4773fdfbff8bffe0, .force 1 2 (.fork 41 60 61)),
    (0x3004020000040000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8088200000100000 : Winning 28 0x600019 0x8088200000100000 :=
  nodePacked 59 1 false
    [(0x6, .force 8 12 (.force 25 42 (.force 41 60 (.force 57 9 (.force 56 58 (.force 26 11 (.fork 24 27 40))))))),
    (0x4777ddffff8fffe0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 1 (.force 8 12 (.fork 42 25 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600148_40000000000e01 : Winning 28 0x600148 0x40000000000e01 :=
  nodePacked 5 1 false
    [(0xff8fffdfff9ff006, .force 7 4 (.fork 37 52 53)),
    (0x90, .force 37 53 (.force 41 60 (.force 1 61 (.force 33 45 (.force 48 18 (.force 49 17 (.force 51 50 (.force 19 35 (.fork 25 13 28))))))))),
    (0x30002000000000, .force 4 7 (.force 23 20 (.force 55 38 (.force 60 41 (.force 63 43 (.force 59 51 (.force 62 61 (.fork 42 2 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600148_40020000000e00 : Winning 28 0x600148 0x40020000000e00 :=
  nodePacked 25 0 false
    [(0xc8880c0008000007, .force 28 19 (.force 29 17 (.force 31 30 (.force 20 23 (.fork 16 24 26))))),
    (0x3637f1fff19ff0b0, .force 42 59 (.force 0 63 (.fork 2 1 62)))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1489008_1000000810110001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1489008_1000010810110000,
     True.intro⟩

public theorem win_600188_e21 : Winning 28 0x600188 0xe21 :=
  nodePacked 15 1 false
    [(0xeaeed9ddfb9b5054, .force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60)))),
    (0x511262204040000, .force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x1000000000000000, .force 37 52 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 49 17 (.force 51 50 (.force 19 35 (.fork 25 13 28)))))))))]
    [1, 13] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601811_74c,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601811_4748,
     True.intro⟩

public theorem win_600188_e22 : Winning 28 0x600188 0xe22 :=
  nodePacked 13 0 false
    [(0xff0fff1fff0f5004, .force 23 20 (.force 52 37 (.force 55 39 (.force 38 4 (.fork 54 6 53))))),
    (0xe000c000900050, .force 37 52 (.force 41 60 (.force 45 33 (.force 29 61 (.fork 25 17 49))))),
    (0x10002000000000, .force 23 20 (.force 63 43 (.force 55 39 (.force 59 51 (.fork 42 0 25)))))]
    [0, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602188_e23,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602188_8e22,
     True.intro⟩

public theorem win_600188_e44 : Winning 28 0x600188 0xe44 :=
  nodePacked 14 0 false
    [(0x8000900001, .force 41 60 (.force 61 1 (.force 37 52 (.force 45 33 (.force 13 29 (.force 49 25 (.fork 53 5 57))))))),
    (0x77777377f50f3032, .force 23 20 (.force 55 39 (.force 63 43 (.force 59 51 (.fork 42 0 25))))),
    (0x88888c080a008000, .force 20 23 (.force 52 37 (.force 4 36 (.force 0 12 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600188_2e02 : Winning 28 0x600188 0x2e02 :=
  nodePacked 5 0 false
    [(0xffcfffdfff9fd055, .fork 37 52 53),
    (0x30002000000000, .force 23 20 (.force 55 39 (.fork 4 6 38)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
