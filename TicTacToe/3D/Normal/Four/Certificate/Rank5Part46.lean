module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600002_20000003011 : Winning 28 0x2004600002 0x20000003011 :=
  nodePacked 8 2 false
    [(0xfffcfddd03100ee4, .force 16 31 (.force 18 30 (.force 17 19 (.force 33 49 (.fork 48 3 15))))),
    (0x3000208000008, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x4000, .force 15 48 (.force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))),
    (0x60000, .force 5 53 (.force 16 31 (.force 20 23 (.force 24 28 (.force 52 7 (.force 56 40 (.fork 48 15 60))))))),
    (0x800000, .force 7 52 (.force 15 48 (.force 3 11 (.force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.force 27 39 (.fork 25 24 28))))))))),
    (0x20000000, .force 16 31 (.force 20 23 (.force 18 30 (.force 28 24 (.fork 19 17 25)))))]
    [15, 16, 19, 28, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2000000b011,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2804608004_d040000080088),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_20000083011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_20010003011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_20040003011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_20080003011,
     True.intro⟩

public theorem win_2004600002_20000042081 : Winning 28 0x2004600002 0x20000042081 :=
  nodePacked 24 2 false
    [(0xfffffddf6a0adf7c, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 25 27 (.force 17 29 (.force 49 33 (.force 48 15 (.force 12 36 (.fork 51 38 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_20000842001 : Winning 28 0x2004600002 0x20000842001 :=
  nodePacked 38 2 false
    [(0xff0ffd9ffb1bdf0c, .force 7 52 (.force 6 54 (.fork 5 4 53))),
    (0x70000000000050, .force 50 14 (.force 36 39 (.force 48 15 (.force 12 24 (.fork 51 25 49))))),
    (0xa0, .force 50 14 (.force 39 36 (.force 55 4 (.force 15 48 (.force 51 27 (.force 63 59 (.fork 31 16 47))))))),
    (0x80000000000000, .force 50 14 (.force 54 6 (.force 53 5 (.force 58 62 (.fork 48 15 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_20002000281 : Winning 28 0x2004600002 0x20002000281 :=
  nodePacked 57 2 false
    [(0xddddfddd0110fd5c, .force 18 30 (.force 16 31 (.force 17 19 (.force 49 33 (.fork 53 5 61))))),
    (0x2020000000000020, .force 18 30 (.force 16 31 (.force 17 19 (.force 33 49 (.fork 48 3 15))))),
    (0xb8890000, .force 53 5 (.force 49 61 (.force 33 17 (.force 18 30 (.fork 48 3 15))))),
    (0x2000200060000, .force 48 15 (.force 16 31 (.force 20 23 (.force 24 28 (.force 36 12 (.force 4 52 (.fork 38 39 55)))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014420000_1000008022204000,
     True.intro⟩

public theorem win_2004600002_20040002081 : Winning 28 0x2004600002 0x20040002081 :=
  nodePacked 17 2 false
    [(0xfffffddf0990df7c, .force 16 31 (.force 19 18 (.fork 25 28 29))),
    (0xb2090000, .force 33 49 (.force 48 15 (.force 3 18 (.force 23 20 (.force 63 43 (.fork 53 5 58)))))),
    (0x40000, .force 16 31 (.force 20 23 (.force 28 24 (.fork 25 19 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_20040802001 : Winning 28 0x2004600002 0x20040802001 :=
  nodePacked 38 2 false
    [(0xff0ffd9fbb1fdf0c, .force 7 52 (.force 6 54 (.fork 5 4 53))),
    (0x70000000000050, .force 50 14 (.force 36 39 (.force 48 15 (.force 12 24 (.fork 51 25 49))))),
    (0xa0, .force 50 14 (.force 39 36 (.force 55 4 (.force 15 48 (.force 51 27 (.force 63 59 (.fork 31 16 47))))))),
    (0x80000000000000, .force 16 31 (.force 50 14 (.force 7 52 (.force 36 39 (.force 48 15 (.force 12 24 (.fork 51 25 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_20042000081 : Winning 28 0x2004600002 0x20042000081 :=
  nodePacked 36 2 false
    [(0xfd6ffd0fb90ffd6c, .force 20 23 (.force 4 52 (.fork 38 39 55))),
    (0x10004000000010, .force 16 31 (.force 48 15 (.force 20 23 (.fork 24 12 28)))),
    (0x900000, .force 5 53 (.force 9 13 (.force 38 39 (.force 55 4 (.force 6 54 (.force 12 3 (.fork 48 15 24))))))),
    (0x80008000000000, .force 16 31 (.force 48 15 (.force 24 12 (.fork 20 23 28))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200c600004_20044400010008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200c600004_20444000010008,
     True.intro⟩

public theorem win_2004600002_24800002004 : Winning 28 0x2004600002 0x24800002004 :=
  nodePacked 44 0 false
    [(0xffffed972000dff9, .force 16 31 (.force 20 23 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x80010000, .force 5 53 (.force 7 52 (.force 15 48 (.force 0 10 (.force 3 11 (.force 23 20 (.fork 63 42 43))))))),
    (0x5b9e0000, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_124000002004 : Winning 28 0x2004600002 0x124000002004 :=
  nodePacked 35 0 false
    [(0xffffed972000dff9, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x80010000, .force 18 30 (.force 48 15 (.force 3 33 (.force 19 51 (.force 23 20 (.force 53 5 (.fork 63 43 58))))))),
    (0x5b9e0000, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_1020002000081 : Winning 28 0x2004600002 0x1020002000081 :=
  nodePacked 42 2 false
    [(0x40800300008028, .force 16 31 (.force 18 30 (.force 2 62 (.force 50 34 (.force 10 58 (.fork 14 6 38)))))),
    (0xb9ba399cb99b3910, .force 32 47 (.force 58 10 (.force 30 18 (.force 62 2 (.force 50 54 (.fork 14 38 46)))))),
    (0x400400000004440, .force 18 30 (.force 16 31 (.force 17 19 (.force 33 49 (.force 32 47 (.force 34 35 (.fork 2 50 62))))))),
    (0x4000000000, .force 2 62 (.force 18 30 (.force 16 31 (.force 17 19 (.force 33 49 (.force 32 47 (.fork 34 35 50))))))),
    (0x4000000000000000, .force 18 30 (.force 16 31 (.force 17 19 (.force 33 49 (.force 32 47 (.force 34 35 (.force 50 2 (.fork 38 14 46))))))))]
    [2, 9, 18, 30, 50, 57] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6006200100_60000019010,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6006200100_70000019000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6006200100_60000019020,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6006200100_20060000019000,
     moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 58 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_1710e200000_9168001080010))),
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6006200100_e0000019000,
     True.intro⟩

public theorem win_2004600002_2020000000111 : Winning 28 0x2004600002 0x2020000000111 :=
  nodePacked 12 2 false
    [(0xffd0fddefb9e0ccc, .force 15 48 (.force 13 14 (.fork 5 9 53))),
    (0x2100000000e220, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0xc000100010000, .force 5 53 (.force 13 9 (.fork 15 14 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2020000001011 : Winning 28 0x2004600002 0x2020000001011 :=
  nodePacked 8 2 false
    [(0xfff5fddb0800eeec, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x80004f38f0000, .force 5 53 (.force 7 52 (.force 9 13 (.force 11 10 (.fork 15 3 48))))),
    (0x100000, .force 15 48 (.force 5 53 (.force 9 13 (.force 11 10 (.fork 7 3 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2024800000001 : Winning 28 0x2004600002 0x2024800000001 :=
  nodePacked 44 2 false
    [(0xfffded972000fffc, .force 16 31 (.force 20 23 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x10000, .force 5 53 (.force 9 13 (.force 7 52 (.force 6 4 (.force 18 30 (.force 48 15 (.fork 3 12 33))))))),
    (0xdb9e0000, .force 5 53 (.force 9 13 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2124000000001 : Winning 28 0x2004600002 0x2124000000001 :=
  nodePacked 35 2 false
    [(0xfffded972000fffc, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x10000, .force 18 30 (.force 48 15 (.force 3 33 (.force 7 52 (.force 5 53 (.force 9 13 (.fork 6 4 12))))))),
    (0xdb9e0000, .force 5 53 (.force 9 13 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_8020000008021 : Winning 28 0x2004600002 0x8020000008021 :=
  nodePacked 10 2 false
    [(0x6ff75d5b20007bdc, .force 16 31 (.force 20 23 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x9000a00091990000, .force 42 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34))))),
    (0x42040000, .force 7 52 (.force 23 20 (.force 39 55 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 38 36 50)))))))]
    [17, 27, 34, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600402_8020000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600402_8020008008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600402_8020400008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600402_8028000008021,
     True.intro⟩

public theorem win_2004600002_8020000020021 : Winning 28 0x2004600002 0x8020000020021 :=
  nodePacked 34 2 false
    [(0x66e070ca730c7744, .force 15 48 (.force 7 52 (.force 3 11 (.force 23 20 (.force 63 43 (.fork 31 16 47)))))),
    (0x89038d0188010808, .force 18 30 (.force 50 2 (.force 38 14 (.force 6 54 (.force 39 36 (.force 55 4 (.fork 7 23 52))))))),
    (0x1010001000900090, .force 18 30 (.force 2 50 (.force 16 31 (.force 42 62 (.force 32 47 (.force 33 35 (.fork 48 3 15)))))))]
    [15, 50] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600204_1040000041048,
     moveForcesPacked 15 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404608002_d020000020021),
     True.intro⟩

public theorem win_2004600002_8020400000021 : Winning 28 0x2004600002 0x8020400000021 :=
  nodePacked 17 2 false
    [(0xfff5fdd9d99d5bdc, .force 25 29 (.fork 49 13 33)),
    (0x222002400, .force 15 48 (.force 16 31 (.fork 18 19 30)))]
    [15, 49] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600044_1040000041208,
     moveForcesPacked 15 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004628002_b020400000021),
     True.intro⟩

public theorem win_2004600002_10020000042001 : Winning 28 0x2004600002 0x10020000042001 :=
  nodePacked 24 2 false
    [(0xffeffddf6a0adffc, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 25 27 (.force 17 29 (.force 49 33 (.force 48 15 (.force 51 50 (.fork 12 36 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_10020040002001 : Winning 28 0x2004600002 0x10020040002001 :=
  nodePacked 25 2 false
    [(0xffeffddf2006dffc, .force 16 31 (.force 28 19 (.fork 20 23 24))),
    (0x90090000, .force 5 53 (.force 24 27 (.force 48 15 (.force 12 36 (.force 51 38 (.force 49 50 (.fork 17 29 33))))))),
    (0x9900000, .force 17 29 (.force 33 49 (.force 48 15 (.force 18 3 (.fork 16 19 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_200020002000081 : Winning 28 0x2004600002 0x200020002000081 :=
  nodePacked 9 2 false
    [(0xfddffddff99fdd5c, .fork 5 13 53),
    (0x2020, .force 16 31 (.force 18 30 (.force 17 19 (.force 33 49 (.fork 48 3 15))))),
    (0x20000000000000, .force 16 31 (.force 18 30 (.force 17 19 (.force 48 15 (.fork 33 3 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_222020000000001 : Winning 28 0x2004600002 0x222020000000001 :=
  nodePacked 61 2 false
    [(0xddddfddf2000fdfc, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x80010000, .force 52 7 (.force 48 15 (.force 60 56 (.force 18 30 (.force 3 33 (.force 23 20 (.fork 63 43 62))))))),
    (0x199a0000, .force 30 18 (.force 15 48 (.force 60 45 (.force 63 62 (.fork 31 16 47))))),
    (0x40040000, .force 20 23 (.force 16 31 (.force 52 7 (.force 36 4 (.force 48 15 (.fork 24 12 28))))))]
    [9, 25] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6014480000_e2020008,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6014480000_e2200008,
     True.intro⟩

public theorem win_2004600002_10000200000000e0 : Winning 28 0x2004600002 0x10000200000000e0 :=
  nodePacked 4 0 false
    [(0xee6efd0ffb0fff0d, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x19100d000100000, .force 16 31 (.force 18 30 (.force 17 19 (.force 49 33 (.fork 25 13 29))))),
    (0x800000, .force 16 31 (.force 48 15 (.force 0 32 (.force 3 2 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000000002111 : Winning 28 0x2004600002 0x2000000000002111 :=
  nodePacked 12 2 false
    [(0xdffedfcf4a0e4acc, .force 20 23 (.force 48 15 (.force 24 36 (.fork 16 28 31)))),
    (0x1000000008420, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x1091910000, .force 18 30 (.force 48 15 (.force 3 33 (.force 60 41 (.fork 52 7 56)))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601002_2000000020002111,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601002_2000200000002111,
     True.intro⟩

public theorem win_2004600002_2000000000003011 : Winning 28 0x2004600002 0x2000000000003011 :=
  nodePacked 8 2 false
    [(0xdff7dfdb08000eec, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x80004928a4000, .force 15 48 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x40000, .force 5 53 (.force 16 31 (.force 20 23 (.force 24 28 (.force 52 7 (.force 56 40 (.fork 48 15 60))))))),
    (0x1100000, .force 16 31 (.force 18 30 (.force 17 19 (.force 33 49 (.fork 48 3 15))))),
    (0x40000000, .force 7 52 (.force 15 48 (.force 11 3 (.force 16 31 (.force 20 23 (.force 56 41 (.fork 24 28 40)))))))]
    [15, 16, 29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_200000000000b011,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2804608004_400d000000080088),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2000000020003011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2000200000003011,
     True.intro⟩

public theorem win_2004600002_2000000000042081 : Winning 28 0x2004600002 0x2000000000042081 :=
  nodePacked 45 2 false
    [(0xcffedddcbb9a5f74, .force 15 48 (.force 60 30 (.fork 41 3 33))),
    (0x1001000140008008, .force 20 23 (.force 16 31 (.force 28 24 (.force 33 41 (.force 17 49 (.fork 25 19 29)))))),
    (0x10000, .force 33 41 (.force 17 49 (.force 25 29 (.force 28 19 (.force 24 27 (.force 48 15 (.force 12 36 (.force 44 60 (.force 47 46 (.force 42 32 (.force 62 2 (.force 59 8 (.force 51 38 (.force 63 55 (.fork 53 5 58))))))))))))))),
    (0x20200000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.fork 15 48 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000002000111 : Winning 28 0x2004600002 0x2000000002000111 :=
  nodePacked 12 2 false
    [(0xd7defbdef99e0ccc, .force 15 48 (.force 13 14 (.fork 5 9 53))),
    (0x20000100006220, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x8000, .force 5 53 (.force 7 52 (.force 9 13 (.force 3 6 (.force 18 30 (.force 33 48 (.fork 41 45 60))))))),
    (0x1000000010000, .force 5 53 (.force 7 52 (.force 9 13 (.force 3 6 (.force 11 15 (.fork 41 56 60))))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601002_2000040002000111,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601002_2800000002000111,
     True.intro⟩

public theorem win_2004600002_2000000002001011 : Winning 28 0x2004600002 0x2000000002001011 :=
  nodePacked 8 2 false
    [(0xcee6dd8eb88a6664, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x1000000008008, .force 5 53 (.force 16 31 (.force 20 23 (.force 24 28 (.force 56 40 (.force 11 41 (.fork 9 10 13))))))),
    (0x1110221101100880, .force 16 31 (.force 18 30 (.force 17 19 (.force 33 49 (.fork 48 3 15))))),
    (0x40050000, .force 5 53 (.force 7 52 (.force 9 13 (.force 11 10 (.fork 15 3 48)))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2000004002001011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2008000002001011,
     True.intro⟩

public theorem win_2004600002_2000000020002011 : Winning 28 0x2004600002 0x2000000020002011 :=
  nodePacked 45 2 false
    [(0xcffedfdf9b9b4eec, .force 30 18 (.fork 15 48 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400080_1000000010001e,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400080_1000000010001d,
     True.intro⟩

public theorem win_2004600002_2000000020002014 : Winning 28 0x2004600002 0x2000000020002014 :=
  nodePacked 45 0 false
    [(0xcffedfdf9b9b5fe9, .force 15 48 (.fork 30 18 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000020002024 : Winning 28 0x2004600002 0x2000000020002024 :=
  nodePacked 45 0 false
    [(0xcffedfdf9b9b5fd9, .force 15 48 (.fork 30 18 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000020002081 : Winning 28 0x2004600002 0x2000000020002081 :=
  nodePacked 45 2 false
    [(0xcffedfdf9b9b5f7c, .force 30 18 (.fork 15 48 60)),
    (0x1001000040008000, .force 5 53 (.force 20 23 (.force 16 31 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 33 41 49))))))),
    (0x40000, .force 15 48 (.force 60 30 (.fork 41 3 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000020002084 : Winning 28 0x2004600002 0x2000000020002084 :=
  nodePacked 45 0 false
    [(0xcffedfdf9b9b5f79, .force 15 48 (.fork 30 18 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 31 16 (.force 5 53 (.force 15 48 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000020102004 : Winning 28 0x2004600002 0x2000000020102004 :=
  nodePacked 45 0 false
    [(0xcffedfdf9b8b5ff9, .force 15 48 (.fork 30 18 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000020802001 : Winning 28 0x2004600002 0x2000000020802001 :=
  nodePacked 45 2 false
    [(0xcffedfdf9b1b5ffc, .force 30 18 (.fork 15 48 60)),
    (0x1001000000008000, .force 33 41 (.force 17 49 (.force 18 30 (.fork 16 19 31)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000020802004 : Winning 28 0x2004600002 0x2000000020802004 :=
  nodePacked 45 0 false
    [(0xcffedfdf9b1b5ff9, .force 15 48 (.fork 30 18 60)),
    (0x1001000000008000, .force 33 41 (.force 17 49 (.force 18 30 (.fork 16 19 31)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000000042000081 : Winning 28 0x2004600002 0x2000000042000081 :=
  nodePacked 60 2 false
    [(0xceeefddfb99f7354, .force 48 15 (.force 56 52 (.fork 41 3 11))),
    (0x20000000028, .force 16 31 (.force 20 23 (.force 28 24 (.force 12 44 (.force 15 48 (.force 14 13 (.force 38 50 (.force 4 55 (.force 39 36 (.force 54 6 (.fork 51 27 57))))))))))),
    (0x111000000008c00, .force 16 31 (.force 5 53 (.force 9 13 (.force 3 41 (.force 12 6 (.force 28 44 (.fork 20 23 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000004020002001 : Winning 28 0x2004600002 0x2000004020002001 :=
  nodePacked 45 2 false
    [(0xcffedf9f9b9b5ffc, .force 30 18 (.fork 15 48 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000004020002004 : Winning 28 0x2004600002 0x2000004020002004 :=
  nodePacked 45 0 false
    [(0xcffedf9f9b9b5ff9, .force 15 48 (.fork 30 18 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000002011 : Winning 28 0x2004600002 0x2000200000002011 :=
  nodePacked 29 2 false
    [(0xdfffdfdf0b9aceec, .force 30 18 (.fork 31 16 28)),
    (0xd0050000, .force 23 20 (.force 52 7 (.force 48 15 (.force 60 56 (.force 3 41 (.force 63 43 (.fork 53 5 58)))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00010_80008000000087,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00010_8000800000008b,
     True.intro⟩

public theorem win_2004600002_2000200000002014 : Winning 28 0x2004600002 0x2000200000002014 :=
  nodePacked 29 0 false
    [(0xdfffdfdf0b9adfe9, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 5 53 (.force 7 52 (.force 15 48 (.force 0 10 (.force 3 11 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000002024 : Winning 28 0x2004600002 0x2000200000002024 :=
  nodePacked 29 0 false
    [(0xdfffdfdf0b9adfd9, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 7 52 (.force 15 48 (.force 3 11 (.force 25 17 (.force 23 20 (.force 39 55 (.fork 27 24 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000002081 : Winning 28 0x2004600002 0x2000200000002081 :=
  nodePacked 29 2 false
    [(0xdfffdfdf0b9adf7c, .force 30 18 (.fork 31 16 28)),
    (0x90010000, .force 17 25 (.force 18 30 (.force 33 49 (.fork 48 3 15)))),
    (0x40040000, .force 16 31 (.force 20 23 (.force 24 28 (.fork 25 17 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000002084 : Winning 28 0x2004600002 0x2000200000002084 :=
  nodePacked 29 0 false
    [(0xdfffdfdf0b9adf79, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 5 53 (.force 15 48 (.force 0 10 (.force 20 23 (.force 63 42 (.force 12 46 (.force 4 8 (.force 36 52 (.fork 38 39 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000102004 : Winning 28 0x2004600002 0x2000200000102004 :=
  nodePacked 29 0 false
    [(0xdfffdfdf0a8adff9, .force 31 16 (.fork 30 18 28)),
    (0xd1050000, .force 5 53 (.force 7 52 (.force 15 48 (.force 0 10 (.force 63 42 (.force 12 46 (.fork 4 6 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000802001 : Winning 28 0x2004600002 0x2000200000802001 :=
  nodePacked 29 2 false
    [(0xdfffdfdf0b1adffc, .force 30 18 (.fork 31 16 28)),
    (0xd0010000, .force 5 53 (.force 17 25 (.force 52 7 (.force 48 15 (.force 60 56 (.force 3 41 (.fork 33 18 49))))))),
    (0x40000, .force 31 16 (.force 28 30 (.fork 25 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000200000802004 : Winning 28 0x2004600002 0x2000200000802004 :=
  nodePacked 29 0 false
    [(0xdfffdfdf0b1adff9, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 5 53 (.force 7 52 (.force 15 48 (.force 0 10 (.force 63 42 (.force 12 46 (.fork 4 6 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000204000002001 : Winning 28 0x2004600002 0x2000204000002001 :=
  nodePacked 29 2 false
    [(0xdfffdf9f0b9adffc, .force 30 18 (.fork 31 16 28)),
    (0x90010000, .force 17 25 (.force 18 30 (.force 33 49 (.fork 48 3 15)))),
    (0x40040000, .force 16 31 (.force 20 23 (.force 24 28 (.fork 25 17 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000204000002004 : Winning 28 0x2004600002 0x2000204000002004 :=
  nodePacked 29 0 false
    [(0xdfffdf9f0b9adff9, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 5 53 (.force 7 52 (.force 4 6 (.force 15 48 (.force 3 11 (.force 20 23 (.force 60 41 (.fork 0 10 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2008000000000111 : Winning 28 0x2004600002 0x2008000000000111 :=
  nodePacked 12 2 false
    [(0xddd4ffdbfb9d00cc, .force 5 53 (.force 13 9 (.fork 15 14 48))),
    (0x22300000000ee20, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601002_2008000000020111,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601002_2008000400000111,
     True.intro⟩

public theorem win_2004600002_2008000000001011 : Winning 28 0x2004600002 0x2008000000001011 :=
  nodePacked 8 2 false
    [(0xdff6ff8b2000eeec, .force 20 23 (.force 16 31 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0xd98d0000, .force 5 53 (.force 7 52 (.force 9 13 (.force 11 10 (.fork 15 3 48))))),
    (0x1001000100000, .force 16 31 (.force 18 30 (.force 17 19 (.force 49 33 (.fork 25 13 29)))))]
    [17, 25, 34, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2008000000021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2008000002001011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2008000400001011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600102_2008004000001011,
     True.intro⟩

public theorem win_2004600002_2008000000020011 : Winning 28 0x2004600002 0x2008000000020011 :=
  nodePacked 34 2 false
    [(0xcee6dd59b3996a44, .force 18 30 (.force 48 15 (.force 3 33 (.force 60 41 (.fork 52 7 56))))),
    (0x1111220000008088, .force 18 30 (.force 16 31 (.force 5 53 (.force 20 23 (.force 13 9 (.force 28 24 (.fork 25 19 49))))))),
    (0x8208000420, .force 7 52 (.force 15 48 (.force 3 11 (.force 60 41 (.fork 30 18 45))))),
    (0x40040000, .force 16 31 (.force 48 15 (.force 5 53 (.force 20 23 (.force 13 9 (.force 28 24 (.fork 25 19 49)))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600204_4000000800081048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600204_4008000000081048,
     True.intro⟩

public theorem win_2004600002_2008000400000011 : Winning 28 0x2004600002 0x2008000400000011 :=
  nodePacked 17 2 false
    [(0xdff7ffdb3b90eeec, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 25 29 (.fork 49 13 33))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600044_4000000800081208,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600044_4008000000081208,
     True.intro⟩

public theorem win_2004600002_2010000000042001 : Winning 28 0x2004600002 0x2010000000042001 :=
  nodePacked 45 2 false
    [(0xcfeedddcbb9a5ff4, .force 15 48 (.force 60 30 (.fork 41 3 33))),
    (0x1001000140008008, .force 20 23 (.force 16 31 (.force 28 24 (.force 33 41 (.force 17 49 (.fork 25 19 29)))))),
    (0x10000, .force 20 23 (.force 33 41 (.force 17 49 (.force 25 29 (.force 24 27 (.force 19 28 (.force 48 15 (.force 12 36 (.force 51 38 (.force 35 3 (.force 32 34 (.force 42 47 (.force 59 8 (.force 63 55 (.fork 53 5 58))))))))))))))),
    (0x20200000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.fork 15 48 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2010000020002001 : Winning 28 0x2004600002 0x2010000020002001 :=
  nodePacked 45 2 false
    [(0xcfeedfdf9b9b5ffc, .force 30 18 (.fork 15 48 60)),
    (0x1001000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40000, .force 15 48 (.force 60 30 (.fork 41 3 33))),
    (0x40000000, .force 33 41 (.force 17 49 (.force 48 15 (.force 18 3 (.fork 16 19 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2010000020002004 : Winning 28 0x2004600002 0x2010000020002004 :=
  nodePacked 45 0 false
    [(0xceeedfdf9b9b5ff9, .force 15 48 (.fork 30 18 60)),
    (0x1101000000008000, .force 16 31 (.force 33 41 (.force 17 49 (.fork 18 19 30)))),
    (0x40040000, .force 31 16 (.force 5 53 (.force 15 48 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2010200000002001 : Winning 28 0x2004600002 0x2010200000002001 :=
  nodePacked 29 2 false
    [(0xdfefdfdf0b9adffc, .force 30 18 (.fork 31 16 28)),
    (0x90010000, .force 17 25 (.force 18 30 (.force 33 49 (.fork 48 3 15)))),
    (0x40040000, .force 16 31 (.force 20 23 (.force 24 28 (.fork 25 17 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2010200000002004 : Winning 28 0x2004600002 0x2010200000002004 :=
  nodePacked 29 0 false
    [(0xdfefdfdf0b9adff9, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 5 53 (.force 15 48 (.force 0 10 (.force 20 23 (.force 63 42 (.force 12 46 (.force 4 8 (.force 6 7 (.fork 38 54 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2020000020002001 : Winning 28 0x2004600002 0x2020000020002001 :=
  nodePacked 45 2 false
    [(0xcc0cdddddb9f5774, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60)))),
    (0x11d1020200008888, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400080_d0000000100018,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400080_70000000100018,
     True.intro⟩

public theorem win_2004600002_2020000020002004 : Winning 28 0x2004600002 0x2020000020002004 :=
  nodePacked 45 0 false
    [(0xcc0cdddddb9f5771, .force 7 52 (.force 41 33 (.force 11 56 (.fork 3 15 60)))),
    (0x11d1020200008888, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400080_d0000000100810,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400080_70000000100810,
     True.intro⟩

public theorem win_2004600002_2020200000002001 : Winning 28 0x2004600002 0x2020200000002001 :=
  nodePacked 29 2 false
    [(0xdddddfdf4004dffc, .force 16 31 (.force 20 23 (.force 24 28 (.fork 25 17 27)))),
    (0x9b9b0000, .force 18 30 (.force 52 7 (.force 48 15 (.force 60 56 (.fork 3 33 41)))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00010_b0008000000081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00010_e0008000000081,
     True.intro⟩

public theorem win_2004600002_2020200000002004 : Winning 28 0x2004600002 0x2020200000002004 :=
  nodePacked 29 0 false
    [(0xdddddfdf0b9adff9, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 7 52 (.force 15 48 (.force 3 11 (.force 25 17 (.force 27 24 (.force 39 51 (.fork 23 20 55)))))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00010_b0008000000180,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00010_e0008000000180,
     True.intro⟩

public theorem win_2004600002_2020200020000001 : Winning 28 0x2004600002 0x2020200020000001 :=
  nodePacked 13 2 false
    [(0xdfdddfdd0990dffc, .force 49 25 (.force 16 31 (.force 17 33 (.fork 18 19 30)))),
    (0x2d20f0000, .force 5 9 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004602002_2022200020000001,
     True.intro⟩

public theorem win_2004600002_2022000000000081 : Winning 28 0x2004600002 0x2022000000000081 :=
  nodePacked 57 2 false
    [(0xdd5dff5f2000ff7c, .force 20 23 (.force 18 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x90090000, .force 23 20 (.force 18 30 (.force 48 15 (.force 3 33 (.force 63 43 (.force 60 41 (.force 56 52 (.force 59 58 (.fork 51 54 55))))))))),
    (0x60000, .force 48 15 (.force 16 31 (.force 20 23 (.force 24 28 (.force 36 12 (.force 4 52 (.fork 38 39 55))))))),
    (0x8000800b900000, .force 48 15 (.force 16 31 (.force 18 30 (.force 3 33 (.force 60 41 (.force 19 17 (.fork 51 35 54))))))),
    (0x40000000, .force 48 15 (.force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.force 3 33 (.force 51 35 (.fork 60 41 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2022000000000201 : Winning 28 0x2004600002 0x2022000000000201 :=
  nodePacked 57 2 false
    [(0xddddffdf2000fdfc, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x9b9b0000, .force 48 15 (.force 52 7 (.force 60 56 (.force 3 41 (.fork 18 30 33))))),
    (0x40040000, .force 23 20 (.force 7 52 (.force 15 48 (.force 3 11 (.force 63 43 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
