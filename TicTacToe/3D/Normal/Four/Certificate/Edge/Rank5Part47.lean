module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600040_10124000000008 : Winning 28 0x2004600040 0x10124000000008 :=
  nodePacked 35 0 false
    [(0x8421040100008ca1, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x7bcee9967b9e7316, .force 48 15 (.force 53 5 (.force 63 58 (.force 16 31 (.fork 0 32 42))))),
    (0x80010000, .force 5 53 (.force 20 23 (.force 15 48 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10400000100018 : Winning 28 0x2004600040 0x10400000100018 :=
  nodePacked 36 0 false
    [(0xffafbf0ffb8fffa7, .fork 38 39 54),
    (0x4000c000000000, .force 30 18 (.force 31 16 (.force 28 29 (.force 53 5 (.force 48 15 (.force 63 58 (.force 24 12 (.fork 25 19 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10404400000008 : Winning 28 0x2004600040 0x10404400000008 :=
  nodePacked 42 0 false
    [(0xbbefbb9bfb9fbbb3, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 16 31 (.force 32 47 (.fork 0 48 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_18000000080028 : Winning 28 0x2004600040 0x18000000080028 :=
  nodePacked 35 0 false
    [(0x4406440040004405, .force 38 54 (.force 39 36 (.force 31 16 (.force 47 43 (.fork 15 48 63))))),
    (0xa900bb97bb933b92, .force 38 54 (.force 14 50 (.force 2 10 (.force 62 42 (.fork 30 18 46))))),
    (0x1000000008000, .force 18 30 (.force 16 31 (.force 38 54 (.force 50 14 (.force 34 2 (.force 33 32 (.fork 41 44 45))))))),
    (0x40000, .force 16 31 (.force 48 15 (.force 0 32 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 42 62 63))))))),
    (0x2e0004000000000, .force 20 23 (.force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45))))))),
    (0x1000000000000000, .force 48 15 (.force 16 31 (.force 0 32 (.force 54 38 (.force 30 18 (.force 63 42 (.force 58 53 (.force 62 50 (.force 46 14 (.force 12 29 (.force 24 36 (.fork 20 23 28))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_18000800000028 : Winning 28 0x2004600040 0x18000800000028 :=
  nodePacked 19 0 false
    [(0xffe7ffd77306ff97, .force 31 16 (.fork 23 20 27)),
    (0x88910000, .force 38 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20004000000700 : Winning 28 0x2004600040 0x20004000000700 :=
  nodePacked 11 0 false
    [(0x7bceff9ffb9f7037, .force 15 48 (.fork 7 3 52)),
    (0x8411000000008088, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20004000000b00 : Winning 28 0x2004600040 0x20004000000b00 :=
  nodePacked 10 0 false
    [(0xbbdffb9ffb9fb0bb, .force 2 14 (.fork 42 58 62)),
    (0x4400040000004004, .force 7 52 (.force 5 4 (.fork 15 0 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20004010008001 : Winning 28 0x2004600040 0x20004010008001 :=
  nodePacked 3 1 false
    [(0x6bdedd9c0b9a7b96, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x84002001a0010000, .force 60 41 (.force 52 7 (.force 48 56 (.fork 18 30 33)))),
    (0x1000200040000, .force 41 60 (.force 1 61 (.force 7 52 (.force 56 11 (.force 5 4 (.fork 9 12 13)))))),
    (0x40000000, .force 7 52 (.force 5 4 (.force 20 23 (.force 41 60 (.force 45 33 (.force 1 61 (.fork 9 12 13))))))),
    (0x1000020000000000, .force 12 9 (.force 16 31 (.force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 18 30 33)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600048_20004010008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600048_20004010008401,
     True.intro⟩

public theorem win_2004600040_20004080000408 : Winning 28 0x2004600040 0x20004080000408 :=
  nodePacked 60 0 false
    [(0xefdedf9d3b9b7bb7, .force 30 18 (.fork 15 45 48)),
    (0x1200240048000, .force 20 23 (.force 7 52 (.force 4 5 (.force 0 40 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 25 19 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20004080008001 : Winning 28 0x2004600040 0x20004080008001 :=
  nodePacked 3 1 false
    [(0x6bde5d9c0b9a7b96, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x1400220130010000, .force 12 9 (.force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 18 30 33)))))),
    (0x1000240040000, .force 60 41 (.force 12 9 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 28 19 44)))))))]
    [5, 10, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600048_20004080008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600048_20004080008401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600048_20804080008001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600048_8020004080008001,
     True.intro⟩

public theorem win_2004600040_20004200010008 : Winning 28 0x2004600040 0x20004200010008 :=
  nodePacked 42 0 false
    [(0xbbdfbb9dbb9abbb3, .force 18 30 (.force 2 62 (.fork 10 14 58))),
    (0x4400000000004404, .force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63)))))),
    (0x400040040000, .force 48 15 (.force 2 62 (.fork 10 14 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_20404400000008 : Winning 28 0x2004600040 0x20404400000008 :=
  nodePacked 42 0 false
    [(0xbbdfbb9bbb9fbbb3, .force 2 62 (.fork 10 14 58)),
    (0x4400000040004404, .force 16 31 (.force 32 47 (.fork 0 48 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000000014028 : Winning 28 0x2004600040 0x40000000014028 :=
  nodePacked 51 0 false
    [(0x3930c0001, .force 20 23 (.force 52 7 (.force 36 4 (.force 39 38 (.fork 15 27 48))))),
    (0xffb6ff5c60023f96, .force 23 20 (.force 15 48 (.force 27 39 (.force 19 31 (.fork 25 24 28))))),
    (0x1000008008000, .force 23 20 (.force 7 52 (.force 55 39 (.force 63 59 (.force 0 42 (.force 17 34 (.force 25 29 (.fork 38 4 12)))))))),
    (0x8000900000, .force 48 15 (.force 49 50 (.force 25 13 (.force 12 38 (.fork 24 27 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000040010028 : Winning 28 0x2004600040 0x40000040010028 :=
  nodePacked 38 0 false
    [(0xff2fff0fbb0eff07, .force 39 36 (.force 7 52 (.fork 55 4 23))),
    (0x90000000900090, .force 39 36 (.force 15 48 (.force 51 27 (.force 12 25 (.fork 14 13 50))))),
    (0x9000000000, .force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.force 58 53 (.fork 42 0 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000008000000d : Winning 28 0x2004600040 0x4000008000000d :=
  nodePacked 1 4 false
    [(0x900000000000b0, .force 18 30 (.force 41 61 (.force 11 56 (.force 33 45 (.force 17 49 (.force 19 16 (.fork 25 28 29))))))),
    (0xff0fffdf7b9fff00, .force 5 53 (.fork 7 4 52)),
    (0x20000000000000, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 5 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000008000000e : Winning 28 0x2004600040 0x4000008000000e :=
  nodePacked 0 4 false
    [(0xb00000000000b0, .force 15 48 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0xff0fffdf7b9fff00, .force 5 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000008000002c : Winning 28 0x2004600040 0x4000008000002c :=
  nodePacked 0 1 false
    [(0x7fbe7bde7b9e7712, .force 48 15 (.force 32 16 (.fork 42 47 63))),
    (0x840100010880, .force 15 48 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0x1000000008000, .force 7 52 (.force 18 30 (.force 23 20 (.force 55 39 (.force 63 42 (.force 51 59 (.force 17 34 (.force 19 16 (.fork 25 28 29))))))))),
    (0x8000000000000000, .force 7 52 (.force 15 48 (.force 23 20 (.force 55 39 (.force 4 38 (.force 12 8 (.force 13 14 (.force 25 49 (.force 28 19 (.force 60 44 (.fork 30 18 45)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000080004028 : Winning 28 0x2004600040 0x40000080004028 :=
  nodePacked 51 0 false
    [(0xff26ff5d730b3f17, .force 23 20 (.force 15 48 (.force 39 27 (.fork 7 52 55)))),
    (0x80, .force 15 48 (.force 27 39 (.force 25 24 (.force 13 49 (.force 29 17 (.force 45 61 (.fork 30 18 60))))))),
    (0x1000008008000, .force 23 20 (.force 7 52 (.force 55 39 (.force 63 59 (.force 0 42 (.force 17 34 (.force 25 29 (.fork 38 4 12)))))))),
    (0x90008200940000, .force 48 15 (.force 49 50 (.force 25 13 (.force 12 38 (.fork 24 27 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_400000c0000028 : Winning 28 0x2004600040 0x400000c0000028 :=
  nodePacked 38 0 false
    [(0xff2fff0f0b0fff07, .force 23 20 (.force 7 52 (.fork 55 4 39))),
    (0x90000000900090, .force 15 48 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))),
    (0x9000000000, .force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.force 58 53 (.fork 42 0 10)))))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_b0000020040001,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_70000020040001,
     True.intro⟩

public theorem win_2004600040_400000d0000008 : Winning 28 0x2004600040 0x400000d0000008 :=
  nodePacked 29 0 false
    [(0xff0fffdf0b9fff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 15 48 (.force 25 17 (.force 13 49 (.force 12 14 (.force 61 45 (.force 51 38 (.fork 27 24 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_400000e0000008 : Winning 28 0x2004600040 0x400000e0000008 :=
  nodePacked 28 0 false
    [(0xff0fffdf0b9fff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 20 23 (.force 24 16 (.fork 25 19 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000100080028 : Winning 28 0x2004600040 0x40000100080028 :=
  nodePacked 51 0 false
    [(0xffb6ff5c60027f97, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28))))),
    (0x1000000048000, .force 16 31 (.force 23 20 (.force 7 52 (.force 55 39 (.force 63 59 (.force 0 42 (.force 17 34 (.force 25 29 (.fork 38 4 12))))))))),
    (0x829b910000, .force 18 30 (.force 48 15 (.force 50 49 (.force 14 38 (.fork 2 10 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000200010028 : Winning 28 0x2004600040 0x40000200010028 :=
  nodePacked 42 0 false
    [(0xbbbafbddfb9abb93, .force 2 62 (.fork 10 14 58)),
    (0x4405000000004404, .force 18 30 (.force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63))))))),
    (0x40000, .force 48 15 (.force 10 58 (.fork 2 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000280000028 : Winning 28 0x2004600040 0x40000280000028 :=
  nodePacked 42 0 false
    [(0xbbbafbdd7b9bbb93, .force 2 62 (.fork 10 14 58)),
    (0x4405000000004404, .force 18 30 (.force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63))))))),
    (0x40000, .force 48 15 (.force 10 58 (.fork 2 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000800080408 : Winning 28 0x2004600040 0x40000800080408 :=
  nodePacked 51 0 false
    [(0xff07ffd7fb97fb07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000800084008 : Winning 28 0x2004600040 0x40000800084008 :=
  nodePacked 51 0 false
    [(0xff07ffd7fb97bf07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40000900080008 : Winning 28 0x2004600040 0x40000900080008 :=
  nodePacked 51 0 false
    [(0xff07ffd0fb97ff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_20000d11,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_20000b11,
     True.intro⟩

public theorem win_2004600040_40000a00080008 : Winning 28 0x2004600040 0x40000a00080008 :=
  nodePacked 51 0 false
    [(0xff07ffd0bb93ff07, .force 18 30 (.force 7 52 (.fork 5 4 53))),
    (0xb00000000000b0, .force 18 30 (.force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))),
    (0x40040000, .force 48 15 (.force 7 52 (.fork 5 4 53)))]
    [32, 34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_20000d11,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_20000711,
     True.intro⟩

public theorem win_2004600040_40001800080008 : Winning 28 0x2004600040 0x40001800080008 :=
  nodePacked 51 0 false
    [(0xff07ffc7fb97ff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40004080000028 : Winning 28 0x2004600040 0x40004080000028 :=
  nodePacked 60 0 false
    [(0xeeaeff9f7b9f7717, .force 52 7 (.fork 48 15 56)),
    (0x10000000008880, .force 30 18 (.force 20 23 (.force 0 40 (.force 63 42 (.force 62 61 (.force 46 14 (.force 12 29 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 25 19 27))))))))))),
    (0x101000000000000, .force 52 7 (.force 20 23 (.force 36 4 (.force 40 0 (.force 32 44 (.force 42 47 (.force 10 58 (.fork 2 14 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40008800080008 : Winning 28 0x2004600040 0x40008800080008 :=
  nodePacked 51 0 false
    [(0xff077757fb97ff07, .force 7 52 (.fork 5 4 53)),
    (0xb0000000000030, .force 18 30 (.force 48 15 (.force 50 49 (.force 2 34 (.fork 14 10 38))))),
    (0x80, .force 15 48 (.force 5 53 (.force 0 10 (.force 63 42 (.fork 31 16 47)))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_10021000111,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_100000021000111,
     True.intro⟩

public theorem win_2004600040_40044400000008 : Winning 28 0x2004600040 0x40044400000008 :=
  nodePacked 46 0 false
    [(0xff0fbb9bfb9fff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 30 18 (.force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40200800080008 : Winning 28 0x2004600040 0x40200800080008 :=
  nodePacked 51 0 false
    [(0xff07dfd7fb97ff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40400040004008 : Winning 28 0x2004600040 0x40400040004008 :=
  nodePacked 62 0 false
    [(0xbf0fbfdfbb9fbf07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 42 2 (.force 31 16 (.force 47 32 (.fork 63 0 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40400080000028 : Winning 28 0x2004600040 0x40400080000028 :=
  nodePacked 0 1 false
    [(0x7fbe3bde7b9e7716, .force 48 15 (.force 32 16 (.fork 42 47 63))),
    (0x840100010880, .force 15 48 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0x1000000008000, .force 42 63 (.force 47 32 (.force 2 62 (.fork 10 14 58)))),
    (0x8000000000000000, .force 7 52 (.force 15 48 (.force 23 20 (.force 55 39 (.force 4 38 (.force 12 8 (.force 13 14 (.force 25 49 (.force 28 19 (.force 60 44 (.fork 30 18 45)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40444000000008 : Winning 28 0x2004600040 0x40444000000008 :=
  nodePacked 34 0 false
    [(0xff0fbb9bfb9fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40800000040088 : Winning 28 0x2004600040 0x40800000040088 :=
  nodePacked 41 0 false
    [(0xdf9d0dddd9905515, .force 33 45 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x2000000000000002, .force 5 53 (.force 11 56 (.force 15 48 (.force 33 45 (.force 10 0 (.force 2 14 (.fork 42 58 62))))))),
    (0x20000000000020, .force 1 61 (.force 16 31 (.force 20 23 (.force 24 28 (.force 33 45 (.force 49 17 (.fork 25 13 27))))))),
    (0x2700222022200, .force 48 15 (.force 11 56 (.force 1 61 (.force 53 5 (.force 16 31 (.force 63 58 (.fork 0 32 42))))))),
    (0x800, .force 15 48 (.force 33 45 (.force 16 31 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53))))))),
    (0x98000, .force 11 56 (.force 33 45 (.force 1 61 (.force 5 53 (.force 13 9 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_41800000040008 : Winning 28 0x2004600040 0x41800000040008 :=
  nodePacked 33 0 false
    [(0x7b0e7fddfb9bff07, .force 5 53 (.fork 7 4 52)),
    (0x84b00000000000b0, .force 23 20 (.force 41 45 (.force 1 61 (.force 49 17 (.force 31 16 (.force 19 27 (.fork 25 13 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_48000000080028 : Winning 28 0x2004600040 0x48000000080028 :=
  nodePacked 35 0 false
    [(0x600077446a007f06, .force 7 52 (.force 23 20 (.force 15 48 (.force 31 16 (.force 47 63 (.fork 39 43 55)))))),
    (0xdb0009011000090, .force 20 23 (.force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45))))))),
    (0x80000020000, .force 18 30 (.force 7 52 (.force 23 20 (.force 55 39 (.force 15 48 (.force 31 16 (.force 47 63 (.force 32 42 (.force 34 33 (.force 50 2 (.fork 38 4 14))))))))))),
    (0x40000, .force 16 31 (.force 48 15 (.force 0 32 (.force 7 52 (.force 23 20 (.force 63 42 (.force 39 55 (.force 53 58 (.force 36 38 (.force 12 24 (.force 8 4 (.force 47 43 (.force 46 29 (.force 45 44 (.force 41 33 (.force 11 56 (.force 9 10 (.force 57 25 (.fork 61 1 49))))))))))))))))))),
    (0x900000, .force 7 52 (.force 15 48 (.force 31 16 (.force 47 63 (.force 43 39 (.force 32 42 (.force 33 34 (.force 45 41 (.fork 30 18 60))))))))),
    (0x2000200000000, .force 16 31 (.force 48 15 (.force 0 32 (.force 7 52 (.force 23 20 (.force 30 18 (.force 63 42 (.force 39 55 (.force 53 58 (.force 36 38 (.force 12 24 (.force 4 8 (.force 47 43 (.force 46 29 (.force 44 45 (.force 62 14 (.fork 60 28 61)))))))))))))))))]
    [0, 15, 16, 31, 32, 47, 48, 50, 57, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_20041019,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_1000020041011,
     moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620120_20000020041091),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_10000020041011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_20041811,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_100000020041011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_20049011,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_1004006c4d002_c00204810201d))))),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400020041011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000000020041011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_1000000020041011,
     True.intro⟩

public theorem win_2004600040_48000000080408 : Winning 28 0x2004600040 0x48000000080408 :=
  nodePacked 35 0 false
    [(0xed07ffd7fb97fb07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 20 23 (.force 60 40 (.fork 30 18 45)))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400220001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000000220001011,
     True.intro⟩

public theorem win_2004600040_48000000084008 : Winning 28 0x2004600040 0x48000000084008 :=
  nodePacked 35 0 false
    [(0xed07ffd7fb97bf07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 20 23 (.force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45)))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_2400020001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8002000020001011,
     True.intro⟩

public theorem win_2004600040_48000000100028 : Winning 28 0x2004600040 0x48000000100028 :=
  nodePacked 0 1 false
    [(0xedb6ffd67b867f96, .force 16 31 (.fork 48 15 32)),
    (0x1000180018000, .force 42 63 (.force 2 62 (.fork 10 14 58)))]
    [19, 35, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600041_48000000180028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600041_48000800100028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600041_248000000100028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600041_1048000000100028,
     True.intro⟩

public theorem win_2004600040_48000080000028 : Winning 28 0x2004600040 0x48000080000028 :=
  nodePacked 38 0 false
    [(0xed27ff077b07ff07, .force 23 20 (.force 7 52 (.fork 55 4 39))),
    (0x90009000900090, .force 30 18 (.force 14 50 (.force 62 46 (.fork 2 10 42))))]
    [19, 35, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_10000020041011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_10000020041101,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_10400020041001,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_8010000020041001,
     True.intro⟩

public theorem win_2004600040_48000100080008 : Winning 28 0x2004600040 0x48000100080008 :=
  nodePacked 35 0 false
    [(0xed07ffd6fb97ff07, .force 7 52 (.fork 5 4 53)),
    (0x90, .force 15 48 (.force 5 53 (.force 0 10 (.force 63 42 (.fork 31 16 47))))),
    (0x10000000000000, .force 48 15 (.force 20 23 (.force 53 5 (.force 30 18 (.force 63 58 (.force 0 42 (.force 60 40 (.force 62 61 (.force 14 46 (.force 38 50 (.force 4 55 (.force 12 8 (.fork 36 24 39))))))))))))),
    (0x20000000000000, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 5 38)))),
    (0x80000000000000, .force 18 30 (.force 5 53 (.force 52 7 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47)))))))]
    [5, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_20041811,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400020001811,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000000020001811,
     True.intro⟩

public theorem win_2004600040_48000200080008 : Winning 28 0x2004600040 0x48000200080008 :=
  nodePacked 35 0 false
    [(0xed07ffd5bb93ff07, .force 18 30 (.force 7 52 (.fork 5 4 53))),
    (0x90000000040010, .force 48 15 (.force 16 31 (.force 0 32 (.force 63 42 (.fork 53 5 58))))),
    (0xa0, .force 18 30 (.force 23 20 (.force 15 48 (.force 31 16 (.force 47 63 (.force 39 43 (.force 38 36 (.force 50 14 (.force 2 34 (.fork 42 32 62)))))))))),
    (0x20000040000000, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 5 38))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400020001411,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000000020001411,
     True.intro⟩

public theorem win_2004600040_48000800000028 : Winning 28 0x2004600040 0x48000800000028 :=
  nodePacked 19 0 false
    [(0xedb7ffd77306ff97, .force 23 20 (.fork 31 16 27)),
    (0x10000, .force 23 20 (.force 27 31 (.fork 25 24 28))),
    (0x88900000, .force 18 30 (.force 17 16 (.fork 25 28 29)))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620010_400020041101,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620010_8000000020041101,
     True.intro⟩

public theorem win_2004600040_48001000080008 : Winning 28 0x2004600040 0x48001000080008 :=
  nodePacked 35 0 false
    [(0xed07ffc7fb97ff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 20 23 (.force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45)))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400028001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000000028001011,
     True.intro⟩

public theorem win_2004600040_48008000080008 : Winning 28 0x2004600040 0x48008000080008 :=
  nodePacked 35 0 false
    [(0xed07ff57f3977f07, .force 7 52 (.fork 5 4 53)),
    (0x90000008000090, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.fork 5 10 53))))),
    (0x20000000000020, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 20 23 (.force 60 40 (.fork 30 18 45)))))))]
    [15, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_1000021001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400021001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000000021001011,
     True.intro⟩

public theorem win_2004600040_48200000080008 : Winning 28 0x2004600040 0x48200000080008 :=
  nodePacked 35 0 false
    [(0xed07dfd7fb97ff07, .force 7 52 (.fork 5 4 53)),
    (0x100000000000b0, .force 18 30 (.force 15 48 (.force 31 16 (.force 47 63 (.force 32 42 (.force 34 33 (.force 50 2 (.force 38 14 (.fork 39 36 43))))))))),
    (0xa0000000000000, .force 16 31 (.force 48 15 (.force 32 0 (.force 34 33 (.force 47 42 (.force 39 43 (.force 38 36 (.force 50 14 (.fork 18 2 30)))))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_400400020001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8400000020001011,
     True.intro⟩

public theorem win_2004600040_50000000014008 : Winning 28 0x2004600040 0x50000000014008 :=
  nodePacked 55 0 false
    [(0xff0fff9ffb9ebf07, .force 5 53 (.fork 4 7 38)),
    (0x4000000090, .force 5 53 (.force 20 23 (.force 15 48 (.force 0 10 (.force 63 42 (.force 60 40 (.fork 30 18 45))))))),
    (0x20000000000020, .force 23 20 (.force 39 7 (.fork 38 4 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_60004080000008 : Winning 28 0x2004600040 0x60004080000008 :=
  nodePacked 63 0 false
    [(0x40000000401, .force 30 18 (.force 23 20 (.force 7 52 (.force 55 39 (.force 48 15 (.force 51 59 (.force 49 50 (.force 25 13 (.force 29 17 (.force 24 27 (.fork 12 36 46))))))))))),
    (0x3b0bfb9f7b9fbbb2, .force 42 0 (.force 2 62 (.fork 10 14 58))),
    (0x4404000000004004, .force 15 48 (.force 0 42 (.force 5 10 (.fork 7 4 52)))),
    (0x80000000000000, .force 52 7 (.force 42 0 (.force 2 62 (.fork 10 14 58))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a01000_8000000001512000,
     True.intro⟩

public theorem win_2004600040_80044400000008 : Winning 28 0x2004600040 0x80044400000008 :=
  nodePacked 46 0 false
    [(0xff0fbb9bfb9fff07, .force 5 53 (.fork 7 4 52)),
    (0x700000000000b0, .force 30 18 (.force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_80400040004008 : Winning 28 0x2004600040 0x80400040004008 :=
  nodePacked 62 0 false
    [(0xbf0fbfdfbb9fbf07, .force 5 53 (.fork 7 4 52)),
    (0x700000000000b0, .force 31 16 (.force 15 48 (.force 42 2 (.fork 63 0 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_80444000000008 : Winning 28 0x2004600040 0x80444000000008 :=
  nodePacked 34 0 false
    [(0xff0fbb9bfb9fff07, .force 7 52 (.fork 5 4 53)),
    (0x700000000000b0, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_100004800080008 : Winning 28 0x2004600040 0x100004800080008 :=
  nodePacked 51 0 false
    [(0xfec7ed97fb97ff07, .force 5 53 (.fork 7 4 52)),
    (0x200000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28))))),
    (0x10000000000000, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58)))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_840002000111,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_800800002000111,
     True.intro⟩

public theorem win_2004600040_108004000080008 : Winning 28 0x2004600040 0x108004000080008 :=
  nodePacked 35 0 false
    [(0xfec7ff97f997ef07, .force 5 53 (.fork 7 4 52)),
    (0x10000000000010, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58))))),
    (0x200000000000a0, .force 20 23 (.force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45)))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8800002001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_804002001011,
     True.intro⟩

public theorem win_2004600040_222004000000008 : Winning 28 0x2004600040 0x222004000000008 :=
  nodePacked 61 0 false
    [(0x5dddf79f2000ffb7, .force 20 23 (.force 18 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x80010000, .force 15 48 (.force 20 23 (.force 7 52 (.force 5 4 (.force 0 10 (.force 60 40 (.fork 63 42 62))))))),
    (0x8005b9a0000, .force 31 16 (.force 15 48 (.force 63 47 (.force 62 60 (.fork 42 0 2))))),
    (0x8000000000040000, .force 31 16 (.force 52 7 (.force 23 20 (.force 41 1 (.force 19 27 (.force 28 25 (.force 29 30 (.fork 45 13 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_248000000000028 : Winning 28 0x2004600040 0x248000000000028 :=
  nodePacked 60 0 false
    [(0xeca6ffd7fb977717, .force 52 7 (.fork 48 15 56)),
    (0x111000000008880, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00001_b000010008100000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00001_d000010008100000,
     True.intro⟩

public theorem win_2004600040_400004000010018 : Winning 28 0x2004600040 0x400004000010018 :=
  nodePacked 25 0 false
    [(0xdbddcd95d990dd85, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x2000320020022222, .force 7 52 (.force 15 48 (.force 27 24 (.force 39 51 (.fork 23 20 55))))),
    (0x800040000, .force 5 53 (.force 7 52 (.force 13 49 (.force 1 9 (.force 19 28 (.force 20 23 (.force 29 17 (.fork 61 41 45)))))))),
    (0x20000000080000, .force 7 52 (.force 17 29 (.force 30 18 (.force 49 13 (.force 33 1 (.force 45 41 (.fork 15 48 60))))))),
    (0x2000200000000, .force 5 53 (.force 24 27 (.force 28 19 (.force 48 15 (.force 12 36 (.force 60 44 (.fork 52 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_400004000010088 : Winning 28 0x2004600040 0x400004000010088 :=
  nodePacked 25 0 false
    [(0xdbddcd95d9905515, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x2000000002002, .force 15 48 (.force 17 29 (.force 18 30 (.force 27 24 (.force 51 39 (.force 0 34 (.fork 5 10 53))))))),
    (0x20, .force 13 49 (.force 15 48 (.force 29 17 (.force 45 61 (.fork 30 18 60))))),
    (0x20003208200a0a00, .force 15 48 (.force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))),
    (0x200040000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20000000000000, .force 17 29 (.force 19 28 (.force 30 18 (.force 49 13 (.force 33 1 (.force 45 41 (.fork 15 48 60)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006600040_400004000018088,
     True.intro⟩

public theorem win_2004600040_400004080000018 : Winning 28 0x2004600040 0x400004080000018 :=
  nodePacked 25 0 false
    [(0xdbddcd95599ddd85, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x2000320020022222, .force 7 52 (.force 15 48 (.force 27 24 (.force 39 51 (.fork 23 20 55))))),
    (0xa00000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2000000000000, .force 7 52 (.force 15 48 (.force 17 29 (.force 27 24 (.force 51 39 (.force 0 34 (.fork 5 10 53))))))),
    (0x20000000000000, .force 7 52 (.force 17 29 (.force 30 18 (.force 49 13 (.force 33 1 (.force 45 41 (.fork 15 48 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_400004080000028 : Winning 28 0x2004600040 0x400004080000028 :=
  nodePacked 60 0 false
    [(0xeaeeff9f7b9f7717, .force 52 7 (.fork 48 15 56)),
    (0x110000000008880, .force 30 18 (.force 20 23 (.force 0 40 (.force 63 42 (.force 62 61 (.force 46 14 (.force 12 29 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 25 19 27))))))))))),
    (0x1000000000000, .force 52 7 (.force 20 23 (.force 4 36 (.force 0 40 (.force 12 8 (.force 63 42 (.force 62 61 (.force 46 29 (.fork 30 14 18)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_400004080000088 : Winning 28 0x2004600040 0x400004080000088 :=
  nodePacked 63 0 false
    [(0x7bdefb9d7b9b7b16, .force 15 48 (.force 5 53 (.fork 0 10 42))),
    (0x20000000000420, .force 15 48 (.force 20 23 (.force 0 42 (.force 60 40 (.fork 30 18 45))))),
    (0x200040000, .force 5 53 (.force 0 42 (.fork 15 10 48))),
    (0x40000000000, .force 15 48 (.force 20 23 (.force 5 53 (.force 0 10 (.force 60 40 (.fork 30 18 45)))))),
    (0x1000000000000, .force 20 23 (.force 5 53 (.force 0 42 (.force 60 40 (.force 62 61 (.force 15 10 (.fork 30 18 45)))))))]
    [0, 15] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a01000_8008001080402000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a01000_800000108040a000,
     True.intro⟩

public theorem win_2004600040_400004800080008 : Winning 28 0x2004600040 0x400004800080008 :=
  nodePacked 51 0 false
    [(0xfbc7ed97fb97ff07, .force 7 52 (.fork 5 4 53)),
    (0x100000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28))))),
    (0x20000000000000, .force 16 31 (.force 48 15 (.force 0 32 (.force 34 17 (.force 50 49 (.fork 18 2 30))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_240002000111,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_800200002000111,
     True.intro⟩

end TicTacToe.Qubic
