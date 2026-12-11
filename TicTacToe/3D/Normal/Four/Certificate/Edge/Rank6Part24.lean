module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000411009_80210000002000a0 : Winning 27 0x2000411009 0x80210000002000a0 :=
  nodePacked 58 1 false
    [(0x2, .force 9 6 (.force 4 8 (.force 41 60 (.force 33 45 (.force 25 57 (.force 51 38 (.fork 19 28 35))))))),
    (0x4bdeec97ee8eee44, .force 4 8 (.force 60 41 (.force 28 44 (.fork 20 24 40)))),
    (0x4000000010, .force 6 9 (.force 60 41 (.force 20 40 (.fork 28 24 44)))),
    (0x3000130811100100, .force 6 9 (.force 54 38 (.force 62 50 (.fork 2 1 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000411009_8021000000a00020 : Winning 27 0x2000411009 0x8021000000a00020 :=
  nodePacked 58 1 false
    [(0x2000134811100002, .force 9 6 (.force 7 52 (.force 11 15 (.fork 8 4 10)))),
    (0x4bdeec97ee0eefd4, .force 60 41 (.force 28 44 (.fork 20 24 40))),
    (0x1000000000000000, .force 2 1 (.force 62 42 (.force 54 50 (.fork 6 9 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418009_4100200094 : Winning 27 0x2000418009 0x4100200094 :=
  nodePacked 55 1 false
    [(0xef7edd9cfb9a7f02, .force 41 60 (.force 33 45 (.fork 48 18 26))),
    (0x1200204040000, .force 60 41 (.force 20 40 (.force 28 24 (.force 25 19 (.force 13 49 (.fork 12 14 44)))))),
    (0x1000020000000000, .force 48 26 (.force 18 33 (.force 19 17 (.force 25 28 (.force 49 13 (.fork 51 35 50))))))]
    [5, 6] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000648201_401010e8,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000648281_10000040101078),
     True.intro⟩

public theorem win_2000418009_840102000104 : Winning 27 0x2000418009 0x840102000104 :=
  nodePacked 59 1 false
    [(0xf7ef7bdefdbe7672, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 21 31 (.fork 5 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418009_80004100200084 : Winning 27 0x2000418009 0x80004100200084 :=
  nodePacked 4 1 false
    [(0xef7edd1cfb1a7f62, .force 41 60 (.force 33 45 (.fork 48 18 26))),
    (0x1200204040000, .force 12 8 (.force 60 41 (.force 20 40 (.fork 28 24 44)))),
    (0x1000020000000000, .force 5 10 (.force 12 8 (.force 26 48 (.force 18 30 (.force 19 17 (.force 25 28 (.fork 13 14 49)))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000418019_80004100a00084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000418019_8000c100200084,
     True.intro⟩

public theorem win_2000418009_101000002220020 : Winning 27 0x2000418009 0x101000002220020 :=
  nodePacked 29 1 false
    [(0xeeeeffdfdd9c7756, .fork 7 11 52),
    (0x10000000000080, .force 60 41 (.force 30 45 (.force 28 31 (.fork 20 24 40)))),
    (0x1000000000000800, .force 52 7 (.force 2 1 (.force 42 62 (.force 47 32 (.force 63 31 (.force 46 12 (.force 38 34 (.force 43 23 (.fork 39 35 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418009_101000022200020 : Winning 27 0x2000418009 0x101000022200020 :=
  nodePacked 17 1 false
    [(0xeeeeffdfdd9c7756, .fork 7 11 52),
    (0x10000000000080, .force 60 41 (.force 18 19 (.fork 30 26 45))),
    (0x1000000000000800, .force 52 7 (.force 19 18 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418009_800840102000004 : Winning 27 0x2000418009 0x800840102000004 :=
  nodePacked 8 1 false
    [(0xf7ef7bdefdbe7672, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 21 31 (.fork 5 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000418011_86220020 : Winning 27 0x2000418011 0x86220020 :=
  nodePacked 29 1 false
    [(0xffeeffce508c6e4e, .force 48 32 (.force 52 7 (.force 36 20 (.fork 12 8 24)))),
    (0x11001100100080, .force 12 8 (.force 13 14 (.force 45 61 (.force 41 33 (.fork 60 3 30))))),
    (0x1100, .force 48 32 (.force 52 7 (.force 20 36 (.fork 60 40 56))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002818003_84740020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002818003_c4700020,
     True.intro⟩

public theorem win_2000418011_87200020 : Winning 27 0x2000418011 0x87200020 :=
  nodePacked 27 1 false
    [(0xffe7ff0f508c7f4e, .force 52 7 (.force 36 20 (.fork 39 38 51))),
    (0x1800d000100080, .force 12 8 (.force 14 13 (.force 32 48 (.force 42 47 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008418011_87220020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008418011_a7200020,
     True.intro⟩

public theorem win_2000418011_8e200020 : Winning 27 0x2000418011 0x8e200020 :=
  nodePacked 24 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 3 11 (.force 20 28 (.fork 60 40 41))))]
    [17, 19, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_8e220020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_8e280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_8ea00020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_ae200020,
     True.intro⟩

public theorem win_2000418011_a6200020 : Winning 27 0x2000418011 0xa6200020 :=
  nodePacked 17 1 false
    [(0xffe7ff0b008c7f4e, .force 51 34 (.force 52 7 (.force 36 20 (.fork 39 27 38)))),
    (0x1800d400100080, .force 12 8 (.force 14 13 (.force 32 48 (.force 42 47 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))))]
    [24, 27, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_a7200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_ae200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_b6200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_e6200020,
     True.intro⟩

public theorem win_2000428011_262000a0 : Winning 27 0x2000428011 0x262000a0 :=
  nodePacked 60 1 false
    [(0xefffdddd109c7f46, .force 41 3 (.fork 45 30 33)),
    (0x220240000008, .force 20 40 (.force 36 52 (.force 51 34 (.fork 39 27 38))))]
    [16, 24, 27, 31] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_9000200080c08,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_b000000080c08,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_d000000080c08,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_90000000c0c08,
     True.intro⟩

public theorem win_2000428011_26210020 : Winning 27 0x2000428011 0x26210020 :=
  nodePacked 31 1 false
    [(0xffe7ff0b408c7f4e, .force 51 34 (.force 52 7 (.force 36 20 (.fork 39 27 38)))),
    (0x1800d410100080, .force 12 8 (.force 14 13 (.force 47 63 (.force 42 32 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080428011_27210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080428011_2e210020,
     True.intro⟩

public theorem win_2000428011_27200020 : Winning 27 0x2000428011 0x27200020 :=
  nodePacked 27 1 false
    [(0xfff7ff5b509c7fce, .fork 51 34 39),
    (0x8008400000000, .force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008428011_27210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008428011_a7200020,
     True.intro⟩

public theorem win_2000428011_2e200020 : Winning 27 0x2000428011 0x2e200020 :=
  nodePacked 24 1 false
    [(0xffeeffcf508c6e4e, .force 52 7 (.force 36 20 (.fork 12 8 48))),
    (0x10000000000080, .force 8 12 (.force 40 56 (.force 60 20 (.force 45 30 (.fork 41 3 33))))),
    (0x1001000101100, .force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428011_2e210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428011_ae200020,
     True.intro⟩

public theorem win_2000428011_a6200020 : Winning 27 0x2000428011 0xa6200020 :=
  nodePacked 16 1 false
    [(0xffe7ff0b008c7f4e, .force 51 34 (.force 52 7 (.force 36 20 (.fork 39 27 38)))),
    (0x1800d400100080, .force 12 8 (.force 14 13 (.force 32 48 (.force 42 47 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))))]
    [24, 27, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_a7200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_ae200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_b6200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000438011_e6200020,
     True.intro⟩

public theorem win_2000428011_10000026200020 : Winning 27 0x2000428011 0x10000026200020 :=
  nodePacked 60 1 false
    [(0xefefdddd109c7fc6, .force 41 3 (.fork 45 30 33)),
    (0x200240000008, .force 51 34 (.force 54 57 (.force 38 6 (.fork 39 27 36)))),
    (0x20000000000, .force 12 8 (.force 13 14 (.force 44 28 (.force 51 34 (.force 40 20 (.force 36 32 (.fork 39 27 38)))))))]
    [16, 24, 27, 31] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_9000200080828,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_b000000080828,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_d000000080828,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_20804208201_90000000c0828,
     True.intro⟩

public theorem win_2000488220_8000802001048 : Winning 27 0x2000488220 0x8000802001048 :=
  nodePacked 38 0 false
    [(0xffd6ff9771066d97, .force 21 53 (.force 23 20 (.force 31 27 (.fork 26 16 48)))),
    (0x100008c010000, .force 7 52 (.force 21 53 (.force 23 20 (.fork 39 36 55)))),
    (0x20000000b00000, .force 1 13 (.force 10 0 (.force 26 48 (.force 18 30 (.force 50 14 (.force 34 2 (.fork 42 46 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000489008_1000320810000000 : Winning 27 0x2000489008 0x1000320810000000 :=
  nodePacked 38 0 false
    [(0xefbf0d97efb76db7, .fork 6 9 54),
    (0x40000000000240, .fork 7 11 52)]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_5004409008_800808b080000,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_5004409008_800800b880000,
     True.intro⟩

public theorem win_2000489008_1000720010000000 : Winning 27 0x2000489008 0x1000720010000000 :=
  nodePacked 47 0 false
    [(0xefef0d97efb76777, .fork 7 11 52),
    (0x10004000000880, .force 35 51 (.force 43 39 (.fork 63 23 31)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_5004c01008_800808b080000,
     True.intro⟩

public theorem win_2000489008_1000b20010000000 : Winning 27 0x2000489008 0x1000b20010000000 :=
  nodePacked 46 0 false
    [(0xefef0d97efb76777, .fork 7 11 52),
    (0x10004000000880, .force 35 51 (.force 14 13 (.force 30 62 (.fork 26 18 48))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_5084401008_800800b880000,
     True.intro⟩

public theorem win_2000509001_1010004210020 : Winning 27 0x2000509001 0x1010004210020 :=
  nodePacked 31 1 false
    [(0xffeefecf7b8e6e4e, .force 52 7 (.fork 4 8 36)),
    (0x10001000000190, .force 13 14 (.force 25 49 (.force 19 28 (.force 27 23 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000509001_1010084200020 : Winning 27 0x2000509001 0x1010084200020 :=
  nodePacked 16 1 false
    [(0xffeefecf7b8e6e4e, .force 52 7 (.fork 4 8 36)),
    (0x10001000000190, .force 13 14 (.force 25 49 (.fork 28 19 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000602104_105b : Winning 27 0x2000602104 0x105b :=
  nodePacked 9 5 false
    [(0x2000002000020, .force 7 52 (.force 10 11 (.force 42 62 (.force 26 58 (.force 30 18 (.force 31 16 (.force 29 28 (.force 45 61 (.fork 15 48 60))))))))),
    (0x4800040000000080, .force 5 53 (.force 20 23 (.force 25 49 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30))))))),
    (0xb7fdfbdffd9fcc00, .force 42 62 (.fork 25 49 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000602104_121b : Winning 27 0x2000602104 0x121b :=
  nodePacked 6 5 false
    [(0xb7fdfbdffd9fcca0, .force 42 62 (.fork 25 49 59)),
    (0x4802040002000000, .force 52 7 (.force 53 5 (.fork 54 38 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000602204_105b : Winning 27 0x2000602204 0x105b :=
  nodePacked 8 5 false
    [(0x2000002000020, .force 7 52 (.force 10 11 (.force 42 62 (.force 26 58 (.force 30 18 (.force 31 16 (.force 29 28 (.force 45 61 (.fork 15 48 60))))))))),
    (0x4800040000000080, .force 5 53 (.force 20 23 (.force 25 49 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30))))))),
    (0xb7fdfbdffd9fcc00, .force 42 62 (.fork 25 49 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000602204_114b : Winning 27 0x2000602204 0x114b :=
  nodePacked 4 5 false
    [(0xf0004000008ca0, .force 25 49 (.force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30)))))),
    (0xff0fff9fff9f4000, .force 52 7 (.force 53 5 (.fork 55 38 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000608204_40010e8 : Winning 27 0x2000608204 0x40010e8 :=
  nodePacked 4 0 false
    [(0x4000840180000001, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x3fff7bde7b9f6d02, .force 42 62 (.force 47 32 (.fork 63 0 31))),
    (0x8000000000000000, .force 38 55 (.force 39 36 (.force 42 62 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 35 41 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000618002_8000004020089 : Winning 27 0x2000618002 0x8000004020089 :=
  nodePacked 34 2 false
    [(0x7f55f753e8044d14, .force 20 23 (.force 5 53 (.force 13 9 (.force 28 24 (.fork 25 19 49))))),
    (0x22000000002020, .force 20 23 (.force 28 24 (.force 41 61 (.force 45 33 (.force 60 30 (.force 44 12 (.force 46 47 (.fork 38 35 42)))))))),
    (0x8080088001900040, .force 41 61 (.force 45 33 (.force 60 30 (.force 5 53 (.force 13 9 (.force 12 14 (.force 28 44 (.fork 25 19 49)))))))),
    (0x1200, .force 53 5 (.force 20 23 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 28 19 24)))))),
    (0x2000000, .force 20 23 (.force 5 53 (.force 13 9 (.force 12 14 (.force 24 28 (.force 36 48 (.force 4 52 (.fork 38 39 55)))))))),
    (0x10000000, .force 5 53 (.force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 63 46 (.force 47 31 (.force 42 32 (.fork 62 2 60)))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2010848009_10000026a0020,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2010848009_1000022680020,
     True.intro⟩

public theorem win_2000618002_8000004080089 : Winning 27 0x2000618002 0x8000004080089 :=
  nodePacked 35 2 false
    [(0xdcd5ddd3d9944514, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 25 17 49))))),
    (0x322000022003a60, .force 23 20 (.force 41 61 (.force 38 44 (.force 39 36 (.force 47 43 (.force 32 42 (.fork 33 34 45))))))),
    (0x2000220000000000, .force 20 23 (.force 24 28 (.force 5 53 (.force 13 9 (.force 12 14 (.force 36 48 (.force 4 52 (.fork 38 39 55))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2020848009_10000026a0020,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2020848009_1000012620020,
     True.intro⟩

public theorem win_2000618002_8000404000089 : Winning 27 0x2000618002 0x8000404000089 :=
  nodePacked 17 2 false
    [(0xfff7ffd3c9907f74, .force 25 29 (.fork 19 18 28)),
    (0x32040000, .force 41 61 (.fork 33 45 49)),
    (0x800000000, .force 19 18 (.fork 25 28 29))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000638002_8000404080089,
     True.intro⟩

public theorem win_2000618002_8000804000089 : Winning 27 0x2000618002 0x8000804000089 :=
  nodePacked 19 2 false
    [(0xfff7ff93e0046f74, .force 28 25 (.fork 20 23 24)),
    (0x441b901000, .force 17 18 (.force 41 61 (.fork 33 45 49)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000698002_8000804020089,
     True.intro⟩

public theorem win_2000622100_600020001011 : Winning 27 0x2000622100 0x600020001011 :=
  nodePacked 63 1 false
    [(0x2a004202000222, .force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 47 32 (.force 15 31 (.fork 7 11 52)))))))),
    (0x7fd50f9ddd9dcccc, .force 5 53 (.force 49 25 (.fork 1 9 33)))]
    [44, 47] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_102a000204010_101110b000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_102a000204010_100111b000,
     True.intro⟩

public theorem win_2000622100_2200020001011 : Winning 27 0x2000622100 0x2200020001011 :=
  nodePacked 63 1 false
    [(0x3200010000000202, .force 7 52 (.force 53 5 (.force 48 58 (.force 15 26 (.force 3 11 (.fork 23 20 43)))))),
    (0x4dcdd4cfdf0dccc4, .force 23 20 (.force 3 43 (.force 5 53 (.force 1 9 (.fork 41 60 61))))),
    (0x20000000008, .force 23 20 (.force 53 5 (.force 48 58 (.force 15 26 (.force 31 47 (.force 27 19 (.force 51 39 (.force 55 59 (.fork 52 7 54))))))))),
    (0x20, .force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 47 32 (.force 15 31 (.fork 7 11 52)))))))),
    (0x81000900000, .force 5 53 (.force 1 9 (.force 61 41 (.force 60 62 (.force 52 7 (.force 48 56 (.force 26 15 (.force 18 30 (.fork 16 19 31))))))))),
    (0x10000000000000, .force 53 5 (.force 48 58 (.force 15 26 (.force 47 31 (.force 42 32 (.force 62 2 (.force 60 61 (.force 3 41 (.fork 23 20 43))))))))),
    (0x20000000000000, .force 23 20 (.force 3 43 (.force 60 41 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000622100_8000200020001011 : Winning 27 0x2000622100 0x8000200020001011 :=
  nodePacked 46 1 false
    [(0x28004200000222, .force 25 49 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))),
    (0x7fd59f9ddd9dcccc, .force 49 25 (.force 1 33 (.fork 5 9 53)))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004c00012_100000100030000d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004c00012_108000100010000d,
     True.intro⟩

public theorem win_2000628100_400020005011 : Winning 27 0x2000628100 0x400020005011 :=
  nodePacked 63 1 false
    [(0x3bdabf9f9b9d2ece, .force 48 26 (.fork 53 5 58)),
    (0x425004004000020, .force 7 52 (.force 3 11 (.fork 23 20 43)))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_102a000204001_1100100b100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_102a000204001_10000100100b100,
     True.intro⟩

public theorem win_2000628100_8000000020005011 : Winning 27 0x2000628100 0x8000000020005011 :=
  nodePacked 46 1 false
    [(0x7bdebfcf0a902eee, .force 26 48 (.force 16 31 (.fork 18 19 30))),
    (0x4200010910d0000, .force 52 7 (.force 48 26 (.force 60 56 (.force 41 3 (.fork 45 30 33))))),
    (0x44000000, .force 7 52 (.force 3 11 (.force 41 60 (.force 33 45 (.fork 1 49 61))))),
    (0x1000000000000, .force 7 52 (.force 3 11 (.force 20 23 (.force 60 41 (.force 30 45 (.force 26 18 (.force 16 31 (.force 24 28 (.force 27 25 (.force 56 40 (.force 51 39 (.force 35 19 (.force 57 54 (.force 58 59 (.force 42 10 (.force 32 47 (.fork 34 33 38)))))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_2002027 : Winning 27 0x2000628200 0x2002027 :=
  nodePacked 3 4 false
    [(0xffefffdffd9d5550, .fork 7 11 52),
    (0x10000000000880, .force 26 48 (.force 16 31 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_200202b : Winning 27 0x2000628200 0x200202b :=
  nodePacked 2 4 false
    [(0xfffeffdd39905dd0, .force 26 48 (.force 16 31 (.fork 18 19 30))),
    (0x80090000, .force 42 62 (.force 26 48 (.force 32 47 (.force 10 58 (.force 14 6 (.force 18 30 (.fork 50 34 38))))))),
    (0x244040000, .force 23 20 (.force 42 62 (.force 47 32 (.force 31 63 (.force 27 19 (.force 7 52 (.fork 39 51 55))))))),
    (0x1000000000000, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.force 42 62 (.force 18 16 (.force 32 47 (.force 26 30 (.force 50 34 (.fork 38 14 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_8002027 : Winning 27 0x2000628200 0x8002027 :=
  nodePacked 3 4 false
    [(0xffefffdff79d5550, .fork 7 11 52),
    (0x10000000000880, .force 25 29 (.fork 41 57 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_800202b : Winning 27 0x2000628200 0x800202b :=
  nodePacked 2 4 false
    [(0xfffeffde33905dd0, .force 26 48 (.force 18 30 (.fork 16 19 31))),
    (0x10001c00d0000, .force 25 29 (.force 41 57 (.force 42 62 (.force 8 59 (.force 11 10 (.force 40 43 (.fork 56 24 26))))))),
    (0x4000000, .force 25 29 (.force 7 52 (.force 23 20 (.force 39 55 (.force 41 57 (.force 42 62 (.force 47 32 (.fork 43 35 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_20002027 : Winning 27 0x2000628200 0x20002027 :=
  nodePacked 3 4 false
    [(0xdfefdfdfdf9d5550, .fork 7 11 52),
    (0x10000000000880, .force 48 26 (.force 33 18 (.fork 41 45 60)))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000628208_200020002027,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000628208_2000000020002027,
     True.intro⟩

public theorem win_2000628200_2000202b : Winning 27 0x2000628200 0x2000202b :=
  nodePacked 2 4 false
    [(0xdffedfdd0b905dd0, .force 26 48 (.force 16 31 (.fork 18 19 30))),
    (0x1000004010000, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.force 36 38 (.force 42 62 (.force 32 47 (.force 40 44 (.force 41 43 (.fork 25 28 57))))))))))),
    (0x2500c0000, .force 42 62 (.force 47 32 (.force 31 63 (.fork 26 16 48)))),
    (0x80000000, .force 7 52 (.force 26 48 (.force 42 62 (.force 10 58 (.force 14 6 (.force 50 38 (.fork 18 30 34)))))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000628204_20002000202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000628204_200000002000202b,
     True.intro⟩

public theorem win_2000628200_80002027 : Winning 27 0x2000628200 0x80002027 :=
  nodePacked 3 4 false
    [(0xffefffdf7f9d5550, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.fork 25 29 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_8000202b : Winning 27 0x2000628200 0x8000202b :=
  nodePacked 2 4 false
    [(0x93fed3df019d50d0, .force 42 62 (.force 25 29 (.force 8 59 (.force 10 11 (.fork 26 48 58))))),
    (0x4c010c0044000d00, .force 7 52 (.force 23 20 (.force 25 29 (.force 28 19 (.force 39 55 (.force 51 27 (.fork 38 12 36))))))),
    (0x200020003a000000, .force 26 48 (.force 42 62 (.force 32 47 (.force 10 58 (.force 14 6 (.force 50 38 (.fork 18 30 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000628200_200020002023 : Winning 27 0x2000628200 0x200020002023 :=
  nodePacked 61 2 false
    [(0xdffedfdf0b905dd0, .force 26 48 (.force 16 31 (.fork 18 19 30))),
    (0x10000d40d0000, .force 23 20 (.force 7 52 (.force 3 11 (.force 63 43 (.fork 60 41 62)))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2028610008_80008000808e0000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2028610008_80000000808e8000,
     True.intro⟩

public theorem win_2000628200_2000000020002023 : Winning 27 0x2000628200 0x2000000020002023 :=
  nodePacked 45 2 false
    [(0xcfefdddddf9d5550, .force 7 52 (.force 3 11 (.fork 41 33 60))),
    (0x1010020200000880, .force 26 48 (.force 16 31 (.fork 18 19 30)))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2028640008_80008000808b0000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2028640008_80000000808b8000,
     True.intro⟩

public theorem win_2000648200_400010e8 : Winning 27 0x2000648200 0x400010e8 :=
  nodePacked 4 0 false
    [(0x7f6ff70fbf0b6d07, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x900000, .force 38 55 (.force 39 36 (.force 48 26 (.force 51 27 (.force 49 50 (.force 25 13 (.force 17 29 (.fork 19 16 28)))))))),
    (0x4000000000, .force 20 23 (.force 26 48 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x8090088000000000, .force 26 48 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000648210_10400010e8,
     True.intro⟩

public theorem win_2000648200_40101068 : Winning 27 0x2000648200 0x40101068 :=
  nodePacked 0 1 false
    [(0x7ffe7bdf3b8a6d06, .force 63 42 (.force 31 47 (.fork 26 16 48))),
    (0x1800084010000, .force 42 63 (.force 2 62 (.force 34 50 (.force 51 17 (.force 39 27 (.fork 38 36 46)))))),
    (0x8000040000000000, .force 26 48 (.force 16 31 (.force 17 19 (.force 51 34 (.force 27 39 (.fork 25 24 29))))))]
    [4, 7] (by decide +kernel)
    ⟨moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000648281_10000040101078),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000648201_401010e8,
     True.intro⟩

public theorem win_2000648200_40801068 : Winning 27 0x2000648200 0x40801068 :=
  nodePacked 63 0 false
    [(0x7ffe7fdf3b1a6d07, .force 31 47 (.fork 26 16 48)),
    (0x1000004010010, .force 7 52 (.force 47 31 (.fork 42 0 32))),
    (0x800080000000, .force 42 0 (.force 2 62 (.force 50 34 (.force 48 26 (.force 51 49 (.force 55 59 (.force 53 58 (.fork 52 7 54))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5024408008_8000408040005040,
     True.intro⟩

public theorem win_2000648200_1040001068 : Winning 27 0x2000648200 0x1040001068 :=
  nodePacked 24 0 false
    [(0x6eeef7cf2a0a6d17, .force 7 52 (.force 20 23 (.force 26 48 (.fork 16 28 31)))),
    (0x9110080090910000, .force 26 48 (.force 25 27 (.force 13 49 (.force 29 17 (.force 41 57 (.fork 61 1 45)))))),
    (0x1000004000000, .force 20 23 (.force 28 16 (.force 25 19 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 41 1 57)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001648200_10400010e8,
     True.intro⟩

public theorem win_2000819001_4740020 : Winning 27 0x2000819001 0x4740020 :=
  nodePacked 30 1 false
    [(0x2fff0fdf0b0a0fde, .force 60 45 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62))))),
    (0x6000, .force 60 45 (.force 32 48 (.force 28 44 (.force 47 42 (.fork 31 29 63))))),
    (0xd000f000b0000000, .force 48 32 (.force 13 14 (.force 25 49 (.force 36 24 (.fork 38 39 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000819001_1000000700030 : Winning 27 0x2000819001 0x1000000700030 :=
  nodePacked 38 1 false
    [(0xfff4ff0ffd0e0f0e, .force 36 39 (.force 13 14 (.fork 25 49 51))),
    (0x2008000006000, .force 51 25 (.force 17 34 (.force 19 18 (.force 31 27 (.force 63 47 (.fork 3 35 43))))))]
    [6, 7, 25, 36, 51] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5004408108_2000005055,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5004408108_2000005451,
     moveForcesPacked 36 39 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5004408188_1000002000005851),
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5004408108_20000050d1,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5004408108_22000005051,
     True.intro⟩

public theorem win_2000819001_1000000700060 : Winning 27 0x2000819001 0x1000000700060 :=
  nodePacked 38 1 false
    [(0xfff0ff9ffd0e0e8e, .force 4 8 (.force 25 51 (.fork 13 14 49))),
    (0xe000002006100, .force 39 36 (.force 7 55 (.force 3 11 (.force 63 43 (.force 47 31 (.force 42 32 (.fork 46 29 34)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5004408108_2000005055,
     True.intro⟩

public theorem win_2000819001_1000000702020 : Winning 27 0x2000819001 0x1000000702020 :=
  nodePacked 51 1 false
    [(0xfff6ff0ff50e4ddc, .force 39 27 (.fork 38 25 36)),
    (0xd002000000, .force 17 34 (.force 19 18 (.force 3 35 (.force 31 27 (.fork 63 43 47))))),
    (0x8000000, .force 38 25 (.force 39 36 (.force 7 55 (.force 17 34 (.force 19 18 (.fork 3 11 35))))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6002448002_800480008d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6002448002_8000800400008d,
     True.intro⟩

public theorem win_2000819001_1000000704020 : Winning 27 0x2000819001 0x1000000704020 :=
  nodePacked 51 1 false
    [(0xfff6ff0ff50e2fde, .force 39 27 (.fork 38 25 36)),
    (0x5002000000, .force 17 34 (.force 27 39 (.fork 19 18 31))),
    (0x8008000000, .force 25 38 (.force 49 13 (.force 17 34 (.force 1 33 (.force 19 18 (.fork 3 2 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000819001_1000002700020 : Winning 27 0x2000819001 0x1000002700020 :=
  nodePacked 60 1 false
    [(0x2bde0fdf0d0c0fde, .force 28 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62))))),
    (0x80000000, .force 13 14 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47))))),
    (0x420800000000000, .force 28 44 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63)))))]
    [13, 14, 17, 28, 29, 30, 44, 45, 46, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_80000040800a9,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_28000004080089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_800000408008d,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_80000040a0089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_800000408008b,
     moveForcesPacked 28 44 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802668000_a000024080089),
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_8000024080089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_8000004082089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_2008000004080089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_208000004080089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802648000_8020004080089,
     True.intro⟩

public theorem win_2000819001_3000000700020 : Winning 27 0x2000819001 0x3000000700020 :=
  nodePacked 51 1 false
    [(0xfff4ff0ff50e6fde, .force 39 27 (.fork 38 25 36)),
    (0xd002000000, .force 17 34 (.force 19 18 (.force 3 35 (.force 31 27 (.fork 63 43 47))))),
    (0x8000000, .force 38 25 (.force 39 36 (.force 7 55 (.force 17 34 (.force 19 18 (.fork 3 11 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000819001_5000000700020 : Winning 27 0x2000819001 0x5000000700020 :=
  nodePacked 51 1 false
    [(0xfff0ff9ff90e0fde, .force 13 14 (.fork 25 38 49)),
    (0x2004006006000, .force 27 39 (.force 19 31 (.fork 17 18 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000819001_9000000700020 : Winning 27 0x2000819001 0x9000000700020 :=
  nodePacked 63 1 false
    [(0x7000620070000002, .force 47 31 (.force 13 14 (.force 42 32 (.force 8 4 (.fork 25 49 59))))),
    (0xff01ddf0f0e0fdc, .force 13 14 (.force 31 47 (.force 29 46 (.force 45 61 (.fork 30 28 60))))),
    (0x6000, .force 4 8 (.force 46 29 (.force 47 31 (.force 45 44 (.force 42 32 (.force 43 3 (.fork 41 33 40))))))),
    (0x800080000000, .force 3 43 (.force 6 9 (.force 1 2 (.force 29 46 (.force 13 14 (.force 49 25 (.force 33 17 (.fork 45 41 61))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5006408100_222000005011,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_5006408100_22200005011,
     True.intro⟩

public theorem win_2000c02108_d031 : Winning 27 0x2000c02108 0xd031 :=
  nodePacked 10 1 false
    [(0xedfdfddffd3f0006, .force 9 11 (.force 25 49 (.fork 41 57 60))),
    (0x2000002000a40, .force 7 52 (.force 41 60 (.force 45 33 (.force 61 29 (.fork 21 1 20))))),
    (0x1200020000000000, .force 11 9 (.force 25 49 (.force 59 42 (.fork 43 27 63))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c02508_d0b1,
     True.intro⟩

public theorem win_2000c02108_d411 : Winning 27 0x2000c02108 0xd411 :=
  nodePacked 5 1 false
    [(0xffdfffdfff0f0a82, .fork 21 20 53),
    (0x20000000300000, .force 9 1 (.force 25 49 (.fork 41 57 60)))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c02128_d415,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c02128_d451,
     True.intro⟩

public theorem win_2000c04108_b031 : Winning 27 0x2000c04108 0xb031 :=
  nodePacked 10 1 false
    [(0xf0002f0020200002, .force 9 11 (.force 6 2 (.force 7 52 (.force 38 54 (.fork 39 36 55))))),
    (0x44, .force 7 52 (.force 9 11 (.force 41 60 (.force 25 57 (.force 42 59 (.fork 43 40 63)))))),
    (0x80, .force 6 2 (.force 38 54 (.force 26 50 (.force 41 60 (.fork 11 9 56))))),
    (0xfffd0dfdf1f0800, .force 60 41 (.force 63 43 (.force 62 61 (.fork 2 6 42))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c04508_b231,
     True.intro⟩

end TicTacToe.Qubic
