module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_341041_14044404000 : Winning 27 0x341041 0x14044404000 :=
  nodePacked 50 1 false
    [(0x40000020e, .force 4 8 (.force 5 7 (.force 42 63 (.force 36 52 (.force 37 53 (.force 32 47 (.fork 48 16 24))))))),
    (0xbffbbebbbb8badb0, .force 3 9 (.fork 2 1 34))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206011102_80500000004000d,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206011102_80100040004000d,
     True.intro⟩

public theorem win_341041_4014044400000 : Winning 27 0x341041 0x4014044400000 :=
  nodePacked 14 1 false
    [(0xfffbfebfbb8b0b9a, .force 15 13 (.fork 10 2 5)),
    (0xa424, .force 3 9 (.force 48 33 (.force 16 32 (.fork 24 28 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_344011_4000440044400000 : Winning 27 0x344011 0x4000440044400000 :=
  nodePacked 2 1 false
    [(0xbfbfbbbbbb8b0a8a, .force 10 6 (.force 15 5 (.fork 12 8 13))),
    (0x4000000000b160, .force 3 1 (.force 48 33 (.force 52 36 (.fork 60 40 56)))),
    (0x400000000, .force 38 55 (.force 10 6 (.force 15 5 (.fork 12 8 13)))),
    (0x4000000000, .force 34 50 (.force 3 1 (.force 12 8 (.fork 6 9 10))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_344015_4000440044400400,
     True.intro⟩

public theorem win_361001_b00020000000a : Winning 27 0x361001 0xb00020000000a :=
  nodePacked 50 2 false
    [(0xfff0fffdcd00eff4, .force 19 16 (.force 25 29 (.fork 22 23 28))),
    (0x32c10000, .force 4 8 (.force 38 55 (.force 34 2 (.fork 42 46 63))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206003102_2000222020200020,
     True.intro⟩

public theorem win_50110c_1101010001000001 : Winning 27 0x50110c 0x1101010001000001 :=
  nodePacked 52 1 false
    [(0xeeeeeecefeaeec02, .force 4 36 (.force 6 9 (.fork 7 5 37))),
    (0x1030000002f0, .force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_222c0000a_2000222000202020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_222c0000a_2020222000202000,
     True.intro⟩

public theorem win_50110c_1110010001000001 : Winning 27 0x50110c 0x1110010001000001 :=
  nodePacked 48 1 false
    [(0xe6fab7eca7eef2, .force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))),
    (0xee08044812080000, .force 18 33 (.force 26 30 (.force 6 9 (.force 15 37 (.fork 14 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501221_10007000000090 : Winning 27 0x501221 0x10007000000090 :=
  nodePacked 39 1 false
    [(0x8000000000e402, .force 21 23 (.force 3 6 (.fork 60 40 41))),
    (0xff6fff0fff8f094c, .force 15 10 (.fork 13 1 14))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_220209600_2000222002002002,
     True.intro⟩

public theorem win_501221_1000b000000090 : Winning 27 0x501221 0x1000b000000090 :=
  nodePacked 38 1 false
    [(0xff2fff0fff2fed06, .fork 6 3 54),
    (0xc0000000000048, .force 23 21 (.force 15 10 (.fork 13 1 14)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_602200209_222002000002022,
     True.intro⟩

public theorem win_50800d_1044400000042 : Winning 27 0x50800d 0x1044400000042 :=
  nodePacked 46 4 false
    [(0xeffeb8bbffaf7fb0, .fork 60 40 41),
    (0x1000030000000000, .force 5 10 (.force 21 23 (.force 37 53 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50800d_1444000000042 : Winning 27 0x50800d 0x1444000000042 :=
  nodePacked 34 4 false
    [(0xeffeb8bbffaf7fb0, .fork 60 40 41),
    (0x1000030000000000, .force 5 10 (.force 21 23 (.force 37 53 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508019_1011004000200040 : Winning 27 0x508019 0x1011004000200040 :=
  nodePacked 56 1 false
    [(0xeeceff9fff8f6006, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x20002000000ea0, .force 2 1 (.force 42 62 (.force 8 12 (.force 25 59 (.force 28 19 (.fork 24 16 40)))))),
    (0x1100, .force 2 1 (.force 42 62 (.force 11 7 (.force 10 5 (.fork 26 41 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5080c8_1000010000000e01 : Winning 27 0x5080c8 0x1000010000000e01 :=
  nodePacked 8 1 false
    [(0xefeffecfffaf7006, .force 52 37 (.fork 4 5 36)),
    (0x10003000000030, .force 23 21 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508188_1000000000201811 : Winning 27 0x508188 0x1000000000201811 :=
  nodePacked 63 1 false
    [(0x6f77673767076666, .force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))),
    (0x8808808080000, .force 43 23 (.force 37 52 (.force 48 26 (.force 53 58 (.force 33 18 (.force 41 45 (.force 42 40 (.force 2 62 (.force 25 59 (.force 57 9 (.fork 49 13 61))))))))))),
    (0x80000000, .force 23 43 (.force 55 39 (.force 59 51 (.force 25 42 (.force 28 19 (.force 24 16 (.force 26 27 (.fork 37 48 52))))))))]
    [23, 28, 38, 43, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1802e00008_802e000180000,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1802e00008_802e200100000,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1802e00008_802e000108000,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1802e00008_802e010100000,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1802e00008_822e000100000,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1802e00008_802e008100000,
     True.intro⟩

public theorem win_508188_1000000010001811 : Winning 27 0x508188 0x1000000010001811 :=
  nodePacked 44 1 false
    [(0x6777673767076666, .force 23 21 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))),
    (0x8808880088080000, .force 37 52 (.force 48 26 (.force 33 18 (.force 41 45 (.force 38 35 (.force 39 36 (.fork 23 21 55))))))),
    (0x200000, .force 37 52 (.force 48 26 (.force 33 18 (.force 41 45 (.force 38 35 (.force 39 36 (.force 27 51 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))))))),
    (0x8000800000, .force 37 52 (.force 48 26 (.force 33 18 (.force 41 45 (.force 35 38 (.force 32 34 (.force 40 36 (.fork 42 43 47)))))))),
    (0x4800000000, .force 23 21 (.force 55 39 (.force 37 52 (.force 63 43 (.force 47 31 (.force 42 32 (.fork 59 25 51))))))),
    (0x80000000000000, .force 37 52 (.force 48 26 (.force 33 18 (.force 41 45 (.force 38 35 (.force 39 36 (.force 27 51 (.force 23 21 (.force 31 19 (.fork 63 43 47))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508188_1000100000001811 : Winning 27 0x508188 0x1000100000001811 :=
  nodePacked 28 1 false
    [(0xeeeeefcf6a0e6666, .force 16 24 (.force 21 23 (.force 37 52 (.fork 26 31 48)))),
    (0x111003085010000, .force 19 25 (.force 51 35 (.force 23 21 (.fork 39 27 55)))),
    (0xa00000, .force 24 16 (.force 25 19 (.force 37 52 (.fork 26 27 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509005_8000040000802018 : Winning 27 0x509005 0x8000040000802018 :=
  nodePacked 43 1 false
    [(0x8c8004802084662, .force 60 40 (.force 30 45 (.force 26 18 (.force 28 44 (.force 16 24 (.fork 48 32 37)))))),
    (0x6737e2b7ed270980, .force 10 5 (.force 6 14 (.force 38 54 (.force 25 51 (.force 60 40 (.fork 28 19 44)))))),
    (0x1000110010000000, .force 10 5 (.force 6 14 (.force 38 54 (.force 51 25 (.force 34 17 (.force 18 50 (.force 26 30 (.force 37 48 (.fork 39 27 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50900a_1000030000002081 : Winning 27 0x50900a 0x1000030000002081 :=
  nodePacked 42 2 false
    [(0x6db7b0bbdd0f4d34, .force 6 9 (.force 23 21 (.force 38 54 (.force 63 43 (.fork 46 29 34))))),
    (0x240004402000240, .force 2 62 (.force 23 21 (.force 63 43 (.force 31 47 (.force 29 46 (.force 30 28 (.force 26 18 (.force 58 10 (.fork 48 37 53))))))))),
    (0x8008480020a00000, .force 6 9 (.force 62 2 (.force 54 38 (.force 58 50 (.force 26 10 (.force 18 30 (.fork 48 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50900a_1000070000002001 : Winning 27 0x50900a 0x1000070000002001 :=
  nodePacked 43 2 false
    [(0x6ffff0ffff0f4ff4, .fork 23 21 63),
    (0x200000, .force 63 23 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51))))),
    (0x800000, .force 7 11 (.force 6 9 (.force 4 5 (.fork 52 36 37)))),
    (0x8000000000000000, .force 21 23 (.force 7 11 (.force 37 52 (.force 5 53 (.fork 6 4 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50900a_10000b0000002001 : Winning 27 0x50900a 0x10000b0000002001 :=
  nodePacked 42 2 false
    [(0xe4eff0cff1af4004, .force 7 11 (.force 6 9 (.force 4 5 (.fork 52 36 37)))),
    (0x91000300c000db0, .force 6 9 (.force 21 23 (.force 38 54 (.force 46 34 (.force 29 63 (.fork 25 17 51)))))),
    (0x200000002000240, .force 7 11 (.force 21 23 (.force 37 52 (.force 47 32 (.force 31 63 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509011_70004000000140 : Winning 27 0x509011 0x70004000000140 :=
  nodePacked 55 1 false
    [(0xef0ffc0fff0f6006, .force 23 21 (.force 7 39 (.force 3 11 (.fork 60 40 41)))),
    (0x2b000a00ea8, .force 14 13 (.force 60 40 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))),
    (0x1000010000000000, .force 23 21 (.force 39 7 (.force 51 27 (.force 63 59 (.force 43 3 (.fork 47 31 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509018_1008004000020041 : Winning 27 0x509018 0x1008004000020041 :=
  nodePacked 34 1 false
    [(0xeda7ff8bffad6726, .force 7 11 (.fork 52 36 37)),
    (0x10003000000880, .force 23 21 (.force 63 43 (.force 31 47 (.force 29 46 (.force 28 30 (.fork 19 25 27))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a09081_8021002000040028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a09081_8401002000040028,
     True.intro⟩

public theorem win_509018_1008004400000041 : Winning 27 0x509018 0x1008004400000041 :=
  nodePacked 17 1 false
    [(0xeda7bb8bffad6726, .force 7 11 (.fork 52 36 37)),
    (0x10003000000880, .force 23 21 (.force 63 43 (.force 46 29 (.force 14 13 (.force 30 62 (.force 18 26 (.force 19 16 (.fork 31 27 47))))))))]
    [42, 46, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_529018_1008044400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_529018_1008404400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_529018_1048004400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_529018_1208004400000041,
     True.intro⟩

public theorem win_509018_1048004000000041 : Winning 27 0x509018 0x1048004000000041 :=
  nodePacked 57 1 false
    [(0xeda7ff8bffad6726, .force 7 11 (.fork 52 36 37)),
    (0x10003000000880, .force 23 21 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.fork 19 25 27))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106a08080_8000842080400004,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106a08080_c000842080400000,
     True.intro⟩

public theorem win_509018_1208004000000041 : Winning 27 0x509018 0x1208004000000041 :=
  nodePacked 54 1 false
    [(0xeda7ff8bffad6726, .force 7 11 (.fork 52 36 37)),
    (0x10003000000880, .force 23 21 (.force 14 13 (.force 63 43 (.force 31 47 (.force 29 46 (.force 28 30 (.fork 19 25 27)))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_105600101_1842002012000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_105600101_3842002010000,
     True.intro⟩

public theorem win_50d001_8000040000802018 : Winning 27 0x50d001 0x8000040000802018 :=
  nodePacked 43 1 false
    [(0x44004000000666, .force 60 40 (.force 30 45 (.force 26 18 (.force 48 37 (.force 28 44 (.fork 24 16 36)))))),
    (0x4fbbd2bf9b2b0980, .force 10 5 (.force 6 2 (.force 38 54 (.force 60 40 (.force 30 45 (.fork 26 18 50)))))),
    (0x2000200064040000, .force 60 40 (.force 10 5 (.force 6 2 (.force 28 44 (.force 38 54 (.fork 25 19 51)))))),
    (0x1000010000000000, .force 10 5 (.force 6 2 (.force 38 54 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_519001_1002084200020 : Winning 27 0x519001 0x1002084200020 :=
  nodePacked 53 1 false
    [(0xefdeeedf6a8e6fde, .force 60 40 (.fork 28 24 44)),
    (0x11000000, .force 14 13 (.force 60 40 (.force 30 45 (.force 62 46 (.force 2 42 (.fork 3 1 41)))))),
    (0x1000110000000000, .force 4 8 (.force 52 36 (.force 54 55 (.force 38 6 (.force 25 51 (.fork 28 19 24))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_549001_1022204000008 : Winning 27 0x549001 0x1022204000008 :=
  nodePacked 45 1 false
    [(0xeefedcddbbab67f6, .fork 60 30 40),
    (0x1000010040000000, .force 13 14 (.force 29 61 (.force 21 23 (.fork 63 42 46))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_245001009_1000222000408080,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_245001009_1010222000408000,
     True.intro⟩

public theorem win_549001_1202204000008 : Winning 27 0x549001 0x1202204000008 :=
  nodePacked 41 1 false
    [(0xa004084000a06622, .force 60 40 (.force 28 44 (.force 16 24 (.fork 19 17 25)))),
    (0x5ffad59dfb0b09d4, .force 13 14 (.force 21 23 (.force 1 61 (.fork 5 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5c1008_1000110110800000 : Winning 27 0x5c1008 0x1000110110800000 :=
  nodePacked 36 0 false
    [(0xeffeeeecee23eff7, .fork 48 24 33),
    (0x1000201000000, .force 6 9 (.force 38 54 (.fork 51 25 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5c1008_1000111010800000 : Winning 27 0x5c1008 0x1000111010800000 :=
  nodePacked 32 0 false
    [(0x1000200030001, .force 6 9 (.force 38 54 (.fork 51 25 35))),
    (0xeffeeeecef20eff6, .force 16 17 (.fork 48 0 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_600129_1e44 : Winning 27 0x600129 0x1e44 :=
  nodePacked 14 1 false
    [(0x7ffff3ffff0fa092, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 37 53 (.force 41 60 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600149_8e22 : Winning 27 0x600149 0x8e22 :=
  nodePacked 13 2 false
    [(0x7ffff3ffff0f5094, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 4 12 (.fork 38 54 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_60014a_2e21 : Winning 27 0x60014a 0x2e21 :=
  nodePacked 15 2 false
    [(0xcffffdffff9f5094, .fork 41 60 61),
    (0x2000020000000000, .force 38 54 (.force 55 4 (.force 23 20 (.force 39 7 (.force 51 27 (.fork 63 43 59)))))),
    (0x1000000000000000, .force 38 54 (.force 41 61 (.force 35 44 (.force 51 19 (.force 39 27 (.force 43 47 (.fork 23 20 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6001c8_80004002001011 : Winning 27 0x6001c8 0x80004002001011 :=
  nodePacked 51 1 false
    [(0xef67ec2775076626, .force 19 35 (.force 23 20 (.force 27 31 (.fork 15 11 39)))),
    (0x8800, .force 23 20 (.force 60 41 (.force 57 54 (.force 63 43 (.force 61 62 (.force 53 49 (.fork 37 5 52))))))),
    (0x9088980000, .force 15 11 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52))))),
    (0x120800000000, .force 23 20 (.force 15 11 (.force 27 39 (.force 31 19 (.fork 63 43 47))))),
    (0x1010010000000000, .force 19 35 (.force 15 11 (.force 27 39 (.fork 23 20 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6001c8_88004000001011 : Winning 27 0x6001c8 0x88004000001011 :=
  nodePacked 25 1 false
    [(0x7772ffab0004ae26, .force 28 19 (.force 20 23 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0x50014cd894000, .force 17 29 (.force 41 60 (.force 1 61 (.force 49 33 (.fork 37 13 52))))),
    (0x8000000030100000, .force 59 42 (.force 11 15 (.force 27 43 (.force 26 24 (.fork 41 56 60)))))]
    [17, 59] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1c89008_800c00e004000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1c89008_800d00e000000,
     True.intro⟩

public theorem win_600249_200020004001802 : Winning 27 0x600249 0x200020004001802 :=
  nodePacked 56 2 false
    [(0x7cfff1fffb0fe5b4, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 2 62 (.force 10 14 (.force 38 54 (.force 4 55 (.fork 5 7 15)))))),
    (0x80000c0000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600249_200020004001804 : Winning 27 0x600249 0x200020004001804 :=
  nodePacked 56 1 false
    [(0x7cfff1fffb0fe5b2, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 38 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))),
    (0x80000c0000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600249_300020004001002 : Winning 27 0x600249 0x300020004001002 :=
  nodePacked 11 2 false
    [(0xf0fffdfffb9f6014, .force 15 7 (.fork 10 5 8)),
    (0x85a0, .force 23 20 (.fork 63 42 43))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600529_e00040002008004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600529_d00040002008004,
     True.intro⟩

public theorem win_600249_300020004001004 : Winning 27 0x600249 0x300020004001004 :=
  nodePacked 11 1 false
    [(0xf0fffdfffb9f6012, .force 15 7 (.fork 10 5 8)),
    (0x85a0, .force 23 20 (.fork 63 42 43))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600529_e00040002008002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600529_d00040002008002,
     True.intro⟩

public theorem win_601025_4748 : Winning 27 0x601025 0x4748 :=
  nodePacked 11 1 false
    [(0x3ffffbffff9fa092, .fork 42 62 63),
    (0x4000040000000000, .force 37 53 (.force 52 7 (.force 20 23 (.force 36 4 (.force 48 24 (.fork 60 40 56)))))),
    (0x8000000000000000, .force 37 53 (.force 42 62 (.force 32 47 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 23 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_24800008042 : Winning 27 0x601089 0x24800008042 :=
  nodePacked 44 2 false
    [(0xffefed87ff0f6e24, .force 4 8 (.force 20 23 (.fork 52 36 37))),
    (0x10003000900110, .force 28 60 (.force 25 19 (.force 29 17 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_124000008042 : Winning 27 0x601089 0x124000008042 :=
  nodePacked 35 2 false
    [(0xffefed87ff0f6e24, .force 4 8 (.force 20 23 (.fork 52 36 37))),
    (0x10003000900110, .force 51 19 (.force 17 34 (.force 29 25 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_444000008012 : Winning 27 0x601089 0x444000008012 :=
  nodePacked 34 2 false
    [(0xefffb8bbff0f6f64, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 17 51 (.force 25 29 (.force 28 19 (.fork 60 41 44)))),
    (0x1000020000000000, .force 23 20 (.force 51 17 (.force 55 39 (.fork 63 43 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_40024800000042 : Winning 27 0x601089 0x40024800000042 :=
  nodePacked 44 2 false
    [(0xefbfecb7ef0fef34, .force 20 23 (.fork 60 28 40)),
    (0x1000010010900000, .force 15 11 (.force 37 52 (.fork 5 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_40124000000042 : Winning 27 0x601089 0x40124000000042 :=
  nodePacked 35 2 false
    [(0x7fbfe1b7ff0fef34, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 15 11 (.force 37 52 (.fork 5 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_80044400000810 : Winning 27 0x601089 0x80044400000810 :=
  nodePacked 46 1 false
    [(0x3000020000000006, .force 63 29 (.fork 23 20 43)),
    (0xcf7fb9bbff9fe760, .force 41 60 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_80444000000810 : Winning 27 0x601089 0x80444000000810 :=
  nodePacked 34 1 false
    [(0xef7fb8bbff0fe766, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 1 2 (.force 9 6 (.force 5 13 (.fork 37 52 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601203_248004002000040 : Winning 27 0x601203 0x248004002000040 :=
  nodePacked 60 2 false
    [(0xcdb7fdbffd9fedb4, .fork 41 3 61),
    (0x2000020000000008, .fork 20 23 40)]
    [] (by decide +kernel)
    True.intro

public theorem win_601203_1048004002000040 : Winning 27 0x601203 0x1048004002000040 :=
  nodePacked 57 2 false
    [(0xc00004080008000c, .force 8 4 (.force 10 11 (.fork 5 13 15))),
    (0x2db7fbb7fd97edb0, .force 2 3 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_601405_40204040048 : Winning 27 0x601405 0x40204040048 :=
  nodePacked 48 1 false
    [(0x7ffef3ecea0aebb2, .force 20 23 (.force 24 36 (.fork 16 28 32))),
    (0x8000080110910000, .force 5 15 (.force 37 53 (.force 36 24 (.force 38 39 (.fork 4 8 55))))),
    (0x1001000000, .force 20 23 (.force 5 15 (.force 60 40 (.force 37 53 (.fork 52 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601405_1040004040048 : Winning 27 0x601405 0x1040004040048 :=
  nodePacked 33 1 false
    [(0x2622200040002bb2, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))),
    (0x49dcd9dd9b9b4000, .force 8 4 (.force 5 15 (.force 37 53 (.force 41 45 (.force 1 61 (.fork 9 11 13)))))),
    (0x9000020020000000, .force 4 8 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 15 (.fork 37 52 53)))))),
    (0x2000000000, .force 15 5 (.force 4 8 (.force 38 55 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200601405_1040004048048,
     True.intro⟩

public theorem win_601809_8020008008102 : Winning 27 0x601809 0x8020008008102 :=
  nodePacked 39 2 false
    [(0x7ff7f17ff70f66f4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.force 38 54 (.force 37 36 (.force 5 53 (.fork 7 4 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_8020008008104 : Winning 27 0x601809 0x8020008008104 :=
  nodePacked 39 1 false
    [(0x7ff7f17ff70f66f2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.force 38 54 (.force 37 36 (.force 5 53 (.fork 7 4 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_8028000008102 : Winning 27 0x601809 0x8028000008102 :=
  nodePacked 27 2 false
    [(0x77f7f57ff70f66f4, .force 23 20 (.fork 43 59 63)),
    (0x900000, .force 63 42 (.force 29 46 (.force 25 17 (.force 26 24 (.force 30 18 (.fork 31 16 28)))))),
    (0x8800080000000000, .force 23 20 (.force 31 19 (.force 26 16 (.force 18 30 (.force 48 33 (.fork 24 25 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_8028000008104 : Winning 27 0x601809 0x8028000008104 :=
  nodePacked 27 1 false
    [(0x7ff7f17ff70f66f2, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 63 42 (.force 29 46 (.force 25 17 (.force 26 24 (.force 31 16 (.fork 28 19 30)))))),
    (0x80000c0000000000, .force 6 9 (.force 23 20 (.force 31 19 (.force 26 16 (.force 18 30 (.force 48 33 (.fork 24 25 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_100222000000a0 : Winning 27 0x601809 0x100222000000a0 :=
  nodePacked 45 1 false
    [(0x7fefd1ddff0fe646, .force 4 8 (.force 23 20 (.fork 63 42 43))),
    (0x80000c0000900110, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 29 17 (.force 60 44 (.fork 30 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_102220000000a0 : Winning 27 0x601809 0x102220000000a0 :=
  nodePacked 33 1 false
    [(0x7fefd1ddff0fe646, .force 4 8 (.force 23 20 (.fork 63 42 43))),
    (0x80000c0000900110, .force 6 9 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_2008020008008100 : Winning 27 0x601809 0x2008020008008100 :=
  nodePacked 39 1 false
    [(0xc000040000000006, .force 23 20 (.force 55 7 (.force 38 4 (.fork 6 9 54)))),
    (0x1ff7f97ff79f66f0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_2008028000008100 : Winning 27 0x601809 0x2008028000008100 :=
  nodePacked 27 1 false
    [(0xc000040000000006, .force 6 9 (.force 23 20 (.force 31 19 (.force 26 16 (.force 18 30 (.force 48 33 (.fork 24 25 36))))))),
    (0x1ff7f97ff79f66f0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_4008020008008100 : Winning 27 0x601809 0x4008020008008100 :=
  nodePacked 39 1 false
    [(0x3ff7f17ff70f66f6, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.force 38 54 (.force 37 36 (.force 5 53 (.fork 7 4 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_4008028000008100 : Winning 27 0x601809 0x4008028000008100 :=
  nodePacked 27 1 false
    [(0x37f7f57ff70f66f6, .force 23 20 (.fork 43 59 63)),
    (0x80000900000, .force 2 1 (.force 6 9 (.force 14 10 (.force 38 54 (.force 50 26 (.force 34 18 (.fork 42 46 63))))))),
    (0x8800000000000000, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 24 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_8000020080008102 : Winning 27 0x601809 0x8000020080008102 :=
  nodePacked 47 2 false
    [(0x75277d0f75074404, .force 6 9 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))),
    (0x10003000000090, .force 6 9 (.force 20 23 (.force 38 54 (.force 25 51 (.force 60 40 (.fork 28 19 44)))))),
    (0xac0008000002260, .force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.force 25 19 (.force 27 26 (.force 17 29 (.fork 51 34 38)))))))),
    (0x8000008080000, .force 6 9 (.force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 35 43 (.force 36 37 (.force 48 24 (.force 33 18 (.fork 32 16 34)))))))))),
    (0x2000000, .force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 38 55 (.fork 6 9 54))))))))]
    [20, 23, 38] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10440900a_1020040012801,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10440900a_1020000052801,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10440900a_1024000012801,
     True.intro⟩

public theorem win_601809_80000222000000a0 : Winning 27 0x601809 0x80000222000000a0 :=
  nodePacked 45 1 false
    [(0x240004002002242, .force 4 8 (.force 20 23 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))),
    (0x7d3fdd9dfd9fc404, .force 4 8 (.force 6 9 (.fork 38 54 55))),
    (0x110, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))),
    (0x80000000000000, .force 8 4 (.force 6 9 (.force 23 20 (.force 38 54 (.force 25 51 (.force 59 42 (.force 19 28 (.fork 27 31 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_8000024000008102 : Winning 27 0x601809 0x8000024000008102 :=
  nodePacked 31 2 false
    [(0x7ffaeda66a0e26f4, .force 20 23 (.force 16 26 (.force 48 32 (.fork 24 28 36)))),
    (0x5001104004000, .force 23 20 (.force 19 27 (.force 25 28 (.force 17 29 (.fork 51 34 35))))),
    (0x900000, .force 6 9 (.force 26 16 (.force 18 30 (.force 48 33 (.force 24 36 (.force 25 27 (.force 19 28 (.force 17 29 (.fork 51 34 35))))))))),
    (0x11000000, .force 16 26 (.force 48 32 (.force 18 33 (.force 23 20 (.fork 19 17 27)))))]
    [16, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289005_8042010004108,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289005_8042100004108,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289005_8842000004108,
     True.intro⟩

end TicTacToe.Qubic
