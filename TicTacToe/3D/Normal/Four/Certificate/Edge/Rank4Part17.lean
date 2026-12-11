module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11009_1000000a00020 : Winning 29 0x11009 0x1000000a00020 :=
  nodePacked 22 1 false
    [(0x2, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0xcfdee0dfee0eefd4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x30001d0011100000, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0x20000000000, .force 1 2 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_8004000500040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_48000000500040,
     True.intro⟩

public theorem win_11009_1000000a00040 : Winning 29 0x11009 0x1000000a00040 :=
  nodePacked 60 1 false
    [(0xeffeeeffee4eefb6, .force 20 40 (.fork 28 24 44)),
    (0x10001100000, .force 22 41 (.force 28 44 (.force 19 25 (.force 17 18 (.fork 51 34 35))))),
    (0x100000000000, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4080000828,
     True.intro⟩

public theorem win_11009_1000000a00100 : Winning 29 0x11009 0x1000000a00100 :=
  nodePacked 22 1 false
    [(0x3100190011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0xcefee0ffee0eeef4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x20000000000, .force 1 2 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44))))))),
    (0x40000000000, .force 1 2 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000000a00200 : Winning 29 0x11009 0x1000000a00200 :=
  nodePacked 60 1 false
    [(0xeffeeeffee4eedf6, .force 20 40 (.fork 28 24 44)),
    (0x10001100000, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x10000000, .force 20 40 (.force 22 41 (.force 4 8 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x100000000000, .force 20 40 (.force 28 24 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000000a00400 : Winning 29 0x11009 0x1000000a00400 :=
  nodePacked 22 1 false
    [(0x30001d0011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0xcffee0ffee0eebf4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000000b00000 : Winning 29 0x11009 0x1000000b00000 :=
  nodePacked 22 1 false
    [(0x200400ed36, .force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))),
    (0x240, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))))),
    (0xfffeffdffb0e0080, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000000e00000 : Winning 29 0x11009 0x1000000e00000 :=
  nodePacked 20 1 false
    [(0xeffeeeffee0eeff6, .force 28 24 (.fork 60 40 44)),
    (0x1000110011000000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000002400002 : Winning 29 0x11009 0x1000002400002 :=
  nodePacked 28 2 false
    [(0xeffeeeffecaeeff4, .force 60 44 (.fork 20 24 40))]
    [20, 24, 40, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_1000002420010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_1000002440010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_1000402400010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_1000802400010,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9100d_9000002400012),
     True.intro⟩

public theorem win_11009_1000002400004 : Winning 29 0x11009 0x1000002400004 :=
  nodePacked 42 1 false
    [(0x7b9efbbf6996e002, .force 8 4 (.force 9 6 (.force 10 11 (.force 26 58 (.fork 21 31 63))))),
    (0x420, .force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.force 26 31 (.force 14 50 (.force 15 13 (.force 11 7 (.force 41 56 (.force 35 44 (.fork 51 17 19))))))))))),
    (0x40000000000ac0, .force 4 8 (.force 21 63 (.force 38 55 (.force 26 31 (.force 14 50 (.force 15 13 (.fork 10 5 58))))))),
    (0x400004084000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35))))))))),
    (0x20000000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 13 1 (.force 63 21 (.force 29 46 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44)))))))))))]
    [4, 8, 19, 21, 28, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100201009_1024000000014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1024000000012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1024800000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_1064000000002,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100201009_1024800000010,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_10020100b_8001024000000014),
     True.intro⟩

