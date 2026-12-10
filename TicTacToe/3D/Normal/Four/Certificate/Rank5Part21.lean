module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_381001_9000a00000008 : Winning 28 0x381001 0x9000a00000008 :=
  nodePacked 18 1 false
    [(0x7ff0bbf0ddc0eff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x30000, .force 22 23 (.force 28 25 (.fork 60 40 44))),
    (0x8000440022000000, .force 16 17 (.force 28 24 (.fork 60 40 44)))]
    [32, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_9000b00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_9000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_b000a00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_d000a00000008,
     True.intro⟩

public theorem win_381001_b000800000008 : Winning 28 0x381001 0xb000800000008 :=
  nodePacked 50 1 false
    [(0x6ff0e6f5ed03eff6, .force 22 23 (.force 60 40 (.fork 28 25 44))),
    (0x8000000000c00000, .force 60 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 38 14 (.fork 4 8 55)))))),
    (0x1000190012000000, .force 4 8 (.force 38 55 (.force 26 14 (.force 31 16 (.fork 23 22 27)))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206001120_20222000200002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206001120_2020222000200000,
     True.intro⟩

public theorem win_381001_d000800000008 : Winning 28 0x381001 0xd000800000008 :=
  nodePacked 49 1 false
    [(0x7ff0bbf5cd01eff6, .force 63 42 (.force 22 23 (.force 25 28 (.fork 29 17 46)))),
    (0x8000440022020000, .force 60 40 (.force 28 44 (.force 16 24 (.force 23 22 (.fork 31 26 27))))),
    (0x10c00000, .force 63 42 (.force 29 46 (.force 25 17 (.force 37 13 (.force 53 5 (.force 61 57 (.fork 60 40 62)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200600211_200222002002000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200600211_202222002000000,
     True.intro⟩

public theorem win_381001_800000088800800 : Winning 28 0x381001 0x800000088800800 :=
  nodePacked 43 1 false
    [(0x67fff0ff7747e7fe, .force 40 60 (.fork 42 41 63)),
    (0x1000010000000000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x8000060000000000, .force 60 40 (.force 28 44 (.force 25 22 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_388001_8088800080 : Winning 28 0x388001 0x8088800080 :=
  nodePacked 55 1 false
    [(0xff0fff0f77477b4e, .force 5 10 (.force 53 37 (.force 52 54 (.fork 4 36 38)))),
    (0x70007000000430, .force 63 42 (.force 51 59 (.force 3 35 (.force 1 2 (.force 60 40 (.fork 61 41 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_388001_80008088800000 : Winning 28 0x388001 0x80008088800000 :=
  nodePacked 7 1 false
    [(0xff4fff4f77077b0e, .force 5 10 (.force 37 53 (.force 52 22 (.fork 4 6 36)))),
    (0x30003000400470, .force 3 11 (.force 1 2 (.force 40 60 (.force 41 61 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500015_1000044004000002 : Winning 28 0x500015 0x1000044004000002 :=
  nodePacked 34 3 false
    [(0xe2e0faabf0a9eae8, .force 50 18 (.force 36 52 (.force 12 8 (.force 48 24 (.fork 51 17 49))))),
    (0x913011009000100, .force 17 51 (.force 21 23 (.force 25 29 (.force 19 28 (.fork 18 16 50))))),
    (0x41000, .force 51 17 (.force 23 21 (.force 52 36 (.force 7 37 (.force 39 55 (.force 5 6 (.fork 15 10 27))))))),
    (0x8000000020000, .force 36 52 (.force 12 8 (.force 48 24 (.force 32 16 (.force 33 35 (.fork 18 3 50)))))),
    (0x2000000, .force 50 18 (.force 51 17 (.force 21 23 (.force 52 36 (.force 37 7 (.force 53 5 (.force 55 54 (.force 8 12 (.force 63 59 (.fork 48 49 58))))))))))]
    [10, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_510405_1000044404000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_510405_1000044004004002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_510405_1000444004000002,
     True.intro⟩

public theorem win_500015_1000044004000008 : Winning 28 0x500015 0x1000044004000008 :=
  nodePacked 25 1 false
    [(0xeae2bba3e8a6aae2, .force 28 19 (.force 12 8 (.force 36 52 (.fork 24 16 48)))),
    (0x111001801000100, .force 21 23 (.force 19 28 (.force 17 29 (.force 18 16 (.fork 34 50 51))))),
    (0x1000, .force 21 23 (.force 17 29 (.force 52 36 (.force 37 7 (.force 53 5 (.force 55 54 (.force 49 13 (.force 1 33 (.fork 61 41 57))))))))),
    (0x8000010090000, .force 21 23 (.force 12 8 (.force 52 36 (.force 37 7 (.force 5 53 (.force 13 49 (.fork 15 10 14)))))))]
    [10, 14, 34, 46, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_548005_1001040010201000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_548005_1001040001201000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_548005_1011040000201000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_548005_1101040000201000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_548005_1001041000201000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_548005_1001140000201000,
     True.intro⟩

public theorem win_500015_1000044004000400 : Winning 28 0x500015 0x1000044004000400 :=
  nodePacked 58 1 false
    [(0x2, .force 36 52 (.force 12 8 (.force 48 24 (.force 16 32 (.force 23 21 (.force 63 53 (.force 46 29 (.force 3 43 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))))),
    (0x8, .force 52 36 (.force 12 8 (.force 37 7 (.force 21 23 (.force 53 5 (.force 55 54 (.force 63 48 (.force 59 51 (.force 57 56 (.force 49 61 (.force 25 13 (.fork 29 17 46)))))))))))),
    (0x43cab0ab780ea0e0, .force 23 21 (.force 3 1 (.force 63 43 (.force 12 8 (.force 36 52 (.fork 48 24 53)))))),
    (0x810001002001b00, .force 23 21 (.force 3 1 (.force 63 43 (.force 48 53 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))),
    (0x1000000010000, .force 52 36 (.force 37 7 (.force 21 23 (.force 5 53 (.force 1 3 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 25 17 49))))))))),
    (0x2020020080a00000, .force 36 52 (.force 12 8 (.force 48 24 (.force 16 32 (.force 3 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))),
    (0x8000090001000000, .force 52 36 (.force 12 8 (.force 23 21 (.force 7 37 (.force 39 55 (.force 3 1 (.fork 6 5 9)))))))]
    [14, 34, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a4208_40b021,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a4208_40b101,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a4208_40b011,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a4208_40b401,
     True.intro⟩

public theorem win_500015_1000044004004000 : Winning 28 0x500015 0x1000044004004000 :=
  nodePacked 50 1 false
    [(0xe3e0fbabf8a0aaea, .force 34 18 (.force 51 17 (.force 12 8 (.force 36 52 (.fork 48 24 49))))),
    (0x800000002001100, .force 3 1 (.force 23 21 (.force 52 36 (.force 7 37 (.force 39 55 (.force 5 6 (.fork 15 10 11))))))),
    (0xb0000010f0000, .force 3 1 (.force 52 36 (.force 12 8 (.force 6 9 (.fork 7 5 37))))),
    (0x1000000000, .force 1 3 (.force 34 18 (.force 17 51 (.force 33 49 (.force 21 23 (.force 41 61 (.force 37 45 (.force 7 52 (.fork 5 6 53))))))))),
    (0x10000000000000, .force 1 3 (.force 34 18 (.force 51 17 (.force 48 49 (.force 16 32 (.force 24 28 (.fork 12 8 36)))))))]
    [10, 34, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_514005_1004044404000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_514005_1004044004000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_514005_1004444004000000,
     True.intro⟩

public theorem win_500015_1000044404000000 : Winning 28 0x500015 0x1000044404000000 :=
  nodePacked 46 1 false
    [(0x8ae2, .force 36 52 (.force 12 8 (.force 21 23 (.force 29 63 (.force 25 17 (.force 28 19 (.fork 24 16 48))))))),
    (0x800000002001100, .force 52 36 (.force 23 21 (.force 7 37 (.force 39 55 (.force 5 6 (.force 3 1 (.fork 15 10 11))))))),
    (0xe3fbbbbbf9af2000, .force 12 8 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [3, 10, 14, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0218_20000409101,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0218_40b101,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0218_409121,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0218_409501,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0218_40d101,
     True.intro⟩

public theorem win_500015_1000444004000000 : Winning 28 0x500015 0x1000444004000000 :=
  nodePacked 34 1 false
    [(0x400a, .force 50 18 (.force 51 17 (.force 12 8 (.force 36 52 (.fork 48 24 49))))),
    (0x800000002009be0, .force 3 1 (.force 51 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))),
    (0xe3fbbbbbf9af2000, .force 3 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [10, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_510405_1400044404000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_510405_1400044004004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_510405_1400444004000000,
     True.intro⟩

public theorem win_500015_1004044004000000 : Winning 28 0x500015 0x1004044004000000 :=
  nodePacked 14 1 false
    [(0xeffbbbbbfbaf0a8a, .force 10 6 (.force 15 5 (.fork 12 8 13))),
    (0xa020, .force 3 1 (.force 12 8 (.fork 6 9 10))),
    (0x1140, .force 1 3 (.force 21 23 (.force 41 61 (.force 52 36 (.force 37 7 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))))]
    [10, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504015_1004044004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504015_1004044404000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504015_1004444004000000,
     True.intro⟩

public theorem win_500015_1400044004000000 : Winning 28 0x500015 0x1400044004000000 :=
  nodePacked 10 1 false
    [(0xebffbbbbfbaf0a8a, .force 14 6 (.force 15 5 (.fork 12 8 13))),
    (0xa020, .force 3 1 (.force 12 8 (.fork 6 9 14))),
    (0x1140, .force 3 1 (.force 52 36 (.force 15 5 (.fork 7 11 37))))]
    [14, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500415_1400044004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500415_1400044404000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500415_1400444004000000,
     True.intro⟩

public theorem win_500029_10005000200010 : Winning 28 0x500029 0x10005000200010 :=
  nodePacked 55 1 false
    [(0xef6ffc0fff8fffc6, .fork 60 40 41),
    (0x1000010000000000, .force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.force 17 34 (.force 28 25 (.fork 16 18 24)))))))),
    (0x20000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))]
    [37, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600285_d448,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600285_7448,
     True.intro⟩

public theorem win_500029_90001000200010 : Winning 28 0x500029 0x90001000200010 :=
  nodePacked 38 1 false
    [(0xef0ffcafff8fffc6, .fork 60 40 41),
    (0x1000030000000000, .force 1 2 (.force 9 13 (.fork 6 12 54))),
    (0x20000000000000, .force 54 6 (.fork 60 40 41))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601085_4748,
     True.intro⟩

public theorem win_500049_10001001001010 : Winning 28 0x500049 0x10001001001010 :=
  nodePacked 48 1 false
    [(0xefeefceffeafefa6, .fork 60 40 41),
    (0x1000030000000000, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500049_10005000200010 : Winning 28 0x500049 0x10005000200010 :=
  nodePacked 55 1 false
    [(0xef6ffc0fff8fffa6, .fork 60 40 41),
    (0x1000010000000000, .force 2 1 (.force 10 14 (.force 15 5 (.force 11 7 (.fork 9 8 12))))),
    (0x20000000000, .force 1 2 (.force 60 40 (.force 9 12 (.force 5 13 (.force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 54 57 (.force 17 34 (.force 33 49 (.force 30 45 (.fork 18 26 48)))))))))))))]
    [37, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600215_d448,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600215_7448,
     True.intro⟩

public theorem win_500049_10007000000010 : Winning 28 0x500049 0x10007000000010 :=
  nodePacked 39 1 false
    [(0xef6ffc0fff8fffa6, .fork 60 40 41),
    (0x1080030000000000, .force 21 23 (.force 2 1 (.fork 42 62 63)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602015_d448,
     True.intro⟩

public theorem win_500049_1000d000000010 : Winning 28 0x500049 0x1000d000000010 :=
  nodePacked 37 1 false
    [(0xef6ffc0fff8fffa6, .fork 60 40 41),
    (0x1000030000000000, .force 2 1 (.force 42 62 (.fork 21 23 63)))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_60108a_e221,
     moveForcesPacked 21 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_60108b_e624),
     True.intro⟩

public theorem win_500049_11001000001010 : Winning 28 0x500049 0x11001000001010 :=
  nodePacked 24 1 false
    [(0xefeefceffeafefa6, .fork 60 40 41),
    (0x30000000000, .force 21 23 (.force 2 1 (.fork 42 62 63)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_614005_4044404040000,
     True.intro⟩

public theorem win_500049_70001000000010 : Winning 28 0x500049 0x70001000000010 :=
  nodePacked 55 1 false
    [(0xef0ffcefffafffa6, .fork 60 40 41),
    (0x1000030000000000, .force 21 23 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500049_d0001000000010 : Winning 28 0x500049 0xd0001000000010 :=
  nodePacked 53 1 false
    [(0xef0ffcafff8fffa6, .fork 60 40 41),
    (0x1000034000000000, .force 21 23 (.force 2 1 (.fork 42 62 63)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_60018a_2e21,
     True.intro⟩

public theorem win_500089_1000000011011000 : Winning 28 0x500089 0x1000000011011000 :=
  nodePacked 44 1 false
    [(0xc000040000a00006, .force 15 11 (.force 5 10 (.force 52 37 (.fork 4 6 36)))),
    (0x2ffeebefee0eef70, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10404c008_10004000b0001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10404c008_90000000b0001,
     True.intro⟩

public theorem win_500089_1000100011010000 : Winning 28 0x500089 0x1000100011010000 :=
  nodePacked 12 1 false
    [(0xefefefcfeeaeee66, .force 52 37 (.fork 4 8 36)),
    (0x10003000000110, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500411_400044004004000 : Winning 28 0x500411 0x400044004004000 :=
  nodePacked 50 1 false
    [(0xfb4bbb0bfb0f3b4e, .force 52 36 (.force 37 7 (.force 21 23 (.fork 5 15 53)))),
    (0xa000a000a080a0, .force 36 52 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 24 16 48))))),
    (0x10001000000000, .force 15 5 (.force 8 12 (.force 11 9 (.force 3 7 (.fork 60 40 41)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2408_d121,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2408_d031,
     True.intro⟩

public theorem win_500411_400044404000000 : Winning 28 0x500411 0x400044404000000 :=
  nodePacked 46 1 false
    [(0xfbeabb8bfbaf3b0e, .force 5 15 (.force 7 6 (.fork 52 36 37))),
    (0x110030000080e0, .force 12 8 (.force 60 40 (.force 63 29 (.force 23 21 (.fork 3 41 43)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1421050_2e210000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1421050_ae200000,
     True.intro⟩

public theorem win_500411_400444004000000 : Winning 28 0x500411 0x400444004000000 :=
  nodePacked 34 1 false
    [(0xfbeabb8bfbaf3b0e, .force 5 15 (.force 7 6 (.fork 52 36 37))),
    (0x110030000080e0, .force 12 8 (.force 60 40 (.force 51 17 (.force 41 3 (.force 57 54 (.force 25 9 (.fork 28 19 44)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2108_d031,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2108_d411,
     True.intro⟩

public theorem win_500411_404044004000000 : Winning 28 0x500411 0x404044004000000 :=
  nodePacked 14 1 false
    [(0xbbbbbbbbfbaf0ace, .force 15 5 (.fork 12 8 13)),
    (0xb120, .force 2 6 (.force 3 1 (.fork 60 40 41)))]
    [34, 46, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504411_404044404000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504411_404444004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504411_444044004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504411_4404044004000000,
     True.intro⟩

public theorem win_501003_1000020000240010 : Winning 28 0x501003 0x1000020000240010 :=
  nodePacked 38 2 false
    [(0x400000004, .force 6 54 (.force 51 25 (.force 9 3 (.force 13 5 (.force 14 15 (.force 50 26 (.force 48 49 (.force 16 32 (.fork 24 28 36))))))))),
    (0xefbbfdbbff8beda0, .force 3 2 (.fork 6 9 54)),
    (0x44000000000240, .force 2 3 (.force 42 62 (.force 34 46 (.fork 51 17 25))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_104400409_1042001008004,
     True.intro⟩

public theorem win_501003_1000020000240100 : Winning 28 0x501003 0x1000020000240100 :=
  nodePacked 48 2 false
    [(0xeffefdeeee8aeefc, .force 16 32 (.fork 24 28 36)),
    (0x110010000, .force 36 24 (.force 52 4 (.force 37 7 (.force 38 39 (.force 3 2 (.fork 6 9 54)))))),
    (0x1001000000, .force 32 16 (.force 2 3 (.force 42 62 (.force 37 47 (.force 26 15 (.force 58 10 (.force 63 53 (.force 46 29 (.force 38 34 (.force 50 14 (.fork 51 25 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501009_70010000010 : Winning 28 0x501009 0x70010000010 :=
  nodePacked 43 1 false
    [(0x7ffff0ffef0fefe6, .fork 23 21 63),
    (0x200000, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 11 8 (.force 63 23 (.force 59 27 (.force 51 55 (.force 38 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))))),
    (0x8000000000800000, .force 6 9 (.force 2 1 (.force 14 10 (.force 38 54 (.force 26 50 (.force 18 30 (.force 48 33 (.fork 15 13 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501009_78000000010 : Winning 28 0x501009 0x78000000010 :=
  nodePacked 43 1 false
    [(0x7ffff07fff0fefe6, .fork 23 21 63),
    (0x8000000000a00000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501009_78000000040 : Winning 28 0x501009 0x78000000040 :=
  nodePacked 43 1 false
    [(0x7ffff07fff0fefb6, .fork 23 21 63),
    (0x200000, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 63 23 (.force 29 46 (.force 30 31 (.force 26 18 (.fork 25 19 27))))))))),
    (0x8000000000800000, .force 2 1 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 25 19 (.force 51 38 (.force 34 17 (.force 18 50 (.fork 26 27 30))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501009_1000004008880 : Winning 28 0x501009 0x1000004008880 :=
  nodePacked 37 1 false
    [(0xeefefcdffbaf6776, .fork 60 40 41),
    (0x1000010000000000, .force 2 1 (.force 42 62 (.fork 21 23 63)))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000501009_1020004008880,
     moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2206008009_d004000007000),
     True.intro⟩

public theorem win_501009_1002000008880 : Winning 28 0x501009 0x1002000008880 :=
  nodePacked 26 1 false
    [(0xeffefcdffbaf6776, .fork 60 40 41),
    (0x1000030000000000, .force 2 1 (.force 42 62 (.fork 21 23 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_501009_1022200040000 : Winning 28 0x501009 0x1022200040000 :=
  nodePacked 45 1 false
    [(0xc420040000a00006, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 40 44))))),
    (0x3bded9ddfb0b6ff0, .force 21 23 (.force 42 63 (.fork 2 1 62)))]
    [15, 26] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_205009001_1000222040000008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_205009001_1000222040400000,
     True.intro⟩

public theorem win_501009_1220200040000 : Winning 28 0x501009 0x1220200040000 :=
  nodePacked 37 1 false
    [(0xffeeddcdffabee66, .force 4 8 (.fork 52 7 36)),
    (0x10001000000190, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_50100c_1000010000040041 : Winning 28 0x50100c 0x1000010000040041 :=
  nodePacked 25 1 false
    [(0xeff7feb7eda3efb2, .force 19 28 (.fork 51 35 38)),
    (0x810080000, .force 23 21 (.force 42 62 (.force 63 43 (.force 46 29 (.fork 38 34 51))))),
    (0x8004000000000, .force 28 19 (.force 16 24 (.force 21 23 (.force 31 26 (.fork 29 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501018_8000004000200081 : Winning 28 0x501018 0x8000004000200081 :=
  nodePacked 42 1 false
    [(0x3020120910010002, .force 6 9 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 10 58 (.fork 2 14 62))))))),
    (0x4bcee9a6ee8eef64, .force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44)))),
    (0x400000001000000, .force 6 9 (.force 2 62 (.force 14 10 (.force 15 13 (.force 60 41 (.force 30 45 (.force 26 18 (.force 52 36 (.fork 48 37 56))))))))),
    (0x11001000000000, .force 9 6 (.force 41 60 (.force 25 57 (.force 28 19 (.force 40 43 (.force 8 59 (.fork 24 16 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501018_9000000000200081 : Winning 28 0x501018 0x9000000000200081 :=
  nodePacked 42 1 false
    [(0xbeedbedba8b2922, .force 6 9 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 10 58 (.fork 2 14 62))))))),
    (0x1100104504c004, .force 6 9 (.force 38 54 (.force 34 46 (.force 51 25 (.force 35 19 (.force 41 44 (.force 43 40 (.force 32 33 (.fork 47 37 39))))))))),
    (0x400000000000640, .force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 15 37 (.force 14 13 (.force 50 38 (.fork 2 34 62)))))))),
    (0x2000200200000000, .force 62 2 (.force 6 9 (.force 38 54 (.force 46 34 (.force 14 30 (.force 15 13 (.force 36 52 (.force 39 37 (.fork 51 25 27)))))))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_200a001808_b000004008100,
     True.intro⟩

public theorem win_501018_b000000000000081 : Winning 28 0x501018 0xb000000000000081 :=
  nodePacked 62 1 false
    [(0xf3fff3fff0fed26, .force 21 23 (.force 6 9 (.fork 38 54 55))),
    (0x200240, .force 42 2 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 15 37 (.force 14 13 (.force 58 10 (.fork 50 38 54))))))))),
    (0xc000c000800000, .force 6 9 (.force 36 52 (.force 48 24 (.force 18 33 (.force 30 26 (.force 14 46 (.fork 2 10 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501018_d000000000000081 : Winning 28 0x501018 0xd000000000000081 :=
  nodePacked 61 1 false
    [(0x2, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 21 23 55)))))),
    (0x9b3e9b7fd07ed24, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 21 1 23)))))),
    (0x64c140802080240, .force 21 23 (.force 41 1 (.force 36 52 (.force 48 24 (.force 33 18 (.force 37 45 (.fork 38 39 55))))))),
    (0x800000, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 21 1 55)))))),
    (0x24000000000, .force 21 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 16 31 (.force 19 17 (.force 51 35 (.force 49 50 (.force 53 57 (.fork 37 5 15)))))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204a08080_222008400008,
     True.intro⟩

public theorem win_501021_20042100200000 : Winning 28 0x501021 0x20042100200000 :=
  nodePacked 47 1 false
    [(0xebdf00deab8f6bde, .force 15 10 (.force 60 40 (.force 44 28 (.fork 45 30 46)))),
    (0x400600054008400, .force 4 8 (.force 6 7 (.force 60 40 (.fork 3 9 41)))),
    (0x10001b0000000000, .force 10 15 (.force 8 4 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501021_20842000200000 : Winning 28 0x501021 0x20842000200000 :=
  nodePacked 32 1 false
    [(0xefde6ace7a8eefde, .force 40 60 (.force 48 16 (.fork 36 24 44))),
    (0x1001111085010000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501028_8445 : Winning 28 0x501028 0x8445 :=
  nodePacked 14 1 false
    [(0xe0004d0060a00002, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 26 50 (.fork 24 16 27)))))),
    (0xfffb0ff9d0d2b90, .force 23 21 (.force 60 41 (.force 63 43 (.force 46 29 (.fork 62 30 61))))),
    (0x1000020002020000, .force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 24 48 (.force 16 28 (.force 26 31 (.fork 38 39 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501028_8e01 : Winning 28 0x501028 0x8e01 :=
  nodePacked 8 1 false
    [(0xeceeeca6e8ae60d6, .force 60 41 (.force 28 44 (.force 24 16 (.force 48 36 (.fork 56 40 52))))),
    (0x200114916010000, .force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))),
    (0x11001001000000, .force 21 23 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 4 7 55))))))),
    (0x100020000000000, .force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.force 18 33 (.force 26 30 (.force 16 31 (.force 19 17 (.force 51 35 (.fork 25 28 38))))))))))),
    (0x1000000000000000, .force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 24 48 (.force 16 28 (.force 40 56 (.force 32 44 (.force 42 47 (.force 25 59 (.fork 26 27 31)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501028_8008008401 : Winning 28 0x501028 0x8008008401 :=
  nodePacked 51 1 false
    [(0xfff7ff07e5a76bd6, .force 25 38 (.fork 19 28 35)),
    (0x7812080000, .force 9 6 (.force 1 13 (.force 41 60 (.fork 21 23 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501028_8000008008401 : Winning 28 0x501028 0x8000008008401 :=
  nodePacked 39 1 false
    [(0xffc7ff0b77056b46, .force 21 23 (.force 37 53 (.force 36 38 (.fork 52 4 7)))),
    (0x30007000000090, .force 9 6 (.force 1 13 (.force 21 23 (.fork 41 60 61)))),
    (0x80a80000, .force 6 9 (.force 7 4 (.force 37 52 (.fork 38 36 54))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_220208201_1000001041048,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_220208201_1001000041048,
     True.intro⟩

public theorem win_501028_8008000008401 : Winning 28 0x501028 0x8008000008401 :=
  nodePacked 27 1 false
    [(0xeff7ed33e0a46bd6, .force 60 41 (.force 28 44 (.force 25 19 (.fork 24 16 26)))),
    (0x1000124817090000, .force 6 9 (.force 7 4 (.force 21 23 (.fork 37 52 53))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a08041_1001000041208,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a08041_1001200001208,
     True.intro⟩

public theorem win_501041_4002008088 : Winning 28 0x501041 0x4002008088 :=
  nodePacked 11 1 false
    [(0xe6eeeaaef0ae6626, .force 4 8 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60))))),
    (0x10, .force 21 23 (.force 63 42 (.force 60 40 (.force 61 62 (.force 41 1 (.force 26 56 (.force 28 44 (.fork 16 24 31)))))))),
    (0x1911111109010000, .force 8 4 (.force 10 9 (.force 2 14 (.force 21 23 (.fork 42 62 63))))),
    (0x40004000000, .force 8 4 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_501841_4002008188,
     True.intro⟩

public theorem win_501041_4002008108 : Winning 28 0x501041 0x4002008108 :=
  nodePacked 7 1 false
    [(0xf7cffb9ffd0f6e06, .force 37 52 (.force 5 4 (.fork 21 23 53))),
    (0x20000000a00030, .force 60 40 (.force 28 44 (.force 24 16 (.force 52 37 (.fork 48 36 56))))),
    (0x2000000000, .force 4 5 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60)))))]
    [42, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5010c1_44002008108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5010c1_10004002008108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5010c1_800004002008108,
     True.intro⟩

public theorem win_501041_4002008808 : Winning 28 0x501041 0x4002008808 :=
  nodePacked 7 1 false
    [(0xffffffbffdaf6606, .fork 4 5 8),
    (0x130, .force 60 40 (.force 28 44 (.force 24 16 (.force 52 37 (.fork 48 36 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501081_1000000048808 : Winning 28 0x501081 0x1000000048808 :=
  nodePacked 33 1 false
    [(0xffeeffcdfbab6066, .force 4 8 (.fork 52 36 37)),
    (0x4000710, .force 37 52 (.force 41 45 (.force 60 40 (.force 21 23 (.force 63 42 (.fork 61 1 62)))))),
    (0x10001000000000, .force 4 8 (.force 6 5 (.force 38 54 (.fork 21 23 55))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200501081_1002000048808,
     True.intro⟩

public theorem win_501081_1000200008808 : Winning 28 0x501081 0x1000200008808 :=
  nodePacked 18 1 false
    [(0xffeeffcdfbab6066, .force 4 8 (.fork 52 36 37)),
    (0x10002000000710, .force 26 30 (.force 60 40 (.force 28 44 (.force 19 25 (.fork 16 17 24))))),
    (0x1004000000, .force 37 52 (.force 4 8 (.force 5 6 (.fork 21 23 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501081_1002000008808 : Winning 28 0x501081 0x1002000008808 :=
  nodePacked 26 1 false
    [(0xff1eff9dfb0b6006, .force 4 8 (.force 6 5 (.force 38 54 (.fork 21 23 55)))),
    (0xe0004200a00770, .force 18 30 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 25 19 27)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1609010_100200e002000,
     True.intro⟩

public theorem win_501088_1000011010001 : Winning 28 0x501088 0x1000011010001 :=
  nodePacked 32 1 false
    [(0xff3effbeee0eed06, .force 21 23 (.force 6 9 (.force 38 54 (.fork 4 5 55)))),
    (0xc0004000a00270, .force 15 11 (.force 14 13 (.force 37 52 (.force 42 47 (.force 60 41 (.force 30 45 (.fork 62 2 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1000111010000 : Winning 28 0x501088 0x1000111010000 :=
  nodePacked 0 1 false
    [(0xeffefcfeeeaeef76, .fork 60 40 41),
    (0x1000030000000000, .force 6 9 (.fork 4 5 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1000010001000101 : Winning 28 0x501088 0x1000010001000101 :=
  nodePacked 56 1 false
    [(0xeeeffecffeafe006, .force 6 9 (.force 52 37 (.fork 4 5 36))),
    (0x10003000000050, .force 23 21 (.force 15 11 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.fork 19 25 27))))))),
    (0x20, .force 21 23 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 9 54))))),
    (0x200, .force 21 23 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 5 54))))),
    (0xc00, .force 21 23 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 5 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1000010100010001 : Winning 28 0x501088 0x1000010100010001 :=
  nodePacked 48 1 false
    [(0xeeeefeeefeaeec06, .force 36 24 (.force 4 52 (.fork 6 5 9))),
    (0x110000001000370, .force 18 33 (.force 15 11 (.fork 26 30 37)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200240004a_2000020020222000,
     True.intro⟩

public theorem win_501088_1001010000010001 : Winning 28 0x501088 0x1001010000010001 :=
  nodePacked 32 1 false
    [(0xefeefecefbae6d06, .force 52 37 (.force 6 9 (.fork 4 5 36))),
    (0x2000000270, .force 15 11 (.force 13 14 (.force 23 21 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0x1004008000, .force 21 23 (.force 6 9 (.force 5 4 (.fork 37 52 53))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100501088_1011010000010001,
     True.intro⟩

public theorem win_501088_1011001001000000 : Winning 28 0x501088 0x1011001001000000 :=
  nodePacked 56 0 false
    [(0xee2effaffe0fcd05, .force 21 23 (.force 6 9 (.force 4 5 (.fork 38 54 55)))),
    (0x2272, .force 23 21 (.force 15 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))),
    (0xc0004000a00000, .force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1100010001000001 : Winning 28 0x501088 0x1100010001000001 :=
  nodePacked 8 1 false
    [(0xeeeffecffeafec06, .force 52 37 (.force 6 9 (.fork 4 5 36))),
    (0x3000000270, .force 15 11 (.force 13 14 (.force 23 21 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_501188_1110010001000001,
     True.intro⟩

public theorem win_501201_80044400000040 : Winning 28 0x501201 0x80044400000040 :=
  nodePacked 46 1 false
    [(0xe000028020a0008a, .force 4 8 (.force 40 60 (.force 36 52 (.force 48 24 (.fork 32 16 44))))),
    (0xf7fb83bdf0fed34, .force 21 23 (.force 63 29 (.force 60 40 (.force 41 3 (.fork 61 1 62))))),
    (0x1000010000000000, .force 21 23 (.force 29 63 (.force 25 17 (.force 28 19 (.force 31 30 (.fork 16 24 26))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
