module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100201009_808800010010 : Winning 28 0x100201009 0x808800010010 :=
  nodePacked 43 1 false
    [(0x7fff7376ff5eefe6, .fork 63 23 42),
    (0x8000040000800000, .force 9 6 (.force 1 2 (.force 5 13 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_808800010100 : Winning 28 0x100201009 0x808800010100 :=
  nodePacked 43 1 false
    [(0x7fff7376ff5eeef6, .fork 63 23 42),
    (0x8000040000800000, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_808800030000 : Winning 28 0x100201009 0x808800030000 :=
  nodePacked 43 1 false
    [(0x7fff7376ff50eff6, .fork 63 23 42),
    (0x8000040000800000, .force 9 6 (.force 1 2 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2080049008_8880000b0000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2080049008_8088000b0000,
     True.intro⟩

public theorem win_100201009_808802010000 : Winning 28 0x100201009 0x808802010000 :=
  nodePacked 43 1 false
    [(0x7fff7376fd5eeff6, .fork 63 23 42),
    (0x8000040000800000, .force 9 6 (.force 1 2 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_840000070000 : Winning 28 0x100201009 0x840000070000 :=
  nodePacked 19 1 false
    [(0xf7777bb6fdd0eee6, .force 4 8 (.force 38 55 (.fork 51 25 35))),
    (0x888004800000110, .force 1 2 (.force 9 6 (.force 41 61 (.force 22 60 (.fork 25 28 57))))),
    (0x2000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8400000d0000 : Winning 28 0x100201009 0x8400000d0000 :=
  nodePacked 17 1 false
    [(0xff777bbeddd0eee6, .force 4 8 (.force 25 29 (.fork 38 51 55))),
    (0x88004022000110, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 33 49 (.force 37 53 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_840004010400 : Winning 28 0x100201009 0x840004010400 :=
  nodePacked 58 1 false
    [(0x80000000004010, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x2000000000000802, .force 9 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))),
    (0x44, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 48 53 (.force 36 24 (.force 23 43 (.fork 20 22 52))))))))),
    (0x300, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 48 53 (.force 33 18 (.force 29 46 (.fork 17 25 49))))))))),
    (0x402708ae88ce80a0, .force 4 8 (.force 38 55 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x910711073102000, .force 1 2 (.force 41 61 (.force 6 9 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000, .force 4 8 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.fork 9 6 13))))))))),
    (0x20000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.fork 6 9 7))))))))),
    (0x8048000000000000, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x1200000000000000, .force 1 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 25 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_840080018000 : Winning 28 0x100201009 0x840080018000 :=
  nodePacked 63 1 false
    [(0x74670aae0cdc0ce6, .force 4 8 (.force 38 55 (.force 29 46 (.fork 25 17 51)))),
    (0xb98715073026310, .force 1 2 (.force 41 61 (.force 23 43 (.fork 22 20 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_880800010010 : Winning 28 0x100201009 0x880800010010 :=
  nodePacked 39 1 false
    [(0x2000000000000006, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))),
    (0xfff70767f0e6fe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050080d08000, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x20000000000, .force 2 1 (.force 6 9 (.force 42 63 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 51 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_880800010100 : Winning 28 0x100201009 0x880800010100 :=
  nodePacked 39 1 false
    [(0x1000000006, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))),
    (0x8fff6066ee8eeef0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 44 28 36))))),
    (0x7000170011500000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 4 7 (.force 38 55 (.fork 37 36 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_880800030000 : Winning 28 0x100201009 0x880800030000 :=
  nodePacked 39 1 false
    [(0xff5f7706ffd0e006, .force 6 9 (.force 4 8 (.force 5 7 (.force 38 55 (.fork 37 36 53))))),
    (0xa0007000000ff0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800408009_1101000e0000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800408009_1101000d0000,
     True.intro⟩

public theorem win_100201009_880802010000 : Winning 28 0x100201009 0x880802010000 :=
  nodePacked 39 1 false
    [(0xf77f6136fd5eec06, .force 4 8 (.force 55 38 (.force 7 23 (.fork 6 5 9)))),
    (0x8801040000003f0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x60000800000, .force 9 6 (.force 1 2 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1024000000012 : Winning 28 0x100201009 0x1024000000012 :=
  nodePacked 35 2 false
    [(0xfff6fdb0ffd5efe4, .force 51 19 (.fork 34 17 33)),
    (0x80004000a0000, .force 63 42 (.force 46 29 (.force 43 23 (.force 47 39 (.force 44 45 (.force 60 28 (.fork 40 20 36))))))),
    (0x200000000, .force 51 19 (.force 17 34 (.force 29 25 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1024000000014 : Winning 28 0x100201009 0x1024000000014 :=
  nodePacked 44 1 false
    [(0xeffeecaeefcfefe2, .force 60 28 (.fork 40 20 36)),
    (0x1000010010100000, .force 63 42 (.force 43 23 (.force 46 29 (.force 47 45 (.force 35 39 (.force 51 19 (.fork 34 17 33))))))),
    (0x1000000000, .force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1024800000002 : Winning 28 0x100201009 0x1024800000002 :=
  nodePacked 44 2 false
    [(0xeffeeca6efcfeff4, .force 60 28 (.fork 40 20 36)),
    (0x1000011010100000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1024800000010 : Winning 28 0x100201009 0x1024800000010 :=
  nodePacked 44 1 false
    [(0xeffeeca6efcfefe6, .force 60 28 (.fork 40 20 36)),
    (0x1000011010100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1040004010400 : Winning 28 0x100201009 0x1040004010400 :=
  nodePacked 58 1 false
    [(0x80000000004010, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x2000000000000802, .force 9 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 28 22))))))),
    (0x4, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))),
    (0x806e8886888e00a0, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x40, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 20 22 (.force 36 52 (.fork 40 44 60))))))))),
    (0x200, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 17 25 (.force 33 49 (.fork 34 35 51))))))))),
    (0x1310611071102000, .force 1 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 25 19)))))),
    (0x4000000800400000, .force 4 8 (.force 38 55 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x800100002000000, .force 1 2 (.force 41 61 (.force 6 9 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000, .force 4 8 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.fork 9 6 13))))))))),
    (0x20000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.fork 6 9 7)))))))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym17 (by decide +kernel) (by decide +kernel) win_1026080000020_8020840000208000,
     transportedSparse sym17 (by decide +kernel) (by decide +kernel) win_1026080000020_8020800000208001,
     True.intro⟩