public theorem win_11009_1000002400020 : Winning 29 0x11009 0x1000002400020 :=
  nodePacked 21 1 false
    [(0x2, .force 31 26 (.force 63 42 (.force 15 47 (.force 13 14 (.force 29 46 (.force 45 61 (.fork 30 28 60))))))),
    (0x10, .force 31 26 (.force 63 42 (.force 15 47 (.force 7 11 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0x4, .force 4 8 (.force 26 31 (.force 38 55 (.force 14 50 (.force 15 13 (.force 11 7 (.force 41 56 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))))),
    (0x100, .force 1 2 (.force 26 31 (.force 41 61 (.force 11 56 (.force 15 7 (.force 14 13 (.force 38 50 (.force 44 35 (.force 42 63 (.force 40 43 (.fork 60 20 28))))))))))),
    (0x84000440, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 2 1 (.force 18 50 (.fork 17 19 51))))))),
    (0x200, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 8 4 (.force 24 56 (.fork 20 28 60))))))),
    (0x8cee88ef0886e000, .force 8 4 (.force 26 31 (.force 1 2 (.force 41 61 (.force 11 56 (.fork 9 6 10)))))),
    (0x7310731061100880, .force 2 1 (.force 26 31 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 9 10))))))]
    [19, 28, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_1000002480020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_211009_1000002480020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_1040002400020,
     True.intro⟩

public theorem win_11009_1000002400040 : Winning 29 0x11009 0x1000002400040 :=
  nodePacked 60 1 false
    [(0xefbeeebfecaeefb6, .force 28 44 (.fork 20 24 40))]
    [20, 24, 28, 38, 40, 44, 54] (by decide +kernel)
    ⟨moveForcesPacked 28 44 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_200e200220_2002008100a001)),
     moveForcesPacked 28 44 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600060_20004080008011),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4080008021,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_8000004080008001,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a00020_2800000041a000),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_20004080008001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_804080008001,
     True.intro⟩

public theorem win_11009_1000002400400 : Winning 29 0x11009 0x1000002400400 :=
  nodePacked 51 1 false
    [(0xfff6fff3fdb0ebf6, .force 19 35 (.fork 17 18 34))]
    [17, 18, 19, 34, 35] (by decide +kernel)
    ⟨moveForcesPacked 19 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600060_20004010008081),
     moveForcesPacked 19 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600060_20004010008011),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4010008021,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_10004010008001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_20004010008001,
     True.intro⟩

