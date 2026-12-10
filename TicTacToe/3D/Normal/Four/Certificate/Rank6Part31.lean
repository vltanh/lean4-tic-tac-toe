module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20026000a0_30004020008001 : Winning 27 0x20026000a0 0x30004020008001 :=
  nodePacked 3 1 false
    [(0x2202000000002202, .force 19 28 (.force 23 20 (.force 35 51 (.force 43 63 (.fork 39 47 55))))),
    (0xcd0dfd9fdd9f5d54, .force 13 49 (.force 1 9 (.fork 41 60 61))),
    (0x1000020000000000, .force 13 49 (.force 9 1 (.fork 6 4 12)))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000a8_70004020008001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000a8_b0004020008001,
     True.intro⟩

public theorem win_20026000a0_70004000008001 : Winning 27 0x20026000a0 0x70004000008001 :=
  nodePacked 55 1 false
    [(0xff0fff1ffd0f7f5e, .fork 23 20 39),
    (0x8000900000, .force 29 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026000a0_b0004000008001 : Winning 27 0x20026000a0 0xb0004000008001 :=
  nodePacked 54 1 false
    [(0x2202320800002202, .force 28 19 (.force 20 23 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0xdd0dcd97dd9d5d5c, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20000, .force 13 49 (.force 28 19 (.force 20 23 (.force 1 9 (.force 61 41 (.force 29 45 (.force 16 24 (.fork 31 26 30)))))))),
    (0x20000000, .force 13 49 (.force 6 4 (.force 9 1 (.force 57 41 (.force 51 60 (.force 19 28 (.fork 3 12 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600402_2010000108021 : Winning 27 0x2002600402 0x2010000108021 :=
  nodePacked 60 2 false
    [(0xcffdfcdffd8f7bd4, .fork 41 3 61),
    (0x8, .force 28 19 (.force 12 44 (.force 51 38 (.force 57 54 (.fork 41 9 61))))),
    (0x20000000000, .force 28 19 (.force 12 44 (.force 52 7 (.force 48 56 (.force 38 51 (.fork 36 24 39)))))),
    (0x2000000000000000, .force 28 19 (.force 12 44 (.force 51 38 (.force 57 54 (.fork 41 3 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600402_2002000000104044 : Winning 27 0x2002600402 0x2002000000104044 :=
  nodePacked 41 0 false
    [(0x4021600240048021, .force 57 9 (.force 28 19 (.force 60 3 (.force 12 44 (.fork 51 38 54))))),
    (0x1000000000001008, .force 28 19 (.force 9 57 (.force 53 5 (.force 8 11 (.force 42 59 (.force 58 26 (.fork 63 0 48))))))),
    (0x8ddc9dddbd8b2990, .force 60 3 (.force 45 33 (.force 15 30 (.fork 5 0 53)))),
    (0x200000000000200, .force 53 5 (.force 28 19 (.force 29 17 (.force 33 45 (.force 30 31 (.force 18 26 (.fork 3 48 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600402_2022000000004044 : Winning 27 0x2002600402 0x2022000000004044 :=
  nodePacked 57 0 false
    [(0xddddffdf0004bbb9, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xfd9b0000, .force 9 41 (.force 7 52 (.force 11 8 (.force 15 3 (.fork 5 0 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_222020004000001 : Winning 27 0x2002600802 0x222020004000001 :=
  nodePacked 61 2 false
    [(0xcd05ddd309905774, .force 7 52 (.force 15 3 (.force 29 17 (.force 45 13 (.force 28 19 (.fork 30 31 60)))))),
    (0xd0000000000088, .force 29 17 (.force 45 13 (.force 28 19 (.force 30 31 (.force 60 15 (.force 63 62 (.fork 12 44 46))))))),
    (0x8200c60062000, .force 19 28 (.force 7 52 (.force 3 15 (.force 23 20 (.force 43 63 (.fork 27 31 59)))))),
    (0x1000000090098000, .force 7 52 (.force 29 17 (.force 13 45 (.force 5 9 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_1000020040008088 : Winning 27 0x2002600802 0x1000020040008088 :=
  nodePacked 45 0 false
    [(0xefdddddfbd9f5555, .force 13 49 (.fork 5 9 53)),
    (0x22000000002220, .force 23 20 (.force 19 28 (.force 31 27 (.force 17 29 (.fork 16 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_1000220000008088 : Winning 27 0x2002600802 0x1000220000008088 :=
  nodePacked 30 0 false
    [(0xefffdddf0d957775, .force 29 17 (.fork 28 19 31)),
    (0xb00a0000, .force 5 53 (.fork 13 9 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_1110020004000008 : Winning 27 0x2002600802 0x1110020004000008 :=
  nodePacked 48 0 false
    [(0xeeecfdddd99dd7f5, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 20 23 (.force 28 19 (.force 16 24 (.force 0 32 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_1110020004020000 : Winning 27 0x2002600802 0x1110020004020000 :=
  nodePacked 48 0 false
    [(0xeeccfddff99dd5dd, .force 13 49 (.fork 5 9 53)),
    (0x22000000002220, .force 20 23 (.force 28 19 (.force 16 24 (.force 0 32 (.force 42 63 (.fork 2 3 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_1110020204000000 : Winning 27 0x2002600802 0x1110020204000000 :=
  nodePacked 48 0 false
    [(0xeeccfdddf99fd5dd, .force 13 49 (.fork 5 9 53)),
    (0x22000000002220, .force 17 29 (.force 19 28 (.force 16 18 (.force 0 32 (.force 3 2 (.fork 51 34 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600802_2022020004000001 : Winning 27 0x2002600802 0x2022020004000001 :=
  nodePacked 57 2 false
    [(0x450df4cf00067764, .force 23 20 (.force 19 28 (.force 27 31 (.force 43 59 (.force 7 52 (.fork 3 15 63)))))),
    (0x8008, .force 23 20 (.force 19 28 (.force 27 31 (.force 59 43 (.force 7 52 (.force 55 39 (.force 63 51 (.force 4 38 (.force 5 6 (.force 9 13 (.fork 8 10 42))))))))))),
    (0x1000000000000010, .force 7 52 (.force 15 3 (.force 29 17 (.force 28 19 (.force 31 30 (.force 63 47 (.force 20 23 (.force 12 46 (.force 51 38 (.force 27 39 (.fork 59 43 55))))))))))),
    (0x90000000000080, .force 23 20 (.force 19 28 (.force 27 31 (.force 43 59 (.force 3 63 (.force 51 35 (.force 38 12 (.fork 39 15 36)))))))),
    (0x88000910c9910000, .force 19 28 (.force 7 52 (.force 3 15 (.force 51 35 (.force 29 17 (.force 38 12 (.fork 54 6 60))))))),
    (0x40000030080000, .force 23 20 (.force 7 52 (.force 55 39 (.force 3 15 (.force 63 43 (.force 51 59 (.fork 38 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_b0000000000700 : Winning 27 0x2002600810 0xb0000000000700 :=
  nodePacked 54 0 false
    [(0xff0fffdf0100f0ef, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xec970000, .force 19 28 (.force 38 6 (.force 51 12 (.force 3 35 (.fork 60 41 57))))),
    (0x10080000, .force 17 29 (.force 38 6 (.force 36 39 (.force 12 51 (.force 48 24 (.force 13 49 (.fork 15 14 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_44400008088 : Winning 27 0x2002600840 0x44400008088 :=
  nodePacked 46 0 false
    [(0xfff7bb1b40007737, .force 23 20 (.force 19 28 (.force 31 27 (.force 17 29 (.fork 16 18 26))))),
    (0x800809d9d0000, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41))))),
    (0x20000, .force 13 49 (.force 28 19 (.force 5 53 (.force 20 23 (.force 1 9 (.force 61 41 (.force 29 45 (.force 16 24 (.fork 31 26 30))))))))),
    (0x20000000, .force 13 49 (.force 28 19 (.force 5 53 (.force 20 23 (.force 9 1 (.force 24 16 (.force 8 10 (.force 56 40 (.fork 41 26 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_444000008088 : Winning 27 0x2002600840 0x444000008088 :=
  nodePacked 34 0 false
    [(0xdddd999bdd9d5515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000002222, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x20000, .force 5 53 (.force 13 49 (.force 1 9 (.force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.fork 61 41 45))))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 20 23 (.force 28 19 (.force 24 16 (.force 56 40 (.fork 26 27 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601080_1011004001020000 : Winning 27 0x2002601080 0x1011004001020000 :=
  nodePacked 56 0 false
    [(0x6a0cff8dfc89cd05, .force 5 53 (.force 6 4 (.force 9 3 (.fork 13 1 49)))),
    (0x2000200002002, .force 23 20 (.force 5 53 (.force 4 6 (.force 0 8 (.force 63 42 (.force 3 43 (.fork 15 10 11))))))),
    (0x208, .force 13 49 (.force 15 14 (.force 5 53 (.force 4 6 (.fork 0 8 10))))),
    (0x84c0001000140010, .force 13 49 (.force 15 14 (.force 3 11 (.force 9 6 (.fork 5 1 53))))),
    (0x20000000000060, .force 28 19 (.force 13 49 (.force 15 14 (.force 23 20 (.force 3 11 (.force 63 43 (.force 31 47 (.fork 29 30 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002602080_12004020009000 : Winning 27 0x2002602080 0x12004020009000 :=
  nodePacked 63 0 false
    [(0x77657707c5074767, .force 23 20 (.force 55 39 (.force 51 59 (.force 3 43 (.fork 19 28 35))))),
    (0x80000000000008, .force 28 19 (.force 53 5 (.force 48 58 (.force 0 42 (.force 16 32 (.force 24 20 (.fork 26 27 31))))))),
    (0x808889818980810, .force 0 42 (.force 5 53 (.force 1 9 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_20004002821 : Winning 27 0x2002608002 0x20004002821 :=
  nodePacked 56 2 false
    [(0xeeeeddde0994570c, .force 28 19 (.force 52 7 (.force 60 48 (.force 30 45 (.fork 29 17 31))))),
    (0x1010000000000090, .force 29 17 (.force 20 23 (.force 28 19 (.force 31 30 (.force 47 63 (.force 42 32 (.force 8 59 (.fork 24 16 40)))))))),
    (0x12001f00b0040, .force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_220020002021 : Winning 27 0x2002608002 0x220020002021 :=
  nodePacked 61 2 false
    [(0xdffedddf40065fdc, .force 28 19 (.force 26 48 (.force 16 31 (.fork 20 23 24)))),
    (0x1000095090000, .force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36))))),
    (0x8900000, .force 7 52 (.force 19 28 (.force 3 11 (.force 51 35 (.force 38 12 (.force 54 6 (.force 60 57 (.force 63 62 (.fork 55 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_1020000012021 : Winning 27 0x2002608002 0x1020000012021 :=
  nodePacked 32 2 false
    [(0x7bde70de64065fdc, .force 19 28 (.force 47 42 (.force 31 63 (.fork 23 20 27)))),
    (0x420000019080000, .force 7 52 (.force 3 11 (.force 47 42 (.force 63 31 (.fork 23 20 43))))),
    (0x80008d0080900000, .force 7 52 (.force 3 11 (.force 17 29 (.force 33 49 (.force 35 34 (.fork 19 28 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_1020020010021 : Winning 27 0x2002608002 0x1020020010021 :=
  nodePacked 32 2 false
    [(0x7bde30de44066fdc, .force 47 42 (.force 19 28 (.force 31 63 (.fork 23 20 27)))),
    (0x420400009081000, .force 7 52 (.force 3 11 (.force 47 42 (.force 63 31 (.fork 23 20 43))))),
    (0x80008d0090900000, .force 7 52 (.force 3 11 (.force 13 49 (.force 12 14 (.force 6 9 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_1020100002021 : Winning 27 0x2002608002 0x1020100002021 :=
  nodePacked 16 2 false
    [(0xfffefddecd905fdc, .force 19 28 (.fork 17 18 29)),
    (0x300e0000, .force 7 52 (.force 3 11 (.force 23 20 (.force 63 43 (.fork 31 26 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_1020120000021 : Winning 27 0x2002608002 0x1020120000021 :=
  nodePacked 16 2 false
    [(0xfffefddecc067fdc, .force 20 23 (.fork 28 19 24)),
    (0x11980000, .force 7 52 (.force 3 11 (.force 13 49 (.force 12 14 (.force 6 9 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2020004000821 : Winning 27 0x2002608002 0x2020004000821 :=
  nodePacked 56 2 false
    [(0xeee0ddde0994770c, .force 28 19 (.force 52 7 (.force 60 48 (.force 30 45 (.fork 29 17 31))))),
    (0x1010000000000090, .force 29 17 (.force 20 23 (.force 28 19 (.force 31 30 (.force 47 63 (.force 42 32 (.force 8 59 (.fork 24 16 40)))))))),
    (0x52001f00b0040, .force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36))))),
    (0x8000000000000, .force 17 29 (.force 20 23 (.force 28 19 (.force 24 16 (.force 52 7 (.force 48 60 (.fork 36 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2020004000881 : Winning 27 0x2002608002 0x2020004000881 :=
  nodePacked 56 2 false
    [(0x5cd53ddb0990005c, .force 28 19 (.force 29 17 (.force 31 30 (.force 63 47 (.force 5 53 (.force 13 9 (.fork 12 14 46))))))),
    (0x2220000000000720, .force 29 17 (.force 28 19 (.force 30 31 (.force 60 45 (.force 12 44 (.force 14 13 (.fork 46 62 63))))))),
    (0x400060027000, .force 23 20 (.force 19 28 (.force 31 27 (.force 53 5 (.force 63 47 (.force 58 48 (.force 59 57 (.force 51 55 (.fork 3 35 43))))))))),
    (0x8008800480050000, .force 28 19 (.force 5 53 (.force 13 9 (.force 12 14 (.force 60 44 (.force 45 30 (.fork 29 17 61))))))),
    (0x10080000, .force 17 29 (.force 5 53 (.force 13 9 (.force 12 14 (.force 38 51 (.force 36 39 (.force 48 24 (.force 52 60 (.fork 20 4 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_100020004002021 : Winning 27 0x2002608002 0x100020004002021 :=
  nodePacked 11 2 false
    [(0xfeeffddff99f5754, .fork 7 3 52),
    (0x10000000000088, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.force 38 12 (.force 59 43 (.fork 55 4 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_102020004000021 : Winning 27 0x2002608002 0x102020004000021 :=
  nodePacked 11 2 false
    [(0xfeedfddff99f7754, .fork 7 3 52),
    (0x10000000000088, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.force 38 12 (.force 59 43 (.fork 55 4 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_102020004000081 : Winning 27 0x2002608002 0x102020004000081 :=
  nodePacked 11 2 false
    [(0x66f5e41700067774, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.force 3 35 (.fork 43 59 63)))))),
    (0x1800098809910008, .force 5 53 (.force 13 9 (.force 12 14 (.force 29 17 (.force 63 46 (.force 31 47 (.fork 28 19 30))))))),
    (0x80000, .force 5 53 (.force 13 9 (.force 12 14 (.force 20 23 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))))),
    (0x10000000, .force 5 53 (.force 13 9 (.force 12 14 (.force 23 20 (.force 29 17 (.force 63 46 (.force 31 47 (.force 27 19 (.fork 43 3 59))))))))),
    (0x8104060000000, .force 5 53 (.force 9 13 (.force 8 10 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 59 (.fork 47 32 63)))))))),
    (0x8000000080000000, .force 5 53 (.force 13 9 (.force 12 14 (.force 28 19 (.force 29 17 (.force 60 44 (.fork 45 30 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_1000020000100029 : Winning 27 0x2002608002 0x1000020000100029 :=
  nodePacked 40 2 false
    [(0xeffdfcdddd8d5fd4, .force 17 29 (.fork 49 13 33)),
    (0x2000200002000, .force 28 19 (.force 29 17 (.force 31 30 (.fork 26 16 48)))),
    (0x20020000, .force 13 49 (.force 12 14 (.force 51 38 (.force 27 39 (.fork 26 24 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2000020020002021 : Winning 27 0x2002608002 0x2000020020002021 :=
  nodePacked 45 2 false
    [(0xcffeddde999a5fdc, .force 26 48 (.fork 30 18 60)),
    (0x1000004010000, .force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36))))),
    (0x1000000140040000, .force 28 19 (.force 20 23 (.force 26 48 (.fork 16 24 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2022000000000421 : Winning 27 0x2002608002 0x2022000000000421 :=
  nodePacked 57 2 false
    [(0xcdddddddbd9f70d4, .force 41 9 (.force 45 33 (.fork 60 3 30))),
    (0x1000220240000b08, .force 19 28 (.force 26 48 (.force 27 24 (.fork 31 16 23))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2022000004000021 : Winning 27 0x2002608002 0x2022000004000021 :=
  nodePacked 57 2 false
    [(0xcdddddddb99f7dd4, .force 41 9 (.force 45 33 (.fork 60 3 30))),
    (0x220200000208, .force 19 28 (.force 7 52 (.force 23 20 (.force 27 31 (.fork 39 51 55))))),
    (0x1000000040000000, .force 19 28 (.force 7 52 (.force 3 11 (.force 51 35 (.force 27 39 (.fork 23 20 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2202000000000421 : Winning 27 0x2002608002 0x2202000000000421 :=
  nodePacked 53 2 false
    [(0xdd0dff0ffd0f7b4c, .force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54)))),
    (0xd000d000900090, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608002_2202000004000021 : Winning 27 0x2002608002 0x2202000004000021 :=
  nodePacked 53 2 false
    [(0xdd0dff0ff90f7f4c, .force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54)))),
    (0xc0000000900010, .force 19 28 (.force 7 52 (.force 3 11 (.force 51 35 (.force 39 27 (.fork 38 12 36)))))),
    (0x1000d000000080, .force 29 17 (.force 28 19 (.force 30 31 (.force 60 45 (.force 12 44 (.force 46 63 (.fork 14 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_44400000888 : Winning 27 0x2002608040 0x44400000888 :=
  nodePacked 46 0 false
    [(0x800a000220027003, .force 23 20 (.force 19 28 (.force 31 27 (.fork 26 16 48)))),
    (0x7ff5bb99dd9d0734, .force 29 17 (.force 13 49 (.fork 12 14 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_444000000888 : Winning 27 0x2002608040 0x444000000888 :=
  nodePacked 34 0 false
    [(0x8028000020021421, .force 19 28 (.force 23 20 (.force 26 48 (.fork 27 24 31)))),
    (0x7fd7bb9bdd9d6316, .force 5 53 (.force 17 29 (.fork 0 10 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_8000044400010001 : Winning 27 0x2002608040 0x8000044400010001 :=
  nodePacked 46 1 false
    [(0x7fcebb9add9c7f0e, .force 17 29 (.force 7 52 (.fork 5 4 53))),
    (0x300000000000b0, .force 13 49 (.force 28 19 (.force 12 14 (.force 60 44 (.fork 3 9 41))))),
    (0x120000000, .force 48 26 (.force 7 52 (.fork 5 4 53)))]
    [17, 48] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600408_a420040004000001,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a600408_b400040004000001,
     True.intro⟩

public theorem win_2002608040_8000444000010001 : Winning 27 0x2002608040 0x8000444000010001 :=
  nodePacked 34 1 false
    [(0x7fcebb9add9e6f0e, .force 7 52 (.fork 5 4 53)),
    (0x100000000010b0, .force 29 17 (.force 13 49 (.force 45 61 (.force 60 30 (.fork 41 3 33))))),
    (0x20000100000000, .force 48 26 (.force 7 52 (.force 3 11 (.force 13 49 (.fork 12 9 14)))))]
    [29, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608040_8000444020010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608040_8001444000010001,
     True.intro⟩

public theorem win_2002608040_8001044000010001 : Winning 27 0x2002608040 0x8001044000010001 :=
  nodePacked 32 1 false
    [(0x6acebb9afd9e7f0e, .force 7 52 (.fork 5 4 53)),
    (0x1100000000000030, .force 13 49 (.force 12 14 (.force 3 9 (.fork 7 11 52)))),
    (0x410000000000080, .force 53 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))]
    [34, 46, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2102608040_8001044400010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2102608040_8001444000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2102608040_8021044000010001,
     True.intro⟩

public theorem win_2002610040_44400100028 : Winning 27 0x2002610040 0x44400100028 :=
  nodePacked 46 0 false
    [(0xffffbb9bcd80ff97, .force 17 29 (.fork 19 18 28)),
    (0x300a0000, .force 13 49 (.force 26 31 (.force 15 48 (.force 14 12 (.fork 30 18 62))))),
    (0x40000, .force 28 19 (.force 29 17 (.fork 31 26 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002610040_444000100028 : Winning 27 0x2002610040 0x444000100028 :=
  nodePacked 34 0 false
    [(0xffffbb9bcd80ff97, .force 19 28 (.fork 17 18 29)),
    (0x20020000, .force 49 13 (.force 26 31 (.force 48 15 (.force 50 51 (.fork 18 2 30))))),
    (0x100c0000, .force 26 31 (.force 48 15 (.force 0 32 (.fork 17 29 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002610800_20000004088088 : Winning 27 0x2002610800 0x20000004088088 :=
  nodePacked 51 0 false
    [(0x420020001, .force 49 13 (.force 48 50 (.force 20 23 (.force 24 28 (.fork 12 36 38))))),
    (0xffd0ffd0d9945776, .force 17 29 (.force 0 34 (.force 48 32 (.fork 49 13 50)))),
    (0x7000b00002000, .force 17 29 (.force 0 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002610800_20000014008088 : Winning 27 0x2002610800 0x20000014008088 :=
  nodePacked 42 0 false
    [(0x8001800180000001, .force 8 59 (.force 13 49 (.force 23 20 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 9 5 10))))))),
    (0x7fde7bde699e7776, .force 32 47 (.fork 0 48 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002610800_100020004080081 : Winning 27 0x2002610800 0x100020004080081 :=
  nodePacked 12 1 false
    [(0xee66fd0f6006e77e, .force 20 23 (.force 24 28 (.force 36 48 (.fork 38 39 51)))),
    (0x1090009099900000, .force 5 53 (.force 13 49 (.force 9 1 (.force 38 51 (.fork 6 3 54))))),
    (0x9004000000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 10 8 (.force 14 15 (.fork 6 2 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002610800_110020004080001 : Winning 27 0x2002610800 0x110020004080001 :=
  nodePacked 60 1 false
    [(0xe008000600000002, .force 13 49 (.force 20 23 (.force 28 24 (.force 12 44 (.force 15 14 (.force 30 45 (.fork 29 17 31))))))),
    (0xee58cd94004c6fc, .force 13 49 (.force 29 17 (.force 61 45 (.force 63 62 (.force 20 23 (.force 28 24 (.fork 12 44 46))))))),
    (0x10089900100, .force 29 17 (.force 13 49 (.force 45 61 (.force 15 30 (.force 12 14 (.force 44 28 (.fork 46 47 63))))))),
    (0x700030021000, .force 53 5 (.force 49 13 (.force 61 57 (.force 23 20 (.force 63 62 (.force 43 3 (.force 59 27 (.force 51 55 (.fork 48 50 58))))))))),
    (0x2000000002000, .force 17 29 (.force 20 23 (.force 28 24 (.force 12 44 (.force 38 51 (.force 6 54 (.force 3 9 (.force 7 15 (.fork 5 4 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_4081031 : Winning 27 0x2002618000 0x4081031 :=
  nodePacked 8 1 false
    [(0x322a200660022042, .force 7 52 (.force 3 11 (.force 42 59 (.force 47 32 (.force 63 31 (.fork 23 20 43)))))),
    (0xcdd5ddd999944e04, .force 13 49 (.force 29 17 (.force 45 61 (.force 60 30 (.fork 41 3 33))))),
    (0x20000000008, .force 7 52 (.force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 42 59 (.fork 47 32 63)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002618004_1400202b,
     True.intro⟩

public theorem win_2002618000_4081121 : Winning 27 0x2002618000 0x4081121 :=
  nodePacked 4 1 false
    [(0xffefffcff9066e4e, .force 52 7 (.fork 20 23 36)),
    (0x10001000900080, .force 13 49 (.force 29 17 (.force 45 61 (.force 60 30 (.fork 41 3 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_80880421 : Winning 27 0x2002618000 0x80880421 :=
  nodePacked 27 1 false
    [(0xfffeffdf70167bde, .fork 26 24 48),
    (0x1000005000000, .force 13 49 (.force 51 39 (.fork 12 14 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_4014004021 : Winning 27 0x2002618000 0x4014004021 :=
  nodePacked 50 1 false
    [(0xb000000002202, .force 23 20 (.force 17 29 (.force 19 18 (.force 31 27 (.force 63 47 (.force 7 52 (.fork 3 11 43))))))),
    (0xee60ff1fe10e1d5c, .force 49 13 (.force 51 48 (.force 39 27 (.force 7 52 (.fork 23 20 55))))),
    (0x1190008008900080, .force 17 29 (.force 18 19 (.force 49 13 (.force 48 51 (.fork 33 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_4014006001 : Winning 27 0x2002618000 0x4014006001 :=
  nodePacked 50 1 false
    [(0xceeadd9d09901776, .force 17 29 (.force 7 52 (.force 3 11 (.force 18 19 (.force 33 48 (.fork 41 45 60)))))),
    (0x1101020000000808, .force 17 29 (.force 18 19 (.force 2 34 (.force 52 7 (.force 53 5 (.force 54 55 (.fork 62 42 58))))))),
    (0x10000000000080, .force 23 20 (.force 17 29 (.force 19 18 (.force 31 27 (.force 53 5 (.force 63 47 (.force 48 58 (.force 51 49 (.fork 3 35 43))))))))),
    (0x20002002e00e0000, .force 5 53 (.force 7 52 (.force 3 11 (.force 6 4 (.force 41 60 (.fork 9 12 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_40004080421 : Winning 27 0x2002618000 0x40004080421 :=
  nodePacked 58 1 false
    [(0x220222066002200a, .force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36))))),
    (0xc9d5d9d999945bd4, .force 29 17 (.force 13 49 (.force 45 61 (.force 60 30 (.fork 41 3 33))))),
    (0x1028000000000000, .force 20 23 (.force 52 7 (.force 24 28 (.force 13 49 (.force 12 14 (.fork 36 4 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_2000004180021 : Winning 27 0x2002618000 0x2000004180021 :=
  nodePacked 60 1 false
    [(0xeeedfddff9867756, .force 3 41 (.fork 7 11 52)),
    (0x110020000000888, .force 45 30 (.force 29 17 (.force 61 13 (.force 63 62 (.force 47 31 (.fork 46 12 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_4004014000021 : Winning 27 0x2002618000 0x4004014000021 :=
  nodePacked 14 1 false
    [(0xfff9ff9fe99e0fde, .fork 13 12 49),
    (0x2000000003000, .force 23 20 (.force 7 52 (.force 17 29 (.force 19 18 (.force 39 55 (.fork 27 31 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_4004014002001 : Winning 27 0x2002618000 0x4004014002001 :=
  nodePacked 14 1 false
    [(0xcee0dd9d09901776, .force 17 29 (.force 7 52 (.force 3 11 (.force 18 19 (.force 33 48 (.fork 41 45 60)))))),
    (0x101020000000808, .force 17 29 (.force 19 18 (.force 23 20 (.force 7 52 (.force 39 55 (.fork 27 31 51)))))),
    (0x10000000000080, .force 17 29 (.force 19 18 (.force 23 20 (.force 31 27 (.force 53 5 (.force 63 47 (.force 3 43 (.force 60 41 (.force 61 62 (.force 57 49 (.fork 51 35 54))))))))))),
    (0x200a2002e00e0000, .force 5 53 (.force 7 52 (.force 6 4 (.force 3 11 (.force 41 60 (.fork 9 12 57)))))),
    (0x1000000000000000, .force 7 52 (.force 3 11 (.force 17 29 (.force 19 18 (.force 51 35 (.force 27 39 (.fork 23 20 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_40000080880021 : Winning 27 0x2002618000 0x40000080880021 :=
  nodePacked 27 1 false
    [(0xffbeffdf70167fde, .fork 26 24 48),
    (0x1000005000000, .force 13 49 (.force 12 14 (.fork 51 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_400000b0000021 : Winning 27 0x2002618000 0x400000b0000021 :=
  nodePacked 30 1 false
    [(0xffbeffdf099a7fde, .fork 26 18 48),
    (0x1000004040000, .force 7 52 (.force 3 11 (.fork 60 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_400000004080421 : Winning 27 0x2002618000 0x400000004080421 :=
  nodePacked 42 1 false
    [(0xeb07fa0ff1066b4e, .force 7 52 (.force 23 20 (.force 39 55 (.force 51 27 (.fork 38 12 36))))),
    (0x10f0019008900090, .force 13 49 (.force 12 14 (.force 29 17 (.force 47 32 (.fork 63 31 46))))),
    (0x8004000001000, .force 7 52 (.force 3 11 (.force 23 20 (.force 43 63 (.fork 41 40 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_8021000480002000 : Winning 27 0x2002618000 0x8021000480002000 :=
  nodePacked 58 0 false
    [(0x7bdeffdb64065fff, .force 28 19 (.fork 20 23 24)),
    (0x10080000, .force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 6 5 (.force 3 11 (.force 9 12 (.fork 41 57 60)))))))),
    (0x9900000, .force 19 28 (.fork 17 18 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_8021000880002000 : Winning 27 0x2002618000 0x8021000880002000 :=
  nodePacked 58 0 false
    [(0x7bdeffd70d905fff, .force 19 28 (.fork 17 18 29)),
    (0x60060000, .force 20 23 (.fork 28 19 24)),
    (0x10080000, .force 23 20 (.force 7 52 (.force 55 39 (.force 3 11 (.force 4 38 (.force 6 5 (.force 9 12 (.fork 41 57 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620400_40020108021 : Winning 27 0x2002620400 0x40020108021 :=
  nodePacked 60 1 false
    [(0x2002220200002002, .force 28 19 (.force 12 44 (.force 52 7 (.force 48 56 (.force 36 24 (.fork 38 39 51)))))),
    (0xcffdd9dddd8d5354, .force 41 3 (.force 1 61 (.fork 33 45 49))),
    (0x888, .force 28 19 (.force 12 44 (.force 49 13 (.force 1 33 (.force 61 41 (.force 57 53 (.fork 51 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620400_40020808021 : Winning 27 0x2002620400 0x40020808021 :=
  nodePacked 41 1 false
    [(0x2002200200002002, .force 52 7 (.force 9 57 (.force 11 8 (.force 56 26 (.fork 60 3 48))))),
    (0xdffdd9dddd1d5bdc, .force 1 61 (.fork 33 45 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620400_421040024000000 : Winning 27 0x2002620400 0x421040024000000 :=
  nodePacked 63 0 false
    [(0x4bdcd1ddd90ddbf5, .force 49 13 (.force 23 20 (.force 1 33 (.force 3 43 (.fork 41 60 61))))),
    (0x20022a020000200a, .force 23 20 (.force 7 52 (.force 55 39 (.force 51 59 (.fork 38 4 12))))),
    (0x900000, .force 49 13 (.force 1 33 (.force 61 41 (.force 28 19 (.force 60 62 (.force 12 44 (.force 38 51 (.force 4 55 (.force 0 8 (.force 3 2 (.fork 6 9 54))))))))))),
    (0x1000000000000000, .force 23 20 (.force 43 3 (.force 19 28 (.force 31 27 (.force 47 15 (.force 39 35 (.fork 7 52 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002622000_3000020000007 : Winning 27 0x2002622000 0x3000020000007 :=
  nodePacked 3 4 false
    [(0xfff0ffda0100dff0, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))),
    (0x4dc9c0000, .force 5 53 (.force 7 52 (.force 15 11 (.force 12 14 (.fork 6 4 9)))))]
    [16, 32, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622008_3000020010007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622008_3000120000007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622008_7000020000007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622008_b000020000007,
     True.intro⟩

end TicTacToe.Qubic
