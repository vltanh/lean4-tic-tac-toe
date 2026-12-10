module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1b_1000000000208004 : Winning 29 0x1b 0x1000000000208004 :=
  nodePacked 51 5 false
    [(0xeff0dff1bfd07fe0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x1000800090000, .force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.force 17 34 (.fork 49 33 37)))))),
    (0x20000, .force 19 35 (.force 12 8 (.force 6 9 (.force 7 5 (.force 25 38 (.force 22 28 (.force 37 52 (.force 49 13 (.force 48 50 (.force 16 32 (.force 24 36 (.force 26 27 (.fork 18 30 33))))))))))))),
    (0x4000000040000, .force 19 35 (.force 12 8 (.force 6 9 (.force 7 5 (.force 25 38 (.force 22 28 (.force 37 52 (.force 49 13 (.fork 17 33 34))))))))),
    (0x2000600000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 25 (.force 22 54 (.force 37 52 (.force 36 39 (.force 48 24 (.force 35 19 (.force 32 16 (.fork 44 40 41)))))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1048000000200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1208000000200004,
     True.intro⟩

public theorem win_2b_200904 : Winning 29 0x2b 0x200904 :=
  nodePacked 51 4 false
    [(0xfff0fff1ffd072d0, .force 10 15 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000008400, .force 9 13 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000600070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 17 34 (.force 33 49 (.force 18 48 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 27 24 (.fork 15 10 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_280044 : Winning 29 0x2b 0x280044 :=
  nodePacked 48 4 false
    [(0xfff0fff0ffd0bb90, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x4000, .force 10 15 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0xe000d00030000, .force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 41 56 (.force 18 33 (.fork 22 30 60)))))))),
    (0x200040000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_400240084,
     True.intro⟩

public theorem win_2b_280404 : Winning 29 0x2b 0x280404 :=
  nodePacked 48 4 false
    [(0xfff0fff0ffd0bb90, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 38 54 (.force 50 14 (.force 41 60 (.force 51 49 (.force 25 57 (.fork 27 24 39))))))))))))),
    (0x4000600060000, .force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 38 54 (.force 36 39 (.force 41 60 (.force 44 35 (.fork 32 16 40))))))))))),
    (0xa000900000000, .force 33 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_400240084,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_4000400200084,
     True.intro⟩

public theorem win_2b_4000904 : Winning 29 0x2b 0x4000904 :=
  nodePacked 41 4 false
    [(0xfffd1ffdb0fd4d0, .force 9 13 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x20002200, .force 10 15 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2000200000200000, .force 60 22 (.force 9 13 (.force 25 57 (.force 12 6 (.force 38 51 (.fork 44 28 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_4108004 : Winning 29 0x2b 0x4108004 :=
  nodePacked 21 4 false
    [(0xdddddddfd9cd5dd0, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x22022200, .force 42 63 (.force 41 61 (.force 37 53 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0x2222220000000000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_2004108004,
     True.intro⟩

public theorem win_2b_4808004 : Winning 29 0x2b 0x4808004 :=
  nodePacked 48 4 false
    [(0xfff4fff03b107fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0x20006406e0000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x8000980000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_10200404 : Winning 29 0x2b 0x10200404 :=
  nodePacked 48 4 false
    [(0xfff0fff0efd8bb90, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 38 54 (.force 50 14 (.force 41 60 (.force 44 35 (.force 51 49 (.force 25 57 (.fork 27 24 39)))))))))))))),
    (0xa000900020000, .force 33 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))),
    (0x4000600040000, .force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 38 54 (.force 36 39 (.force 41 60 (.force 44 35 (.fork 32 16 40)))))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_10000400240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_14000400200004,
     True.intro⟩

public theorem win_2b_14008004 : Winning 29 0x2b 0x14008004 :=
  nodePacked 48 4 false
    [(0xfff0ff70a3b87fd0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0x2000640460000, .force 32 16 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0x4008008000000, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x8000900000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_24008004 : Winning 29 0x2b 0x24008004 :=
  nodePacked 48 4 false
    [(0xfff4fff01b907fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0x20006406e0000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))),
    (0x8000980000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_84008004 : Winning 29 0x2b 0x84008004 :=
  nodePacked 48 4 false
    [(0x7ff07f7033987fd0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x6000648660000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))),
    (0x8008900000000, .force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [16, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_88004000000014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_888004000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8088004000000004,
     True.intro⟩

public theorem win_2b_100208004 : Winning 29 0x2b 0x100208004 :=
  nodePacked 51 4 false
    [(0xfff0fff0ffd07fd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0x800080000, .force 17 34 (.force 33 49 (.force 18 48 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 45 37 (.force 24 27 (.force 56 11 (.fork 8 4 40)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_8004008004 : Winning 29 0x2b 0x8004008004 :=
  nodePacked 48 4 false
    [(0xfff0ff7033987fd0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51)))))))))),
    (0x6000640660000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x980000000, .force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_800c008000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8004008008004,
     True.intro⟩

public theorem win_2b_10004008004 : Winning 29 0x2b 0x10004008004 :=
  nodePacked 21 4 false
    [(0xffed0dfbb0f7fd0, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0xd0010c0040d00000, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000220000000000, .force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_12004008004,
     True.intro⟩

public theorem win_2b_20000200014 : Winning 29 0x2b 0x20000200014 :=
  nodePacked 51 6 false
    [(0xff70fdb1ffd0ffc0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x10000, .force 17 34 (.force 33 49 (.force 18 48 (.force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))),
    (0x7000600060000, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0x80000, .force 17 34 (.force 49 33 (.force 50 48 (.force 13 9 (.force 15 10 (.force 39 27 (.force 14 12 (.force 38 26 (.fork 37 25 36))))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_20004210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_20080210004,
     True.intro⟩

public theorem win_2b_20000200404 : Winning 29 0x2b 0x20000200404 :=
  nodePacked 51 4 false
    [(0xfff0fdf1ffd0bb90, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7000600070000, .force 35 19 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))))]
    [6, 14, 19, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_20400240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_4020400200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_20400200084,
     moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20006800b_3020400200804)),
     True.intro⟩

public theorem win_2b_20000202004 : Winning 29 0x2b 0x20000202004 :=
  nodePacked 51 4 false
    [(0xfff0fdd1fdd0dfd0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7002602070000, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 16 31)))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_2020000200084,
     True.intro⟩

public theorem win_2b_20000208004 : Winning 29 0x2b 0x20000208004 :=
  nodePacked 48 4 false
    [(0xfff0fd70f7d87fd0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))),
    (0xe008e08060000, .force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8020000200104,
     True.intro⟩

public theorem win_2b_80004008004 : Winning 29 0x2b 0x80004008004 :=
  nodePacked 48 4 false
    [(0xfff0f770b3b87fd0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0x6000648460000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x8008900000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 41 45 (.fork 21 53 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_800004008004 : Winning 29 0x2b 0x800004008004 :=
  nodePacked 48 4 false
    [(0x7ff07ff03b987fd0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x10000, .force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))),
    (0x6000640660000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x8000900000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 41 45 (.fork 21 53 61))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_888004000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8808004000000004,
     True.intro⟩

public theorem win_2b_8000000000884 : Winning 29 0x2b 0x8000000000884 :=
  nodePacked 21 4 false
    [(0x4db7f1ffff0ff750, .force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))),
    (0x32400a0000d00000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8000040000000000, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_8000000408004 : Winning 29 0x2b 0x8000000408004 :=
  nodePacked 21 4 false
    [(0x9fd0d95fd59d5dd0, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22002200, .force 61 41 (.force 63 42 (.force 62 60 (.force 53 37 (.force 48 58 (.force 33 18 (.fork 49 17 57))))))),
    (0x27002000020000, .force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59)))))),
    (0x20000000000, .force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 37 53 (.force 59 25 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.fork 32 16 47)))))))))))),
    (0x6000200000000000, .force 42 63 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 32 16 47)))))))]
    [27, 39, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000008408004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8008000408004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8040000408004,
     True.intro⟩

public theorem win_2b_20000000028004 : Winning 29 0x2b 0x20000000028004 :=
  nodePacked 60 4 false
    [(0x4fdff0ffff0d7fd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0xa000090000b00000, .force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57)))))),
    (0x60000400000, .force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000000088004 : Winning 29 0x2b 0x20000000088004 :=
  nodePacked 21 4 false
    [(0xfdff0ffff077fd0, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0xd0000d0000d00000, .force 41 61 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))),
    (0x2000020000000000, .force 63 42 (.force 9 13 (.force 12 6 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000000108004 : Winning 29 0x2b 0x20000000108004 :=
  nodePacked 51 4 false
    [(0xffd4fff0eee07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b11090000, .force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))),
    (0x400060000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000000808004 : Winning 29 0x2b 0x20000000808004 :=
  nodePacked 51 4 false
    [(0xffd4fff0ff707fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 17 34 (.fork 21 29 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000001008004 : Winning 29 0x2b 0x20000001008004 :=
  nodePacked 51 4 false
    [(0xffd4fff0eee07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x1000b10190000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 17 34 (.fork 21 29 61)))))),
    (0x2000400060000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000004008004 : Winning 29 0x2b 0x20000004008004 :=
  nodePacked 48 4 false
    [(0xffd4fff03b907fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0xa000ec06e0000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x100000000, .force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 41 45 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000008008004 : Winning 29 0x2b 0x20000008008004 :=
  nodePacked 51 4 false
    [(0xffd4fff0f7f07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000010008004 : Winning 29 0x2b 0x20000010008004 :=
  nodePacked 51 4 false
    [(0xffd4fff0eee07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b01190000, .force 9 13 (.force 12 6 (.force 25 38 (.force 17 34 (.force 21 29 (.fork 41 57 61)))))),
    (0x400060000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 41 57 (.force 42 59 (.fork 21 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000020008004 : Winning 29 0x2b 0x20000020008004 :=
  nodePacked 51 4 false
    [(0xffd4fff0dff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 41 57 (.force 42 59 (.fork 21 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000040008004 : Winning 29 0x2b 0x20000040008004 :=
  nodePacked 60 4 false
    [(0x4fdff0ffbb0b7fd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0x60004440000, .force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))),
    (0xa000090000b00000, .force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000100008004 : Winning 29 0x2b 0x20000100008004 :=
  nodePacked 60 4 false
    [(0x4fdff0feff0f7fd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0xa000090000b00000, .force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57)))))),
    (0x60000400000, .force 9 13 (.force 20 40 (.force 12 6 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20000800008004 : Winning 29 0x2b 0x20000800008004 :=
  nodePacked 21 4 false
    [(0xdddf0f7ff8f7fd0, .force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))),
    (0xd0000d0000500000, .force 41 61 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))),
    (0x2202020000000000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20008000008004 : Winning 29 0x2b 0x20008000008004 :=
  nodePacked 51 4 false
    [(0xffd47770fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3880b00090000, .force 9 13 (.force 12 6 (.force 25 38 (.force 17 34 (.force 21 29 (.fork 41 57 61)))))),
    (0x400060000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20010000008004 : Winning 29 0x2b 0x20010000008004 :=
  nodePacked 51 4 false
    [(0xffd4fef0fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 17 34 (.fork 21 29 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20080000008004 : Winning 29 0x2b 0x20080000008004 :=
  nodePacked 51 4 false
    [(0xffd47770fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x808800080000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 17 34 (.fork 21 29 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20100000008004 : Winning 29 0x2b 0x20100000008004 :=
  nodePacked 21 4 false
    [(0xfdfe0ffff0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0xd0000d0000d00000, .force 41 61 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))),
    (0x2000020000000000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_20400000008004 : Winning 29 0x2b 0x20400000008004 :=
  nodePacked 60 4 false
    [(0x4fdfb0ffff0f7fd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0xa000090000b00000, .force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57)))))),
    (0x60000400000, .force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_22000000008004 : Winning 29 0x2b 0x22000000008004 :=
  nodePacked 41 4 false
    [(0xdddf0ffff0f7fd0, .force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))),
    (0x8000090000b00000, .force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))),
    (0x1000000000400000, .force 61 21 (.force 9 13 (.force 25 57 (.force 12 6 (.force 8 4 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))))),
    (0x4000040000000000, .force 9 13 (.force 12 6 (.force 25 57 (.force 61 21 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x200000000000000, .force 61 21 (.force 9 13 (.force 12 6 (.force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020b_2202000000001004,
     True.intro⟩

public theorem win_2b_28000000008004 : Winning 29 0x2b 0x28000000008004 :=
  nodePacked 60 4 false
    [(0x4fd7f07ff70f7fd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0x10000100000, .force 9 13 (.force 12 6 (.force 4 8 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 21 55 61))))))),
    (0xa0000e0000e00000, .force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200022_20124000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200022_20024800000004,
     True.intro⟩

public theorem win_2b_60000000008004 : Winning 29 0x2b 0x60000000008004 :=
  nodePacked 51 4 false
    [(0xff04fff0fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 13 (.force 12 6 (.force 19 35 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 34 17 (.force 9 13 (.force 12 6 (.force 38 25 (.force 4 8 (.force 42 46 (.fork 21 55 63)))))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8000070000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_80000e0000004,
     True.intro⟩

public theorem win_2b_80000004008004 : Winning 29 0x2b 0x80000004008004 :=
  nodePacked 48 4 false
    [(0xff70fff03b987fd0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0x6000640460000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x200000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 35)))))))))),
    (0x8000980000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_80200000008004 : Winning 29 0x2b 0x80200000008004 :=
  nodePacked 60 4 false
    [(0x4f7fd0ffff0f7fd0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0x8000090000b00000, .force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51)))))),
    (0x60000400000, .force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))),
    (0x2000000000000000, .force 13 9 (.force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 32 16 47))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_100000004008004 : Winning 29 0x2b 0x100000004008004 :=
  nodePacked 48 4 false
    [(0xfef4fdf03b9077d0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 36 24 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))))))),
    (0x2000640460000, .force 32 16 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))),
    (0x80280000, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x8000900000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [11, 41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8104800000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8124000000004,
     True.intro⟩

public theorem win_2b_100008000008004 : Winning 29 0x2b 0x100008000008004 :=
  nodePacked 51 4 false
    [(0xfef47770fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000e000f0000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 41 57 61))))))),
    (0x880100000000, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_120000000008004 : Winning 29 0x2b 0x120000000008004 :=
  nodePacked 51 4 false
    [(0xfed4fff0fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_200000002008004 : Winning 29 0x2b 0x200000002008004 :=
  nodePacked 41 4 false
    [(0xdfff0ffed077fd0, .force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))),
    (0x10d80000, .force 9 13 (.force 12 6 (.force 8 4 (.force 21 61 (.force 42 63 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))),
    (0xa000080000200000, .force 9 13 (.force 12 6 (.force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))),
    (0x5000010000000000, .force 9 13 (.force 12 6 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))),
    (0x40000000000, .force 21 61 (.force 22 60 (.force 23 20 (.force 53 37 (.force 63 43 (.force 48 58 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_200800000008004 : Winning 29 0x2b 0x200800000008004 :=
  nodePacked 21 4 false
    [(0xdff7056ff0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x50000d8900d00000, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2000022000000000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8200800000008004,
     True.intro⟩

public theorem win_2b_400000000208004 : Winning 29 0x2b 0x400000000208004 :=
  nodePacked 51 4 false
    [(0xfbf0fff1ffd07fd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x80000, .force 17 34 (.force 49 33 (.force 9 13 (.force 12 6 (.force 25 38 (.force 57 41 (.force 53 61 (.force 54 60 (.force 55 52 (.force 8 4 (.fork 59 42 63))))))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 16 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_401000000000014 : Winning 29 0x2b 0x401000000000014 :=
  nodePacked 21 6 false
    [(0xbfef1fffb0ffbc0, .force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))),
    (0x50000c0004d00400, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 63 42 (.force 25 49 (.force 29 17 (.force 12 46 (.fork 15 10 14))))))),
    (0x2000000000000000, .force 9 13 (.force 10 15 (.force 12 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.fork 41 57 60))))))))),
    (0x8000000000000000, .force 53 37 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_480000000008004 : Winning 29 0x2b 0x480000000008004 :=
  nodePacked 21 4 false
    [(0xb7ff0ffff8f7fd0, .force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))),
    (0xc0000d0000500000, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x3000020000000000, .force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_800000000200404 : Winning 29 0x2b 0x800000000200404 :=
  nodePacked 48 4 false
    [(0x7770fff0ffd8bb90, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 38 54 (.force 50 14 (.force 41 60 (.force 51 49 (.force 25 57 (.fork 19 28 35))))))))))))),
    (0xa000900020000, .force 33 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))),
    (0x600040000, .force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 38 54 (.force 36 39 (.force 41 60 (.force 44 35 (.fork 32 16 40))))))))))),
    (0x8084000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_800400240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_4800400200004,
     True.intro⟩

public theorem win_2b_800000000208004 : Winning 29 0x2b 0x800000000208004 :=
  nodePacked 51 4 false
    [(0xf7f0fff1ffd07fd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x80000, .force 17 34 (.force 49 33 (.force 9 13 (.force 12 6 (.force 4 8 (.force 25 38 (.force 57 41 (.force 53 61 (.force 54 60 (.force 52 55 (.force 36 20 (.fork 48 24 50)))))))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 16 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_800000004008004 : Winning 29 0x2b 0x800000004008004 :=
  nodePacked 48 4 false
    [(0xf7f4fff03b907fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0x20006406e0000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x8000980000000, .force 13 9 (.force 33 18 (.force 49 17 (.force 37 25 (.force 41 45 (.fork 21 53 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_820000000008004 : Winning 29 0x2b 0x820000000008004 :=
  nodePacked 51 4 false
    [(0xf7d4fff0fff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_1008000000000204 : Winning 29 0x2b 0x1008000000000204 :=
  nodePacked 21 4 false
    [(0x1167bde7bde79d0, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x40000000400, .force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000000004008000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xc880800180010000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61))))),
    (0x420002000000000, .force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x1000000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 63 42 (.force 31 47 (.fork 26 16 56)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_1048000000000204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_1208000000000204,
     True.intro⟩

public theorem win_2b_1020000000008004 : Winning 29 0x2b 0x1020000000008004 :=
  nodePacked 51 4 false
    [(0xefd4dff0bff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b00090000, .force 9 13 (.force 12 6 (.force 25 38 (.force 17 34 (.force 21 29 (.fork 41 57 61)))))),
    (0x400060000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 41 57 (.force 42 59 (.fork 21 61 63)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_1048000020000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_1208000020000004,
     True.intro⟩

public theorem win_2b_2000000000208004 : Winning 29 0x2b 0x2000000000208004 :=
  nodePacked 17 4 false
    [(0xddd4ff70f7d87fd0, .force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x3000000010000, .force 9 13 (.force 12 6 (.force 51 34 (.force 19 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0x40000, .force 9 13 (.force 12 6 (.force 49 33 (.force 51 34 (.force 50 48 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))))),
    (0x220008008000000, .force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))),
    (0x300000000, .force 9 13 (.force 12 6 (.force 51 34 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))),
    (0x400000000, .force 9 13 (.force 12 6 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))))),
    (0x8000800000000, .force 9 13 (.force 12 6 (.force 4 8 (.force 33 49 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_2000000004008004 : Winning 29 0x2b 0x2000000004008004 :=
  nodePacked 48 4 false
    [(0xdff4fff03b907fd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 13 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))),
    (0xa000ec06e0000, .force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x100000000, .force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.force 41 45 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_2020000000008004 : Winning 29 0x2b 0x2020000000008004 :=
  nodePacked 17 4 false
    [(0xddd0fff0fff07fd0, .force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))),
    (0x1000b00090000, .force 51 34 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 42 59 (.fork 21 29 63))))))),
    (0x204000000040000, .force 49 33 (.force 13 9 (.force 25 37 (.force 21 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x400000000, .force 49 33 (.force 13 9 (.force 25 37 (.force 21 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))))),
    (0x8000000000000, .force 49 33 (.force 13 9 (.force 25 37 (.force 21 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002b_2008000020002004,
     True.intro⟩

public theorem win_2b_4020000000008004 : Winning 29 0x2b 0x4020000000008004 :=
  nodePacked 42 4 false
    [(0x9dc70ff7f8f7fd0, .force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))),
    (0x36038b0080500000, .force 63 21 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 38 51 (.fork 46 29 34))))))),
    (0x8000000000200000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_8000000000108004 : Winning 29 0x2b 0x8000000000108004 :=
  nodePacked 51 4 false
    [(0x7ff07ff17fe07fd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60)))))),
    (0x800080000, .force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 17 34 (.fork 21 29 61))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8088000000100004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8808000000100004,
     True.intro⟩

public theorem win_2b_8040000000008004 : Winning 29 0x2b 0x8040000000008004 :=
  nodePacked 51 4 false
    [(0x7fb47ff07ff07fd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 13 (.force 12 6 (.force 19 35 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0x800080000, .force 17 34 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 25 (.force 21 55 (.force 61 41 (.force 53 37 (.fork 49 33 57)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8088000040000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8808000040000004,
     True.intro⟩

end TicTacToe.Qubic