public theorem win_11009_1000002408000 : Winning 29 0x11009 0x1000002408000 :=
  nodePacked 26 1 false
    [(0x8ce88ef08860990, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 58 (.fork 21 31 63))))),
    (0x7310731061106006, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 58 (.fork 21 31 63))))),
    (0x460, .force 2 1 (.force 4 8 (.force 21 31 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 42 46 63))))))),
    (0x200, .force 8 4 (.force 1 2 (.force 21 31 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 42 43 63))))))),
    (0x420040000000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 21 31 (.force 41 56 (.fork 1 2 61))))))]
    [19, 28, 21, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088009_8000004211000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2088009_8000004211000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088009_8000004601000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088009_8000014201000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088009_1008000004201000,
     True.intro⟩

public theorem win_11009_1000002480000 : Winning 29 0x11009 0x1000002480000 :=
  nodePacked 28 1 false
    [(0xeffeeeffeca6eff6, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020002 : Winning 29 0x11009 0x1000080020002 :=
  nodePacked 63 2 false
    [(0x5000190011d00004, .force 8 4 (.force 42 21 (.force 25 59 (.force 38 51 (.fork 46 29 34))))),
    (0x2ffce0fd6e0ceff0, .force 23 43 (.force 21 42 (.force 20 22 (.force 28 24 (.fork 60 40 44))))),
    (0x40000200000, .force 23 43 (.force 8 4 (.force 9 6 (.force 11 10 (.force 7 15 (.force 55 39 (.force 51 59 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))))))),
    (0x20000000000, .force 29 46 (.force 21 42 (.force 6 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 23 20 43)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_800040008000820,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_c0008000820,
     True.intro⟩

public theorem win_11009_1000080020004 : Winning 29 0x11009 0x1000080020004 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeceff2, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020010 : Winning 29 0x11009 0x1000080020010 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eecefe6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 2 1 (.force 6 9 (.force 42 62 (.force 38 54 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020020 : Winning 29 0x11009 0x1000080020020 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eecefd6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.force 38 51 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020040 : Winning 29 0x11009 0x1000080020040 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eecefb6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020100 : Winning 29 0x11009 0x1000080020100 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeceef6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 2 1 (.force 6 9 (.force 42 62 (.force 38 54 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020200 : Winning 29 0x11009 0x1000080020200 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eecedf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.force 38 51 (.force 6 54 (.force 46 34 (.fork 63 21 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080020400 : Winning 29 0x11009 0x1000080020400 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eecebf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 6 9 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080028000 : Winning 29 0x11009 0x1000080028000 :=
  nodePacked 63 1 false
    [(0x70000a0000d00006, .force 8 4 (.force 42 21 (.force 25 59 (.force 46 29 (.fork 38 34 51))))),
    (0xffef1df7b0c6ff0, .force 23 43 (.force 1 2 (.force 21 42 (.force 41 61 (.fork 22 20 60))))),
    (0x200000, .force 29 46 (.force 23 43 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))),
    (0x40000000000, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 41 21 (.fork 60 22 62)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_40000200821,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_8000040000200820,
     True.intro⟩

public theorem win_11009_1000080040002 : Winning 29 0x11009 0x1000080040002 :=
  nodePacked 60 2 false
    [(0xeffeeeff6eeaeff4, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.force 62 2 (.fork 63 21 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080040004 : Winning 29 0x11009 0x1000080040004 :=
  nodePacked 63 1 false
    [(0x7770bbbb5ddaeee2, .force 8 4 (.force 42 21 (.force 25 59 (.force 38 51 (.fork 46 29 34))))),
    (0x882000000000110, .force 23 43 (.force 29 46 (.force 6 9 (.force 21 42 (.force 22 20 (.force 25 17 (.fork 38 51 54))))))),
    (0x8004002200000, .force 23 43 (.force 29 46 (.force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 13 1 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))))),
    (0x440020000000, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_4040000040024,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_40400040024,
     True.intro⟩

public theorem win_11009_1000080040010 : Winning 29 0x11009 0x1000080040010 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeaefe6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 2 1 (.force 6 9 (.force 42 62 (.force 38 54 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080040020 : Winning 29 0x11009 0x1000080040020 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeaefd6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.force 38 51 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080040040 : Winning 29 0x11009 0x1000080040040 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeaefb6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080040100 : Winning 29 0x11009 0x1000080040100 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeaeef6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 2 1 (.force 6 9 (.force 42 62 (.force 38 54 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080040200 : Winning 29 0x11009 0x1000080040200 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeaedf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 1 2 (.force 8 4 (.force 41 22 (.force 21 61 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080040400 : Winning 29 0x11009 0x1000080040400 :=
  nodePacked 60 1 false
    [(0xeffeeeff6eeaebf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 6 9 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080048000 : Winning 29 0x11009 0x1000080048000 :=
  nodePacked 63 1 false
    [(0x7776bb9f59d86ee6, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x888404022020110, .force 23 43 (.force 1 2 (.force 21 42 (.force 41 61 (.fork 22 20 60))))),
    (0x200000, .force 23 43 (.force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))),
    (0x40000000000, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_40000200025,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8000040000200024,
     True.intro⟩

public theorem win_11009_1000080080002 : Winning 29 0x11009 0x1000080080002 :=
  nodePacked 21 2 false
    [(0x7776bbbf5554eee4, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888404022020110, .force 63 42 (.force 23 43 (.force 20 22 (.force 28 24 (.fork 60 40 44))))),
    (0x8000040000000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_1000080880002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211009_1000088080002,
     True.intro⟩

public theorem win_11009_1000080080004 : Winning 29 0x11009 0x1000080080004 :=
  nodePacked 23 1 false
    [(0x77f2b3bb0d50eee2, .force 8 4 (.force 63 43 (.force 46 29 (.force 42 21 (.force 38 34 (.fork 25 51 59)))))),
    (0x804004450040110, .force 9 6 (.force 63 43 (.force 21 42 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x440020020000, .force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.force 63 43 (.fork 51 25 59))))))),
    (0x200000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.force 13 1 (.force 63 43 (.force 29 46 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))))),
    (0x8008080002000000, .force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 21 38 (.force 20 22 (.force 28 24 (.fork 60 40 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080080010 : Winning 29 0x11009 0x1000080080010 :=
  nodePacked 63 1 false
    [(0x7000000000000006, .force 23 43 (.force 29 46 (.force 6 9 (.force 21 42 (.force 25 17 (.force 38 51 (.fork 22 20 54))))))),
    (0xffef1ff7f06efe0, .force 23 43 (.force 1 2 (.force 21 42 (.force 41 61 (.fork 22 20 60))))),
    (0x100000, .force 2 1 (.force 42 21 (.force 22 62 (.force 41 60 (.fork 43 23 40))))),
    (0xe0000600000, .force 29 46 (.force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44)))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_400080000e0,
     True.intro⟩

public theorem win_11009_1000080080020 : Winning 29 0x11009 0x1000080080020 :=
  nodePacked 60 1 false
    [(0xeffeeeff6666efd6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.force 38 51 (.fork 6 9 54)))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4000080e00,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4000080700,
     True.intro⟩

public theorem win_11009_1000080080040 : Winning 29 0x11009 0x1000080080040 :=
  nodePacked 60 1 false
    [(0xeffeeeff6666efb6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 4 8 (.force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 51 25 (.fork 34 17 46))))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4080000e00,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4080000700,
     True.intro⟩

public theorem win_11009_1000080080100 : Winning 29 0x11009 0x1000080080100 :=
  nodePacked 63 1 false
    [(0x2000020000000006, .force 29 46 (.force 21 42 (.force 25 17 (.force 6 9 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x47fef0ff7d06eef0, .force 23 43 (.force 21 42 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x1800090002500000, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.fork 21 41 42)))))),
    (0x200000, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44)))))))),
    (0x40000000000, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 41 21 (.fork 60 22 62)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006400400_40000042220,
     True.intro⟩

public theorem win_11009_1000080080200 : Winning 29 0x11009 0x1000080080200 :=
  nodePacked 60 1 false
    [(0xeffeeeff6666edf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 4 8 (.force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 54 6 (.fork 51 25 57))))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4000010e00,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4000010700,
     True.intro⟩

public theorem win_11009_1000080080400 : Winning 29 0x11009 0x1000080080400 :=
  nodePacked 60 1 false
    [(0xeffeeeff6666ebf6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 8 4 (.force 2 1 (.force 6 9 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4010000e00,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4010000700,
     True.intro⟩

public theorem win_11009_1000080088000 : Winning 29 0x11009 0x1000080088000 :=
  nodePacked 63 1 false
    [(0x30000b0000500006, .force 29 46 (.force 4 8 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x4ffef0df7b066ff0, .force 23 43 (.force 21 42 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x200000, .force 23 43 (.force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))),
    (0x40000000000, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [23, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_400002000e0,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_40000200061,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8000040000200060,
     True.intro⟩

public theorem win_11009_1000080400002 : Winning 29 0x11009 0x1000080400002 :=
  nodePacked 51 2 false
    [(0xfff6fff37fb0eff4, .force 19 35 (.fork 17 18 34)),
    (0x400020000, .force 6 9 (.force 4 8 (.force 5 7 (.force 38 25 (.force 21 55 (.force 37 53 (.force 39 36 (.fork 15 10 27)))))))),
    (0x8000c0000, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400004 : Winning 29 0x11009 0x1000080400004 :=
  nodePacked 42 1 false
    [(0x7770bbbb5d9aeee2, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x800000000000110, .force 9 6 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x8086400420240000, .force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.force 40 43 (.force 20 60 (.fork 24 28 56))))))),
    (0x4002000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35))))))))),
    (0x8000000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 25 59 (.force 41 57 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400010 : Winning 29 0x11009 0x1000080400010 :=
  nodePacked 63 1 false
    [(0x37f6bbb31990eee2, .force 29 46 (.force 21 42 (.force 17 25 (.force 19 18 (.fork 51 34 35))))),
    (0x48000008040c0104, .force 9 6 (.force 42 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x8044442220000, .force 29 46 (.force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))),
    (0x400020000000, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 11 8 (.force 42 21 (.force 26 58 (.force 41 56 (.fork 43 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400020 : Winning 29 0x11009 0x1000080400020 :=
  nodePacked 51 1 false
    [(0xfff6fff37fb0efd6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400040 : Winning 29 0x11009 0x1000080400040 :=
  nodePacked 38 1 false
    [(0xfff6ffb37db0efb6, .force 51 25 (.force 19 35 (.fork 17 18 34))),
    (0x80004000e0000, .force 4 8 (.force 21 55 (.force 1 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.force 13 45 (.force 5 9 (.fork 15 10 14)))))))))),
    (0x802000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.fork 17 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400100 : Winning 29 0x11009 0x1000080400100 :=
  nodePacked 63 1 false
    [(0x6000b000000064b6, .force 9 6 (.force 42 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x40, .force 23 43 (.force 29 46 (.force 21 42 (.force 25 17 (.force 38 51 (.force 55 4 (.force 7 39 (.force 15 11 (.force 13 14 (.force 61 45 (.fork 1 2 41))))))))))),
    (0x20000000200, .force 23 43 (.force 46 29 (.force 42 21 (.force 34 38 (.force 17 51 (.force 18 19 (.fork 2 1 50))))))),
    (0x1fbe09bf5f9e8800, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.fork 21 41 42)))))),
    (0x40404020200000, .force 23 43 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35)))))))))),
    (0x40000000000, .force 23 43 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 55 39 (.force 51 59 (.force 25 38 (.force 17 34 (.force 46 29 (.fork 19 18 35))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400200 : Winning 29 0x11009 0x1000080400200 :=
  nodePacked 51 1 false
    [(0xfff6fff37fb0edf6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.force 40 43 (.force 24 56 (.fork 20 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080400400 : Winning 29 0x11009 0x1000080400400 :=
  nodePacked 51 1 false
    [(0xfff6fff37fb0ebf6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080408000 : Winning 29 0x11009 0x1000080408000 :=
  nodePacked 63 1 false
    [(0x3f76bb9b599c6ee2, .force 29 46 (.force 21 42 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x4000440420020004, .force 23 43 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x88000000000110, .force 23 43 (.force 29 46 (.force 21 42 (.force 25 17 (.force 9 6 (.force 41 57 (.fork 1 2 61))))))),
    (0x200000, .force 23 43 (.force 29 46 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35))))))))),
    (0x2000000, .force 23 43 (.force 29 46 (.force 6 9 (.force 4 8 (.force 7 5 (.force 55 39 (.fork 21 38 42))))))),
    (0x4000000000, .force 42 21 (.force 6 9 (.force 46 29 (.force 23 43 (.force 4 8 (.force 7 5 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35))))))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_40000200029,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_8000040000200028,
     True.intro⟩

public theorem win_11009_1000080800002 : Winning 29 0x11009 0x1000080800002 :=
  nodePacked 51 2 false
    [(0xfff6fff37f70eff4, .force 19 35 (.fork 17 18 34)),
    (0xc00060000, .force 25 38 (.force 8 4 (.force 9 6 (.force 42 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4000800222,
     True.intro⟩

public theorem win_11009_1000080800004 : Winning 29 0x11009 0x1000080800004 :=
  nodePacked 51 1 false
    [(0xfff6fff37f70eff2, .force 19 35 (.fork 17 18 34)),
    (0xc00060000, .force 25 38 (.force 8 4 (.force 9 6 (.force 42 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4000100222,
     True.intro⟩

public theorem win_11009_1000080800010 : Winning 29 0x11009 0x1000080800010 :=
  nodePacked 19 1 false
    [(0xfff6fff37f70efe6, .force 17 18 (.fork 51 34 35)),
    (0x400060000, .force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60))))),
    (0x8000800000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 18 17 (.force 50 34 (.force 26 38 (.force 22 30 (.force 28 25 (.fork 60 41 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080800020 : Winning 29 0x11009 0x1000080800020 :=
  nodePacked 51 1 false
    [(0xfff6fff37f70efd6, .force 19 35 (.fork 17 18 34)),
    (0xc00060000, .force 25 38 (.force 1 2 (.force 9 6 (.force 41 57 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4000080222,
     True.intro⟩

public theorem win_11009_1000080800040 : Winning 29 0x11009 0x1000080800040 :=
  nodePacked 51 1 false
    [(0xfff6fff37f70efb6, .force 19 35 (.fork 17 18 34)),
    (0xc00060000, .force 25 38 (.force 1 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.force 9 57 (.force 5 13 (.fork 10 11 15)))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4000010222,
     True.intro⟩

public theorem win_11009_1000080800100 : Winning 29 0x11009 0x1000080800100 :=
  nodePacked 19 1 false
    [(0xfff6fff37f70eef6, .force 17 18 (.fork 51 34 35)),
    (0x400060000, .force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60))))),
    (0x8000800000000, .force 1 2 (.force 9 6 (.force 13 5 (.force 17 18 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000080800200 : Winning 29 0x11009 0x1000080800200 :=
  nodePacked 51 1 false
    [(0xfff6fff37f70edf6, .force 19 35 (.fork 17 18 34)),
    (0xc00060000, .force 4 8 (.force 2 1 (.force 38 25 (.force 21 55 (.force 42 63 (.force 22 62 (.force 54 6 (.fork 60 41 57))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4080000222,
     True.intro⟩

public theorem win_11009_1000080800400 : Winning 29 0x11009 0x1000080800400 :=
  nodePacked 51 1 false
    [(0xfff6fff37f70ebf6, .force 19 35 (.fork 17 18 34)),
    (0xc00060000, .force 25 38 (.force 2 1 (.force 8 4 (.force 9 6 (.force 42 59 (.force 22 62 (.fork 41 57 60)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004600040_4010000222,
     True.intro⟩

public theorem win_11009_1000080808000 : Winning 29 0x11009 0x1000080808000 :=
  nodePacked 63 1 false
    [(0x77f6bb9351506ef6, .force 29 46 (.force 21 42 (.force 17 25 (.force 19 18 (.fork 51 34 35))))),
    (0x808044c02060100, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 41 21 (.fork 60 22 62))))))),
    (0x200000, .force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44)))))))),
    (0x400020000000, .force 2 1 (.force 6 9 (.force 8 4 (.force 42 21 (.force 22 62 (.force 25 59 (.fork 38 51 54)))))))]
    [19, 26, 27, 37] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_400002000e0,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_400002000a1,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_400002000b0,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006400400_80000400002000a0,
     True.intro⟩

public theorem win_11009_1000080880000 : Winning 29 0x11009 0x1000080880000 :=
  nodePacked 27 1 false
    [(0xa002, .force 9 6 (.force 8 4 (.force 11 10 (.force 59 43 (.force 25 42 (.force 26 24 (.fork 41 56 57))))))),
    (0x80, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15))))),
    (0xfffeffff77760800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15))))),
    (0x4000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 4, 5, 6, 8, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1088009_8000010110200,
     True.intro⟩

public theorem win_11009_1000088080000 : Winning 29 0x11009 0x1000088080000 :=
  nodePacked 23 1 false
    [(0xe7f2, .force 63 43 (.force 21 42 (.force 20 22 (.force 28 24 (.fork 60 40 44))))),
    (0x4, .force 63 43 (.force 21 42 (.force 22 20 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))),
    (0xfffeffff77760800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000088800000 : Winning 29 0x11009 0x1000088800000 :=
  nodePacked 19 1 false
    [(0xfff6fff37770eff6, .force 17 18 (.fork 51 34 35)),
    (0x8000c00060000, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000100200002 : Winning 29 0x11009 0x1000100200002 :=
  nodePacked 41 2 false
    [(0xeffeeceeee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000111011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 56 24 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1000100200004 : Winning 29 0x11009 0x1000100200004 :=
  nodePacked 60 1 false
    [(0xeffeeeeeeeceeff2, .force 28 44 (.fork 20 24 40)),
    (0x11001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
