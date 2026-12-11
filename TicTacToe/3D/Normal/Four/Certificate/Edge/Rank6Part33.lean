module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004428020_1000072200000 : Winning 27 0x2004428020 0x1000072200000 :=
  nodePacked 31 0 false
    [(0x420000000000401, .force 63 47 (.force 7 52 (.force 3 11 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))),
    (0x7bde7bde099c7bde, .force 10 0 (.force 42 58 (.fork 47 32 63))),
    (0x8000840100010000, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.fork 10 0 2)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004428020_10000e2200000 : Winning 27 0x2004428020 0x10000e2200000 :=
  nodePacked 28 0 false
    [(0xcceeed97099d6505, .force 7 52 (.force 3 11 (.force 60 41 (.force 12 44 (.fork 6 4 9))))),
    (0x2200124800001a0a, .force 10 0 (.force 7 52 (.force 42 58 (.force 2 62 (.fork 6 4 14))))),
    (0x10000000000090, .force 0 10 (.force 51 34 (.force 39 27 (.force 38 36 (.force 14 50 (.force 12 13 (.force 60 44 (.fork 54 6 57)))))))),
    (0x40, .force 10 0 (.force 7 52 (.force 11 3 (.force 9 8 (.force 1 13 (.force 33 49 (.fork 41 45 56))))))),
    (0x1100000000000000, .force 0 10 (.force 51 34 (.force 39 27 (.force 38 36 (.force 6 54 (.fork 7 4 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004434000_d000440000001 : Winning 27 0x2004434000 0xd000440000001 :=
  nodePacked 49 1 false
    [(0xfff0ffdba9b09ffa, .force 25 13 (.fork 19 18 28)),
    (0x10000004, .force 18 19 (.force 25 13 (.fork 21 29 31))),
    (0x2082000, .force 1 33 (.force 21 31 (.force 61 41 (.fork 53 5 57))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6184800080_8000889000008008,
     True.intro⟩

public theorem win_2004440208_20242000840 : Winning 27 0x2004440208 0x20242000840 :=
  nodePacked 21 0 false
    [(0x20000000006427, .force 15 48 (.force 23 20 (.force 63 43 (.fork 31 16 47)))),
    (0xffdefdddb99b1190, .force 5 53 (.force 1 13 (.force 0 2 (.fork 15 10 48)))),
    (0x1000000008000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004440208_20242001800 : Winning 27 0x2004440208 0x20242001800 :=
  nodePacked 38 0 false
    [(0xbbbbf999b9bb01b3, .force 54 6 (.force 50 14 (.force 62 58 (.fork 2 34 42)))),
    (0x440404040000e404, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53))))),
    (0x40000000000040, .force 50 14 (.force 2 34 (.force 0 1 (.force 15 48 (.force 10 5 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004448008_1011200240000000 : Winning 27 0x2004448008 0x1011200240000000 :=
  nodePacked 56 0 false
    [(0xeeeeddddbbbb7777, .fork 11 7 41)]
    [7, 11, 41] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_100600800d000_6001007002000,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_100600800d000_6008007002000,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_100600800d000_e000007002000,
     True.intro⟩

public theorem win_2004521000_1000004022200010 : Winning 27 0x2004521000 0x1000004022200010 :=
  nodePacked 55 0 false
    [(0xef7edf8f08806fef, .force 48 15 (.force 24 36 (.force 16 28 (.fork 18 19 30)))),
    (0x1091090000, .force 15 48 (.force 52 7 (.force 54 53 (.force 14 13 (.force 30 18 (.force 62 46 (.force 58 50 (.fork 42 2 10)))))))),
    (0x40000, .force 52 7 (.force 48 15 (.force 24 36 (.force 16 28 (.force 32 0 (.force 42 47 (.force 53 54 (.fork 58 10 63)))))))),
    (0x200000000000, .force 48 15 (.force 30 18 (.force 24 36 (.force 16 28 (.force 0 32 (.force 52 7 (.force 53 54 (.force 63 58 (.fork 51 34 59)))))))))]
    [15, 30, 48] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100040200801a_8020004021101,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100040200801a_8020000021901,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100040200801a_8022000021101,
     True.intro⟩

public theorem win_2004521000_1000004022208000 : Winning 27 0x2004521000 0x1000004022208000 :=
  nodePacked 42 0 false
    [(0x1, .force 32 47 (.force 52 7 (.force 2 62 (.force 10 58 (.force 6 14 (.force 30 18 (.force 9 3 (.force 11 8 (.force 41 56 (.force 40 43 (.fork 36 4 44))))))))))),
    (0x6f6e5b8e19806666, .force 32 47 (.force 52 7 (.force 4 36 (.force 0 8 (.force 16 48 (.fork 18 19 30)))))),
    (0x8, .force 32 47 (.force 2 62 (.force 10 58 (.force 6 14 (.force 7 52 (.force 4 5 (.force 0 8 (.force 34 51 (.fork 18 30 50))))))))),
    (0x11801180090980, .force 2 62 (.force 10 58 (.force 6 14 (.force 3 9 (.force 0 1 (.force 34 51 (.fork 18 30 50))))))),
    (0x40000, .force 52 7 (.force 4 36 (.force 0 8 (.force 2 62 (.force 10 58 (.force 6 14 (.fork 3 1 9))))))),
    (0x8000200000000000, .force 30 18 (.force 52 7 (.force 4 36 (.force 0 8 (.force 58 10 (.force 62 2 (.force 50 54 (.force 51 34 (.force 48 49 (.fork 32 16 47))))))))))]
    [4, 30, 55] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_14006200408_80e0000408004,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_14006200408_80e0008408000,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_14006200408_40080e0000408000,
     True.intro⟩

public theorem win_2004521000_1000005022200000 : Winning 27 0x2004521000 0x1000005022200000 :=
  nodePacked 4 0 false
    [(0xeceefd8fd98d4505, .force 7 52 (.force 6 5 (.force 3 9 (.fork 15 11 48)))),
    (0x310020000002aea, .force 0 8 (.force 18 30 (.force 16 19 (.fork 48 15 32)))),
    (0x8000, .force 0 8 (.force 7 52 (.force 6 5 (.force 3 9 (.force 1 2 (.force 33 49 (.fork 18 30 48))))))),
    (0x1000000000000, .force 0 8 (.force 18 30 (.force 19 16 (.force 51 34 (.force 3 35 (.force 6 9 (.fork 7 5 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004521000_1080004022200000 : Winning 27 0x2004521000 0x1080004022200000 :=
  nodePacked 4 0 false
    [(0xef6fff8fd98def6f, .fork 52 7 36),
    (0x10001000000080, .force 0 8 (.force 48 15 (.force 16 32 (.fork 18 19 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600011_1011004000010020 : Winning 27 0x2004600011 0x1011004000010020 :=
  nodePacked 56 1 false
    [(0x66e6ea9fe09eeece, .force 8 12 (.force 24 40 (.force 25 27 (.fork 42 59 63)))),
    (0x80811001b001100, .force 41 11 (.force 1 61 (.force 2 3 (.fork 42 62 63)))),
    (0x8000040000000000, .force 8 12 (.force 24 40 (.force 25 27 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 41 1 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_400400000d080 : Winning 27 0x2004600018 0x400400000d080 :=
  nodePacked 13 0 false
    [(0xcfd3fd9ff99f0d45, .force 5 53 (.force 1 9 (.fork 41 60 61))),
    (0x3020020000000222, .force 25 49 (.force 23 20 (.force 31 16 (.fork 19 27 28))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004602018_400400200d080,
     moveForcesPacked 25 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006601082_111002000000a808),
     True.intro⟩

public theorem win_2004600018_400400000e080 : Winning 27 0x2004600018 0x400400000e080 :=
  nodePacked 12 0 false
    [(0x80000c0000900101, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x7ffbf39ffb0f0e66, .force 0 8 (.force 23 20 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_4004002005080 : Winning 27 0x2004600018 0x4004002005080 :=
  nodePacked 51 0 false
    [(0xfff3ed9739900f67, .force 19 35 (.force 16 31 (.fork 18 17 30))),
    (0x1208c00f2000, .force 15 48 (.force 5 53 (.force 0 10 (.force 2 1 (.fork 42 62 63)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004681001_b004002012000,
     True.intro⟩

public theorem win_2004600018_c004002004080 : Winning 27 0x2004600018 0xc004002004080 :=
  nodePacked 12 0 false
    [(0xfff2ff1db19b2f67, .force 48 15 (.fork 18 30 33)),
    (0x8248048000, .force 23 20 (.force 63 43 (.fork 0 8 42)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601018_d004002004080,
     True.intro⟩

public theorem win_2004600021_21070000000400 : Winning 27 0x2004600021 0x21070000000400 :=
  nodePacked 43 1 false
    [(0x6a4ef00ffb0ffb0e, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x119000d0000000d0, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x100000, .force 16 31 (.force 7 52 (.force 18 30 (.force 17 19 (.force 34 51 (.force 50 2 (.force 38 14 (.fork 6 4 54)))))))),
    (0x800000, .force 31 16 (.force 7 52 (.force 30 18 (.force 4 6 (.force 29 28 (.force 12 8 (.force 63 46 (.force 15 47 (.force 14 13 (.fork 38 50 55))))))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2407201000_44d008008000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2407201000_8445008008000,
     True.intro⟩

public theorem win_2004600021_210e0000000400 : Winning 27 0x2004600021 0x210e0000000400 :=
  nodePacked 40 1 false
    [(0x6bdef0dffb0ffbde, .fork 20 23 60),
    (0x100000, .force 7 52 (.force 4 6 (.force 8 12 (.force 31 16 (.force 55 38 (.force 23 39 (.force 27 19 (.fork 24 25 56)))))))),
    (0x800000, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 24 60))))),
    (0x1000000000000000, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24)))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406200021_421444000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406200021_8021444000000400,
     True.intro⟩

public theorem win_2004600021_421060000000400 : Winning 27 0x2004600021 0x421060000000400 :=
  nodePacked 63 1 false
    [(0x6a4ef00ffb0ffb0e, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x119000d0000000d0, .force 20 23 (.force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x900000, .force 7 52 (.force 4 6 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_100400200b001_880e000004004000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_100400200b001_808e000004004000,
     True.intro⟩

public theorem win_2004600021_8021060000000400 : Winning 27 0x2004600021 0x8021060000000400 :=
  nodePacked 58 1 false
    [(0x6a4ef00ffb0ffb0e, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x119000d0000000d0, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x100000, .force 18 30 (.force 16 31 (.force 17 19 (.force 34 51 (.force 50 2 (.force 54 62 (.fork 38 6 14))))))),
    (0x800000, .force 7 52 (.force 18 30 (.force 6 4 (.force 54 38 (.force 50 62 (.force 34 2 (.force 17 51 (.fork 16 19 31))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_500e408000_122a001001000,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_500e408000_102a201001000,
     True.intro⟩

public theorem win_2004600024_2000000000e440 : Winning 27 0x2004600024 0x2000000000e440 :=
  nodePacked 12 0 false
    [(0xc000040000000001, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0x3fdfbbdf0b9a0b9a, .force 30 18 (.force 42 62 (.force 63 0 (.force 29 46 (.fork 31 16 28))))),
    (0x4000f0050000, .force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600030_b0000040000201 : Winning 27 0x2004600030 0xb0000040000201 :=
  nodePacked 54 1 false
    [(0xff0fff9fbb9ffd0e, .fork 6 7 38),
    (0x4000000040, .force 20 23 (.force 48 15 (.force 16 31 (.force 28 24 (.force 19 25 (.force 18 17 (.force 3 33 (.force 51 35 (.fork 60 41 57))))))))),
    (0x80, .force 15 48 (.force 38 6 (.force 14 50 (.force 12 13 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600041_48000000180028 : Winning 27 0x2004600041 0x48000000180028 :=
  nodePacked 35 1 false
    [(0xedb6ff5673867716, .force 48 15 (.fork 16 31 32)),
    (0x1008188018880, .force 42 63 (.force 2 62 (.fork 10 14 58)))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620108_400020841011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620108_8000000020841011,
     True.intro⟩

public theorem win_2004600041_48000800100028 : Winning 27 0x2004600041 0x48000800100028 :=
  nodePacked 19 1 false
    [(0xedb7ffd73b80ff96, .force 18 30 (.fork 16 17 31)),
    (0xc0070000, .force 42 63 (.force 2 62 (.fork 10 14 58)))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620018_400020841101,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620018_8000000020841101,
     True.intro⟩

public theorem win_2004600041_248000000100028 : Winning 27 0x2004600041 0x248000000100028 :=
  nodePacked 60 1 false
    [(0xedb6ffd67b867f96, .force 16 31 (.fork 48 15 32)),
    (0x1000180018000, .force 42 63 (.force 2 62 (.fork 10 14 58)))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_6002a08001_b000018000100020,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_6002a08001_d000018000100020,
     True.intro⟩

public theorem win_2004600041_1048000000100028 : Winning 27 0x2004600041 0x1048000000100028 :=
  nodePacked 57 1 false
    [(0xedb6ffd67b867f96, .force 16 31 (.fork 48 15 32)),
    (0x180018000, .force 42 63 (.force 10 58 (.fork 2 14 62))),
    (0x1000000000000, .force 16 31 (.force 52 7 (.force 18 30 (.force 42 63 (.force 58 10 (.force 19 17 (.force 59 56 (.fork 25 8 28))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6242200001_1011200000028020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6242200001_1101200000028020,
     True.intro⟩

public theorem win_2004600041_1240000000100028 : Winning 27 0x2004600041 0x1240000000100028 :=
  nodePacked 51 1 false
    [(0x92f3dffb0fbb92, .force 42 63 (.force 10 58 (.fork 2 14 62))),
    (0xed250c0000804404, .force 17 34 (.force 16 31 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600048_20004010008021 : Winning 27 0x2004600048 0x20004010008021 :=
  nodePacked 10 1 false
    [(0xbbdffb9feb9f0b92, .force 2 14 (.fork 42 58 62)),
    (0x4400040000007004, .force 18 30 (.force 48 33 (.force 52 7 (.fork 60 41 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600048_20004010008401 : Winning 27 0x2004600048 0x20004010008401 :=
  nodePacked 5 1 false
    [(0xffcfff9feb9f7b06, .fork 7 4 52),
    (0x10000000000090, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600048_20004080008021 : Winning 27 0x2004600048 0x20004080008021 :=
  nodePacked 10 1 false
    [(0x3bdf7b9f7b9f0b92, .force 2 14 (.fork 42 58 62)),
    (0x4400040000007004, .force 52 7 (.force 60 41 (.force 48 56 (.fork 18 30 33))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600448_20804080008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600448_8020004080008021,
     True.intro⟩

public theorem win_2004600048_20004080008401 : Winning 27 0x2004600048 0x20004080008401 :=
  nodePacked 5 1 false
    [(0x7fcf7f9f7b9f7b06, .fork 7 4 52),
    (0x10000000000090, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600068_20804080008401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600068_8020004080008401,
     True.intro⟩

public theorem win_2004600048_20804080008001 : Winning 27 0x2004600048 0x20804080008001 :=
  nodePacked 63 1 false
    [(0x7fdf779f7b0f7b96, .fork 23 20 43),
    (0x80000900000, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6002308001_1009000407000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6002308001_1008001407000,
     True.intro⟩

public theorem win_2004600048_8020004080008001 : Winning 27 0x2004600048 0x8020004080008001 :=
  nodePacked 47 1 false
    [(0xbde7b9e7b9e3b92, .force 42 32 (.force 2 62 (.fork 10 14 58))),
    (0x7000040100014004, .force 12 9 (.force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 18 30 33))))))]
    [5, 10, 48, 58] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6002304001_100900040b000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6002304001_100800140b000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6002304001_900800040b000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6002304001_100800840b000,
     True.intro⟩

public theorem win_2004600060_20004010008011 : Winning 27 0x2004600060 0x20004010008011 :=
  nodePacked 12 1 false
    [(0xecceed95a99b6d06, .force 3 9 (.force 52 7 (.force 60 41 (.force 48 56 (.fork 18 30 33))))),
    (0x300020000000080, .force 3 9 (.force 16 31 (.force 23 20 (.force 63 43 (.force 18 30 (.force 29 46 (.fork 17 19 25))))))),
    (0x1011100a42040000, .force 9 3 (.force 1 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 2 14 (.fork 42 58 62)))))))]
    [3, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601060_20004010008019,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601060_20004010008211,
     True.intro⟩

public theorem win_2004600060_20004010008081 : Winning 27 0x2004600060 0x20004010008081 :=
  nodePacked 27 1 false
    [(0xefdffe9f62067716, .force 23 20 (.fork 31 16 19)),
    (0x1000010080090000, .force 25 24 (.force 20 23 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))),
    (0x900000, .force 16 31 (.force 25 24 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))]
    [3, 11, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600060_20004010008089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600060_20004010008881,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600060_20004011008081,
     True.intro⟩

public theorem win_2004600060_20004080008011 : Winning 27 0x2004600060 0x20004080008011 :=
  nodePacked 12 1 false
    [(0x6cce6d95399b6d06, .force 3 9 (.force 52 7 (.force 60 41 (.force 48 56 (.fork 18 30 33))))),
    (0x300020000000080, .force 3 9 (.force 18 30 (.force 20 23 (.force 48 33 (.force 24 36 (.force 28 16 (.fork 25 19 27))))))),
    (0x1011100a42040000, .force 9 3 (.force 1 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 2 14 (.fork 42 58 62)))))))]
    [3, 9, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601060_20004080008019,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601060_20004080008211,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601060_20804080008011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601060_8020004080008011,
     True.intro⟩

public theorem win_20046000a0_30020000808800 : Winning 27 0x20046000a0 0x30020000808800 :=
  nodePacked 38 0 false
    [(0xff0ffd9ffb1f770f, .fork 6 4 54),
    (0x80000000000010, .force 54 6 (.force 18 30 (.force 50 14 (.force 2 34 (.fork 62 42 58))))),
    (0x40000000000040, .force 55 4 (.force 18 30 (.force 16 31 (.force 19 17 (.force 36 39 (.force 28 25 (.force 24 20 (.force 48 12 (.force 3 33 (.force 51 35 (.fork 50 14 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20046000c0_50020000100018 : Winning 27 0x20046000c0 0x50020000100018 :=
  nodePacked 36 0 false
    [(0x8400840180010021, .force 38 39 (.force 50 14 (.force 48 15 (.force 51 49 (.fork 12 24 25))))),
    (0x7b8e79ce7b8e7f06, .force 53 5 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 63 42 58))))),
    (0x1000000008000, .force 38 39 (.force 14 50 (.force 2 10 (.force 62 42 (.fork 30 18 46)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200c630000_400e0880001,
     True.intro⟩

public theorem win_2004600120_20000000001219 : Winning 27 0x2004600120 0x20000000001219 :=
  nodePacked 6 1 false
    [(0xbb0bbb9fbb9ba880, .force 38 54 (.force 14 50 (.force 2 10 (.force 62 42 (.fork 30 18 46))))),
    (0x4404440040004400, .force 23 20 (.force 31 16 (.force 27 19 (.force 38 54 (.force 39 36 (.force 52 7 (.fork 15 48 51))))))),
    (0xd0004000040000, .force 16 31 (.force 20 23 (.force 24 28 (.force 56 40 (.force 41 11 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 25 13 27)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600160_2000000000121b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600160_2000000000121d,
     True.intro⟩

public theorem win_2004600120_20000000001251 : Winning 27 0x2004600120 0x20000000001251 :=
  nodePacked 3 1 false
    [(0xffdeffddbb9b6c86, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 16 31 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600210_280020002800080 : Winning 27 0x2004600210 0x280020002800080 :=
  nodePacked 39 0 false
    [(0xed7edd0db81b6d27, .force 18 30 (.force 48 15 (.force 3 33 (.force 12 6 (.fork 36 24 38))))),
    (0x1000000008008, .force 18 30 (.force 38 36 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))),
    (0x1000205241041040, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600440_4000008b80 : Winning 27 0x2004600440 0x4000008b80 :=
  nodePacked 3 0 false
    [(0xbbfffb9ffb9f3033, .force 42 58 (.fork 2 14 62)),
    (0x4400040000004004, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600440_44010008021 : Winning 27 0x2004600440 0x44010008021 :=
  nodePacked 29 1 false
    [(0x6fff1b9b09907b9e, .force 16 31 (.force 18 30 (.fork 17 19 25))),
    (0x20b0000, .force 14 2 (.force 20 23 (.force 30 18 (.force 46 62 (.force 12 63 (.force 3 9 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))))))),
    (0x8000000040040000, .force 2 14 (.force 20 23 (.force 25 17 (.force 13 49 (.force 24 27 (.force 45 61 (.force 52 7 (.force 36 4 (.force 12 48 (.force 3 9 (.fork 41 33 60))))))))))),
    (0x800080000000, .force 25 17 (.force 13 49 (.force 2 14 (.force 18 30 (.force 23 20 (.force 45 61 (.force 33 41 (.force 3 48 (.force 12 9 (.fork 63 43 46)))))))))),
    (0x1000200000000000, .force 16 31 (.force 17 25 (.fork 18 19 30)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00600_70000088021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00600_e0000088021,
     True.intro⟩

public theorem win_2004600440_44080008021 : Winning 27 0x2004600440 0x44080008021 :=
  nodePacked 63 1 false
    [(0x6ffe90980b0a7b96, .force 23 20 (.force 18 30 (.force 3 43 (.force 33 48 (.fork 41 45 60))))),
    (0x1001230310010000, .force 14 2 (.force 30 18 (.force 46 62 (.force 12 29 (.force 3 9 (.fork 23 20 43)))))),
    (0x100000, .force 14 2 (.force 30 18 (.force 46 62 (.force 12 29 (.force 52 7 (.force 3 9 (.force 60 41 (.force 48 56 (.force 24 36 (.force 25 27 (.fork 28 19 44))))))))))),
    (0x80000000000, .force 14 2 (.force 30 18 (.force 46 62 (.force 12 29 (.force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.force 60 56 (.fork 3 9 41))))))))))]
    [3, 18, 23, 29, 30, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508000_1001002001205000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508000_41002001205000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508000_1002041205000,
     moveForcesPacked 30 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508040_41002001205400),
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508000_1002001205040,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508000_21002001205000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5006508000_1002001205020,
     True.intro⟩

public theorem win_2004600440_804080008021 : Winning 27 0x2004600440 0x804080008021 :=
  nodePacked 63 1 false
    [(0x3bff7b9f7b9f3b9a, .force 42 58 (.fork 2 14 62)),
    (0x4400040000004004, .force 23 20 (.force 18 30 (.force 3 43 (.force 33 48 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600440_8000004080008021 : Winning 27 0x2004600440 0x8000004080008021 :=
  nodePacked 47 1 false
    [(0x7bff7b9e7b9f7b9e, .fork 42 32 58),
    (0x400040100000000, .force 14 2 (.force 30 18 (.force 46 62 (.force 45 44 (.force 41 33 (.force 11 56 (.force 9 8 (.fork 3 12 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600840_804080008088 : Winning 27 0x2004600840 0x804080008088 :=
  nodePacked 63 0 false
    [(0x4400040000004405, .force 23 20 (.force 5 53 (.force 41 56 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x2, .force 42 0 (.force 2 62 (.fork 10 14 58))),
    (0x3bff7b9f7b9f3330, .force 42 0 (.force 10 58 (.fork 2 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_4003008088 : Winning 27 0x2004601010 0x4003008088 :=
  nodePacked 11 0 false
    [(0x101, .force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 52 36 (.force 56 41 (.fork 60 44 48))))))),
    (0x76fe7a9c789a6666, .force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))),
    (0x8801850380050000, .force 5 53 (.force 8 0 (.force 9 10 (.force 1 13 (.fork 41 56 61))))),
    (0x100000000000000, .force 5 53 (.force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.fork 0 8 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_4003008880 : Winning 27 0x2004601010 0x4003008880 :=
  nodePacked 3 0 false
    [(0xeffedd9db89b6767, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x1001220240040000, .force 23 20 (.force 63 43 (.fork 0 8 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_1004003000081 : Winning 27 0x2004601010 0x1004003000081 :=
  nodePacked 32 1 false
    [(0x77fe3b9808806246, .force 30 18 (.force 31 16 (.force 47 42 (.force 63 15 (.fork 29 28 46))))),
    (0x6500e0c28, .force 20 23 (.force 31 16 (.force 36 52 (.force 44 40 (.force 47 42 (.force 46 45 (.fork 63 15 29))))))),
    (0x800c40000008100, .force 5 53 (.force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 36 52 (.fork 44 40 60))))))),
    (0x80000000a0010000, .force 20 23 (.force 30 18 (.force 36 52 (.force 44 40 (.force 47 42 (.force 60 28 (.fork 45 15 46))))))),
    (0x100000, .force 5 53 (.force 30 18 (.force 31 16 (.force 28 29 (.force 47 42 (.force 60 44 (.fork 15 45 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601010_7004002000080 : Winning 27 0x2004601010 0x7004002000080 :=
  nodePacked 51 0 false
    [(0x800040000000101, .force 20 23 (.force 52 36 (.force 53 5 (.force 16 31 (.force 28 24 (.force 60 44 (.fork 54 55 57))))))),
    (0xf7f0bb9b3990ee6e, .force 18 30 (.force 0 8 (.force 17 34 (.fork 16 19 31)))),
    (0x4004c00f0000, .force 5 53 (.force 0 8 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601020_20000000000711 : Winning 27 0x2004601020 0x20000000000711 :=
  nodePacked 11 1 false
    [(0xeecefddffb9f604e, .force 48 15 (.force 52 7 (.fork 56 41 60))),
    (0x1111020000008080, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601020_20000000000b11 : Winning 27 0x2004601020 0x20000000000b11 :=
  nodePacked 10 1 false
    [(0x3b9afbdffb9f008a, .force 42 58 (.force 2 62 (.force 14 6 (.fork 15 13 48)))),
    (0xc44504000000e044, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601020_20020002000248 : Winning 27 0x2004601020 0x20020002000248 :=
  nodePacked 57 0 false
    [(0xeddecd9509906d97, .force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.fork 15 45 48))))),
    (0x1000304800028000, .force 20 23 (.force 16 31 (.force 24 28 (.force 36 48 (.fork 52 4 7))))),
    (0x10002f00d0000, .force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 0 8 (.force 10 15 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601020_220020000000248 : Winning 27 0x2004601020 0x220020000000248 :=
  nodePacked 25 0 false
    [(0xfddcfdcff09f4d97, .force 49 13 (.force 24 27 (.fork 48 15 36))),
    (0x100100900a000, .force 16 31 (.force 17 29 (.fork 18 19 30)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006600028_70004000001240,
     True.intro⟩

public theorem win_2004601040_8004002020081 : Winning 27 0x2004601040 0x8004002020081 :=
  nodePacked 34 1 false
    [(0xbbf0bb9bb999ab3a, .force 18 30 (.force 2 50 (.force 10 14 (.fork 42 58 62)))),
    (0x4407440040044404, .force 3 9 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 60 41 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601040_8004402000081 : Winning 27 0x2004601040 0x8004402000081 :=
  nodePacked 17 1 false
    [(0xfff7bb9b3990ef3e, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 3 9 (.force 41 60 (.force 1 61 (.fork 33 45 49))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621040_8044402000081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004621040_8404402000081,
     True.intro⟩

public theorem win_2004601040_20004002008088 : Winning 27 0x2004601040 0x20004002008088 :=
  nodePacked 11 0 false
    [(0x1000001102005, .force 16 31 (.force 18 30 (.force 17 19 (.force 41 56 (.force 1 61 (.fork 33 45 49)))))),
    (0x2000220200060002, .force 16 31 (.force 20 23 (.force 24 28 (.force 48 36 (.force 0 32 (.force 8 4 (.fork 40 56 60))))))),
    (0xdededd9d08804730, .force 30 18 (.force 31 16 (.force 29 28 (.force 41 56 (.force 61 1 (.fork 45 13 33)))))),
    (0xd0090000, .force 41 56 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 62 60 (.fork 42 0 2))))))),
    (0x20000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 60 44 (.force 0 40 (.force 32 48 (.fork 42 47 63))))))),
    (0x100000000000000, .force 30 18 (.force 31 16 (.force 29 28 (.force 63 46 (.force 42 0 (.force 2 62 (.fork 10 14 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004602010_400400200d000 : Winning 27 0x2004602010 0x400400200d000 :=
  nodePacked 51 0 false
    [(0xffc3ff9ff99f0f0f, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 23 20 (.force 31 16 (.force 19 27 (.force 18 30 (.force 3 35 (.force 33 48 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604040_4044400040000008 : Winning 27 0x2004604040 0x4044400040000008 :=
  nodePacked 58 0 false
    [(0xbbbbbbdfbb9fbbb3, .fork 10 2 42),
    (0x40000000404, .force 53 5 (.fork 48 15 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004608010_1011004040000020 : Winning 27 0x2004608010 0x1011004040000020 :=
  nodePacked 56 0 false
    [(0x10109900001, .force 41 11 (.force 16 31 (.force 33 45 (.force 1 61 (.force 17 49 (.force 19 18 (.fork 25 28 29))))))),
    (0xee06ec1422027746, .force 23 20 (.force 11 41 (.force 31 16 (.force 7 3 (.force 39 55 (.fork 27 19 51)))))),
    (0xe0128a00000888, .force 31 16 (.force 63 47 (.force 23 20 (.force 27 19 (.force 24 25 (.force 8 40 (.fork 0 12 42))))))),
    (0x80000900d0000, .force 41 11 (.force 33 45 (.force 1 61 (.force 49 17 (.force 13 25 (.force 12 14 (.force 0 8 (.force 2 3 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004608040_1004080000488 : Winning 27 0x2004608040 0x1004080000488 :=
  nodePacked 25 0 false
    [(0xcdd0df9d19995b35, .force 13 49 (.force 29 17 (.force 45 61 (.fork 30 18 60)))),
    (0x2220000020020002, .force 13 49 (.force 12 14 (.force 28 19 (.force 60 44 (.fork 30 18 45))))),
    (0x2200000002000, .force 17 29 (.force 18 30 (.force 28 19 (.force 27 24 (.force 51 39 (.force 0 34 (.force 42 63 (.force 8 59 (.force 12 4 (.force 60 44 (.fork 20 23 40))))))))))),
    (0x1000000040000000, .force 5 53 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))),
    (0x200000000, .force 18 30 (.force 5 53 (.force 19 28 (.force 29 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))),
    (0xc000000000000, .force 17 29 (.force 49 13 (.force 30 18 (.force 33 1 (.fork 45 41 60)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006608040_1004080040488,
     True.intro⟩

public theorem win_2004608040_1804000040088 : Winning 27 0x2004608040 0x1804000040088 :=
  nodePacked 33 0 false
    [(0x4000040100014405, .force 5 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x3bde7b9cfb9a3b12, .force 5 53 (.force 10 0 (.force 2 14 (.fork 42 58 62)))),
    (0x8420000000000020, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.fork 45 41 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620010_400020041101 : Winning 27 0x2004620010 0x400020041101 :=
  nodePacked 63 1 false
    [(0x7fefbfcfdb09ee6e, .force 20 23 (.fork 52 7 36)),
    (0x10001000900080, .force 31 16 (.fork 15 47 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620010_3000002000000b : Winning 27 0x2004620010 0x3000002000000b :=
  nodePacked 2 5 false
    [(0xff0fffdf0b90ffe0, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 38 55 (.force 54 6 (.force 50 14 (.fork 62 42 58)))),
    (0x40000000000000, .force 55 38 (.force 16 31 (.fork 18 19 30)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620014_b000002000000b,
     True.intro⟩

end TicTacToe.Qubic