public theorem win_100201009_1040004088000 : Winning 28 0x100201009 0x1040004088000 :=
  nodePacked 37 1 false
    [(0x7bdefbdefbd76806, .force 5 53 (.force 6 9 (.fork 4 7 8))),
    (0x80200000000003f0, .force 1 2 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a00009_b000020001400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a00009_d000020001400000,
     True.intro⟩

public theorem win_100201009_1040004808000 : Winning 28 0x100201009 0x1040004808000 :=
  nodePacked 37 1 false
    [(0x7bdefbdefb5f6806, .force 5 53 (.force 6 9 (.fork 4 7 8))),
    (0x80200000000003f0, .force 1 2 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a00009_b000020000400100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a00009_d000020000400100,
     True.intro⟩

public theorem win_100201009_1040802000040 : Winning 28 0x100201009 0x1040802000040 :=
  nodePacked 60 1 false
    [(0xe7feeae6edcfeeb6, .force 40 20 (.fork 44 28 36)),
    (0x800111010100000, .force 8 4 (.force 1 2 (.fork 41 22 61)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2006a00001_8002008020401000,
     True.intro⟩

public theorem win_100201009_1040804008000 : Winning 28 0x100201009 0x1040804008000 :=
  nodePacked 37 1 false
    [(0x8020000000002266, .force 4 8 (.force 38 55 (.force 36 39 (.force 40 44 (.fork 20 52 60))))),
    (0x7bdefbd6fbdf4990, .force 5 53 (.force 9 6 (.fork 1 2 13)))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a00009_b000020008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a00009_d000020008400000,
     True.intro⟩

public theorem win_100201009_1042000088000 : Winning 28 0x100201009 0x1042000088000 :=
  nodePacked 26 1 false
    [(0x6, .force 4 8 (.force 38 55 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x8eeef9defb9760a0, .force 1 2 (.force 8 4 (.force 41 61 (.force 11 56 (.fork 9 6 10))))),
    (0x640, .force 1 2 (.force 4 8 (.force 16 31 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))),
    (0x7110020000400800, .force 2 1 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 9 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1042000808000 : Winning 28 0x100201009 0x1042000808000 :=
  nodePacked 26 1 false
    [(0x646, .force 31 16 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 28 30 (.force 60 44 (.fork 22 19 41)))))))),
    (0x910, .force 9 6 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x8eeef9defb1f60a0, .force 1 2 (.force 8 4 (.force 41 61 (.force 11 56 (.fork 9 6 10))))),
    (0x7110020000400000, .force 6 9 (.force 2 1 (.force 14 10 (.force 38 50 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1042800008000 : Winning 28 0x100201009 0x1042800008000 :=
  nodePacked 26 1 false
    [(0xe000000004006, .force 4 8 (.force 38 55 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x880000000000110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0xf770fb96f9df28a0, .force 2 1 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 9 10))))),
    (0x4002000640, .force 1 2 (.force 8 4 (.force 16 31 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_1064000000002 : Winning 28 0x100201009 0x1064000000002 :=
  nodePacked 5 2 false
    [(0xf7fea0b2fddfec04, .force 4 8 (.fork 6 7 9)),
    (0x10, .force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 7 11 (.force 22 52 (.force 19 28 (.fork 51 34 35))))))))),
    (0x800000002000080, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 34, 35, 40, 43, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201029_1064000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201029_1064400000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201029_1064800000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201029_1064400000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201029_10e4000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201029_1064800000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201029_10e4000000010,
     True.intro⟩

public theorem win_100201009_4004004010100 : Winning 28 0x100201009 0x4004004010100 :=
  nodePacked 14 1 false
    [(0x246, .force 15 13 (.force 42 63 (.force 37 47 (.fork 5 10 53)))),
    (0xfffbffbefbdea8b0, .force 2 1 (.fork 6 9 10)),
    (0x400, .force 1 2 (.force 13 15 (.fork 9 5 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_4004004100002 : Winning 28 0x100201009 0x4004004100002 :=
  nodePacked 14 2 false
    [(0x400040664, .force 8 4 (.force 42 63 (.force 25 59 (.force 37 47 (.fork 13 15 49))))),
    (0xfffbffbafbcb0990, .force 6 9 (.force 10 2 (.fork 15 5 13))),
    (0xa000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_4014004000002 : Winning 28 0x100201009 0x4014004000002 :=
  nodePacked 14 2 false
    [(0x400040664, .force 8 4 (.force 42 63 (.force 25 59 (.force 37 47 (.fork 13 15 49))))),
    (0xfffbfebafbdb0990, .force 6 9 (.force 10 2 (.fork 15 5 13))),
    (0xa000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_4804004010000 : Winning 28 0x100201009 0x4804004010000 :=
  nodePacked 14 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 13)))),
    (0xfffb7fbefbdea9b0, .force 2 1 (.fork 6 9 10)),
    (0x640, .force 1 2 (.force 13 15 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8020004000810 : Winning 28 0x100201009 0x8020004000810 :=
  nodePacked 56 1 false
    [(0xeee6eceeeacee7e6, .force 48 16 (.force 60 52 (.force 44 28 (.fork 36 24 40)))),
    (0x1011111011110000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8024800000010 : Winning 28 0x100201009 0x8024800000010 :=
  nodePacked 44 1 false
    [(0xeff7eca6efcfefe6, .force 60 28 (.fork 40 20 36)),
    (0x1000011010100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8124000000010 : Winning 28 0x100201009 0x8124000000010 :=
  nodePacked 35 1 false
    [(0xfff6edb0ffdaefe6, .force 48 16 (.fork 33 18 34)),
    (0x1000600050000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8800000070000 : Winning 28 0x100201009 0x8800000070000 :=
  nodePacked 19 1 false
    [(0x200020000e6f6, .force 63 42 (.force 23 43 (.force 22 20 (.force 28 25 (.fork 60 41 44))))),
    (0x100, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xfff57ffcffd00800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_88000000d0000 : Winning 28 0x100201009 0x88000000d0000 :=
  nodePacked 17 1 false
    [(0x7ff73bfeddd0eff6, .force 63 42 (.fork 29 25 46)),
    (0x8000440022000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8808800010000 : Winning 28 0x100201009 0x8808800010000 :=
  nodePacked 43 1 false
    [(0x7ff77376f75e6ff6, .fork 63 23 42),
    (0x8000040000800000, .force 9 6 (.force 1 2 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [15, 27] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2080049008_88000000b0001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2080049008_88004000b0000,
     True.intro⟩

public theorem win_100201009_8880800010000 : Winning 28 0x100201009 0x8880800010000 :=
  nodePacked 39 1 false
    [(0xff776536ff5eec06, .force 4 8 (.force 55 38 (.force 7 23 (.fork 6 5 9)))),
    (0x800040008003f0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 44 28 36))))),
    (0x120000000000, .force 6 9 (.force 4 8 (.force 7 5 (.fork 55 23 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_9004000000012 : Winning 28 0x100201009 0x9004000000012 :=
  nodePacked 14 2 false
    [(0xa664, .force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 62 30 (.fork 60 41 61)))))),
    (0xfff0ffbeffdf0980, .force 6 9 (.force 10 2 (.fork 15 5 13)))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201809_1011020000000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201809_1101020000000012,
     True.intro⟩

public theorem win_100201009_b004000000010 : Winning 28 0x100201009 0xb004000000010 :=
  nodePacked 50 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 9 6 (.force 41 60 (.force 1 61 (.force 5 13 (.force 37 53 (.force 57 25 (.force 45 33 (.force 46 29 (.force 47 44 (.fork 15 10 31))))))))))))),
    (0x4fe0b0aaff0fefe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x3000031000500000, .force 6 9 (.force 2 1 (.force 10 14 (.force 42 63 (.force 37 47 (.fork 5 15 53)))))),
    (0x8010480400800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 40 20 36))))),
    (0x40000000000, .force 6 9 (.force 2 1 (.force 34 18 (.force 33 35 (.force 10 14 (.force 5 15 (.force 37 53 (.force 41 45 (.force 60 22 (.force 44 28 (.fork 40 20 36)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2028600001_7108020,
     True.intro⟩

public theorem win_100201009_d004000000010 : Winning 28 0x100201009 0xd004000000010 :=
  nodePacked 49 1 false
    [(0x400040006, .force 9 6 (.force 42 63 (.force 37 47 (.force 25 13 (.force 57 41 (.fork 53 5 61)))))),
    (0x7ff0bbb8d9d9afe0, .force 1 2 (.force 17 33 (.force 29 25 (.fork 63 42 46)))),
    (0x8000440222020000, .force 1 2 (.force 61 41 (.force 53 57 (.force 9 6 (.fork 5 13 37)))))]
    [14, 26] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002a00041_248004000420000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002a00041_1048004000420000,
     True.intro⟩

public theorem win_100201009_108020004000010 : Winning 28 0x100201009 0x108020004000010 :=
  nodePacked 11 1 false
    [(0xe6e6, .force 42 63 (.force 48 16 (.force 33 18 (.force 34 35 (.force 36 24 (.force 38 46 (.fork 37 39 47))))))),
    (0xfef7fdfefbdf0100, .force 1 2 (.force 9 6 (.force 5 13 (.fork 15 7 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_400040000010480 : Winning 28 0x100201009 0x400040000010480 :=
  nodePacked 26 1 false
    [(0x4006, .force 4 8 (.force 38 55 (.force 25 51 (.force 24 27 (.force 36 48 (.force 40 44 (.fork 20 52 60))))))),
    (0x910, .force 1 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 33 48 (.force 17 49 (.fork 34 35 51))))))),
    (0x7100030011500060, .force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))),
    (0x8afff8feea8ea200, .force 8 4 (.force 1 2 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_400040080010400 : Winning 28 0x100201009 0x400040080010400 :=
  nodePacked 26 1 false
    [(0x6, .force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 48 37 (.force 24 36 (.fork 25 27 51))))))),
    (0x110, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x88ef88ee0a8e82a0, .force 8 4 (.force 1 2 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 60 20 22)))))),
    (0x7310731071502040, .force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))),
    (0x800, .force 9 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x4000, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_400040084010000 : Winning 28 0x100201009 0x400040084010000 :=
  nodePacked 10 1 false
    [(0x88ef88ee08ce89b0, .force 2 1 (.fork 6 9 14)),
    (0x7310731073106006, .force 8 4 (.fork 9 6 11)),
    (0x40, .force 8 4 (.force 11 9 (.fork 15 5 7))),
    (0x200, .force 2 1 (.force 14 6 (.fork 15 5 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_400048000010400 : Winning 28 0x100201009 0x400048000010400 :=
  nodePacked 26 1 false
    [(0x6, .force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 48 37 (.force 25 51 (.fork 24 27 36))))))),
    (0x800000002000b90, .force 1 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 33 48 (.force 17 49 (.fork 34 35 51))))))),
    (0xf373fb3af950a060, .force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))),
    (0x8c0044008e4000, .force 6 9 (.force 1 2 (.force 41 61 (.force 4 8 (.force 11 56 (.fork 7 5 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_400840004010000 : Winning 28 0x100201009 0x400840004010000 :=
  nodePacked 10 1 false
    [(0x88ef08ee88ce89b0, .force 2 1 (.fork 6 9 14)),
    (0x7310731073106006, .force 8 4 (.fork 9 6 11)),
    (0x40, .force 8 4 (.force 11 9 (.fork 15 5 7))),
    (0x200, .force 2 1 (.force 14 6 (.fork 15 5 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_401040000010400 : Winning 28 0x100201009 0x401040000010400 :=
  nodePacked 26 1 false
    [(0x6, .force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 11 7 (.force 41 56 (.force 35 44 (.fork 51 19 25)))))))),
    (0x110, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 14 13 (.force 38 50 (.force 44 35 (.fork 60 28 22)))))))),
    (0x8ce88ee8a8e82a0, .force 8 4 (.force 1 2 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 60 20 22)))))),
    (0x7310731071502040, .force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))),
    (0x800, .force 9 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x4000, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55))))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104201009_421040000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104201009_8401040000010400,
     True.intro⟩

public theorem win_100201009_8000004004010002 : Winning 28 0x100201009 0x8000004004010002 :=
  nodePacked 60 2 false
    [(0x6ffbeeaeeaceaff4, .force 44 28 (.fork 40 20 36)),
    (0x111011100000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 22 (.force 45 33 (.fork 15 10 30)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2006a00001_1208040000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2006a00001_1048040000100020,
     True.intro⟩

public theorem win_100201009_8000004004010040 : Winning 28 0x100201009 0x8000004004010040 :=
  nodePacked 22 1 false
    [(0x6ffbfcbefb0eafb6, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 1 2 (.fork 41 60 61)),
    (0x1000020000000000, .force 2 1 (.force 4 8 (.force 20 23 (.force 52 36 (.force 37 7 (.fork 42 47 62))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601009_8000004004014040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601009_8004004004010040,
     True.intro⟩

public theorem win_100201009_8000004004014000 : Winning 28 0x100201009 0x8000004004014000 :=
  nodePacked 50 1 false
    [(0x4, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 37 53 (.force 13 1 (.force 25 49 (.fork 42 47 59)))))))),
    (0x7ff1ffb0bb90aff0, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19)))),
    (0xa000e400e0000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x400000, .force 4 8 (.force 2 1 (.force 18 34 (.force 48 33 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2028600001_8048000128000,
     True.intro⟩

public theorem win_100201009_8000040080018000 : Winning 28 0x100201009 0x8000040080018000 :=
  nodePacked 47 1 false
    [(0x104000000110, .force 9 6 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.force 34 51 (.fork 33 35 49))))))),
    (0x20800000006, .force 6 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 40 60 (.fork 36 44 52))))))),
    (0x46708a61c860ce0, .force 1 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x310611061186200, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 28 22)))))),
    (0x7000000000400000, .force 4 8 (.force 38 55 (.force 6 9 (.force 5 7 (.force 37 53 (.force 39 36 (.force 35 43 (.fork 51 19 25)))))))),
    (0x888000002000000, .force 1 2 (.force 41 61 (.force 9 6 (.force 5 13 (.force 37 53 (.force 45 33 (.force 44 46 (.fork 60 28 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8001040800000040 : Winning 28 0x100201009 0x8001040800000040 :=
  nodePacked 38 1 false
    [(0x7b5efbb6ffdfeea6, .fork 4 8 55),
    (0x110, .force 25 51 (.force 17 29 (.force 1 2 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))),
    (0x80000000000000, .force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 41 61 (.force 37 45 (.force 36 39 (.force 44 40 (.fork 60 22 28)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a08001_8000040008402004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a08001_c000040008402000,
     True.intro⟩

public theorem win_100201009_8004004004010000 : Winning 28 0x100201009 0x8004004004010000 :=
  nodePacked 14 1 false
    [(0x46, .force 15 13 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x7ffbffbefbdea9b0, .force 2 1 (.fork 6 9 10)),
    (0x600, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 44 28 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_40022020100 : Winning 28 0x100208009 0x40022020100 :=
  nodePacked 59 1 false
    [(0xf3defbded9dc70d6, .force 5 10 (.force 37 53 (.fork 48 16 26))),
    (0x421002004010e20, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 51 55 (.force 27 39 (.fork 19 31 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_1007000000020 : Winning 28 0x100208009 0x1007000000020 :=
  nodePacked 39 1 false
    [(0xfff6ff00f6d56fd6, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0x8000e080a0000, .force 7 11 (.force 23 55 (.fork 63 42 43)))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800401009_800e000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800401009_800e008000040,
     True.intro⟩

public theorem win_100208009_100e000000020 : Winning 28 0x100208009 0x100e000000020 :=
  nodePacked 36 1 false
    [(0x2000000000000006, .force 42 63 (.force 40 44 (.force 60 20 (.fork 41 22 43)))),
    (0x5ffee00effdf7fd0, .force 1 2 (.force 40 44 (.force 41 61 (.fork 42 43 63)))),
    (0x110000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 40 44 60))))),
    (0x80000c0000000000, .force 1 2 (.force 40 44 (.force 41 61 (.fork 60 20 22))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_800040022020000 : Winning 28 0x100208009 0x800040022020000 :=
  nodePacked 8 1 false
    [(0xf3defbded9dc7ad6, .force 5 10 (.force 37 53 (.fork 48 16 26))),
    (0x421002004010420, .force 1 2 (.force 4 12 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000800001110000 : Winning 28 0x100208009 0x8000800001110000 :=
  nodePacked 28 1 false
    [(0x886, .force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.force 34 35 (.force 17 51 (.fork 25 19 29))))))))),
    (0x7fff7ffeeece0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x7760, .force 11 7 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 26 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000800010110000 : Winning 28 0x100208009 0x8000800010110000 :=
  nodePacked 24 1 false
    [(0x6, .force 5 10 (.force 37 53 (.force 7 11 (.force 48 26 (.force 12 36 (.fork 4 6 8)))))),
    (0x7fff7ffeeece0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x420, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7bc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000800011010000 : Winning 28 0x100208009 0x8000800011010000 :=
  nodePacked 20 1 false
    [(0x6fff7cfeee0e7ff6, .force 22 23 (.fork 60 40 41)),
    (0x1000030000c00000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000808800010000 : Winning 28 0x100208009 0x8000808800010000 :=
  nodePacked 43 1 false
    [(0x6, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff7076ff8e7ff0, .force 1 2 (.force 41 61 (.force 40 42 (.fork 60 20 22)))),
    (0x7000070000500000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000880800010000 : Winning 28 0x100208009 0x8000880800010000 :=
  nodePacked 39 1 false
    [(0x777f7736f75e7006, .force 7 11 (.force 5 10 (.force 55 23 (.fork 4 6 38)))),
    (0x4000000770, .force 1 2 (.force 41 61 (.force 7 11 (.force 23 55 (.fork 22 20 60))))),
    (0x880000008800880, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000888000010000 : Winning 28 0x100208009 0x8000888000010000 :=
  nodePacked 35 1 false
    [(0x7ff77770ffd47ff6, .force 34 33 (.fork 51 17 19)),
    (0x80006000a0000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000b00000010000 : Winning 28 0x100208009 0x8000b00000010000 :=
  nodePacked 46 1 false
    [(0x3056, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x420, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0xb80, .force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))),
    (0x7fff0ffeffde4000, .force 7 11 (.force 5 10 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8000d00000010000 : Winning 28 0x100208009 0x8000d00000010000 :=
  nodePacked 45 1 false
    [(0x2fff0cfe9f0e2ff6, .force 60 30 (.force 20 40 (.fork 22 23 41))),
    (0x5000030040d04000, .force 5 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [12, 29] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1800409008_1000110100080001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1800409008_1000110100180000,
     True.intro⟩

end TicTacToe.Qubic
