module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600040_408004000080008 : Winning 28 0x2004600040 0x408004000080008 :=
  nodePacked 35 0 false
    [(0xfbc7ff97f997ef07, .force 7 52 (.fork 5 4 53)),
    (0x100000000000b0, .force 20 23 (.force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45))))))),
    (0x20000000000000, .force 7 52 (.force 23 20 (.force 48 15 (.force 16 31 (.force 32 0 (.force 47 42 (.fork 39 43 55)))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8200002001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_204002001011,
     True.intro⟩

public theorem win_2004600040_410004000010008 : Winning 28 0x2004600040 0x410004000010008 :=
  nodePacked 25 0 false
    [(0xdbcdcd95d990dd95, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x2000000002002, .force 15 48 (.force 17 29 (.force 18 30 (.force 27 24 (.force 51 39 (.force 0 34 (.fork 5 10 53))))))),
    (0x20, .force 13 49 (.force 15 48 (.force 29 17 (.force 45 61 (.fork 30 18 60))))),
    (0x20003208200a0200, .force 13 49 (.force 15 48 (.force 14 12 (.force 10 2 (.fork 5 0 53))))),
    (0x200040000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20000000000000, .force 17 29 (.force 19 28 (.force 30 18 (.force 49 13 (.force 33 1 (.force 45 41 (.fork 15 48 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_410004080000008 : Winning 28 0x2004600040 0x410004080000008 :=
  nodePacked 60 0 false
    [(0xebeedf9d3b9b7fb7, .force 30 18 (.fork 15 45 48)),
    (0x1200240048000, .force 20 23 (.force 53 5 (.force 0 40 (.force 63 42 (.force 61 62 (.force 49 57 (.force 25 13 (.force 28 19 (.force 27 24 (.force 12 44 (.fork 29 17 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_420004000010008 : Winning 28 0x2004600040 0x420004000010008 :=
  nodePacked 63 0 false
    [(0x1, .force 23 20 (.force 7 52 (.force 55 39 (.force 48 15 (.force 18 30 (.force 51 59 (.force 49 50 (.force 25 13 (.force 29 17 (.force 12 46 (.fork 24 27 36))))))))))),
    (0x7bde7b9c7b9a7fb6, .force 15 48 (.force 47 31 (.fork 42 0 32))),
    (0x8000, .force 30 18 (.force 20 23 (.force 7 52 (.force 4 5 (.force 0 42 (.force 60 40 (.force 12 8 (.force 28 44 (.fork 29 31 46))))))))),
    (0x800380040000, .force 7 52 (.force 5 4 (.force 0 42 (.fork 15 10 48)))),
    (0x40000000000, .force 15 48 (.force 31 47 (.force 52 7 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))),
    (0x1000000000000, .force 20 23 (.force 7 52 (.force 5 4 (.force 0 42 (.force 60 40 (.force 15 10 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_420004080000008 : Winning 28 0x2004600040 0x420004080000008 :=
  nodePacked 63 0 false
    [(0x1, .force 30 18 (.force 23 20 (.force 7 52 (.force 55 39 (.force 48 15 (.force 51 59 (.force 49 50 (.force 25 13 (.force 29 17 (.force 12 46 (.fork 24 27 36))))))))))),
    (0x7bcebb997b9b7b06, .force 15 48 (.force 0 42 (.force 5 10 (.fork 7 4 52)))),
    (0x100000000004b0, .force 30 18 (.force 20 23 (.force 0 42 (.force 60 40 (.fork 15 45 48))))),
    (0x8000, .force 30 18 (.force 20 23 (.force 7 52 (.force 4 5 (.force 0 42 (.force 60 40 (.force 12 8 (.force 62 61 (.fork 46 14 29))))))))),
    (0x200040000, .force 7 52 (.force 5 4 (.force 0 42 (.fork 15 10 48)))),
    (0x400400000000, .force 15 48 (.force 7 52 (.force 5 4 (.fork 0 10 42)))),
    (0x40000000000, .force 15 48 (.force 20 23 (.force 7 52 (.force 5 4 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))),
    (0x1000000000000, .force 20 23 (.force 7 52 (.force 5 4 (.force 0 42 (.force 60 40 (.force 15 10 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_421004000000200 : Winning 28 0x2004600040 0x421004000000200 :=
  nodePacked 63 0 false
    [(0x840180010001, .force 23 20 (.force 7 52 (.force 3 43 (.force 11 15 (.fork 41 56 60))))),
    (0x7bde7b9e7b9e7dbe, .force 31 16 (.force 47 15 (.fork 42 0 32))),
    (0x8000, .force 23 20 (.force 0 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000000000018 : Winning 28 0x2004600040 0x444000000000018 :=
  nodePacked 62 0 false
    [(0xbbbbbbdfbb9bbba3, .force 2 42 (.force 14 10 (.fork 30 18 46))),
    (0x40000000004, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x400040044400, .force 48 15 (.force 16 31 (.force 0 32 (.fork 42 2 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000000100008 : Winning 28 0x2004600040 0x444000000100008 :=
  nodePacked 62 0 false
    [(0xbb0bffcffb8fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00010000000b0, .force 2 42 (.force 14 10 (.fork 30 18 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000010000008 : Winning 28 0x2004600040 0x444000010000008 :=
  nodePacked 62 0 false
    [(0xbb0bffdfeb9fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 2 42 (.force 14 10 (.fork 30 18 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000040000008 : Winning 28 0x2004600040 0x444000040000008 :=
  nodePacked 62 0 false
    [(0xbb0bffdfbb9fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 31 16 (.force 42 2 (.force 47 32 (.fork 63 0 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4c4000000000008 : Winning 28 0x2004600040 0x4c4000000000008 :=
  nodePacked 62 0 false
    [(0xbb1abbddbb9bbb93, .force 53 5 (.force 2 42 (.force 30 18 (.fork 14 10 46)))),
    (0x40000000004, .force 31 16 (.force 15 48 (.force 63 47 (.force 60 61 (.fork 30 18 45))))),
    (0x400240044420, .force 48 15 (.force 16 31 (.force 0 32 (.fork 42 2 63)))),
    (0x21000000000000, .force 52 7 (.force 2 42 (.force 14 10 (.fork 30 18 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_1040000000010028 : Winning 28 0x2004600040 0x1040000000010028 :=
  nodePacked 51 0 false
    [(0x6f26f70ff30e7707, .force 20 23 (.force 52 7 (.force 36 4 (.force 39 38 (.fork 15 27 48))))),
    (0x8080085000000890, .force 23 20 (.force 15 48 (.force 27 39 (.force 19 31 (.fork 25 24 28))))),
    (0x8008000, .force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 0 42 (.force 17 34 (.force 25 29 (.fork 38 4 12)))))))),
    (0x10008000900000, .force 48 15 (.force 49 50 (.force 25 13 (.force 12 38 (.fork 24 27 36))))),
    (0x1000000000000, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.force 63 59 (.force 42 0 (.force 32 47 (.force 2 62 (.fork 10 14 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_1040000000100028 : Winning 28 0x2004600040 0x1040000000100028 :=
  nodePacked 0 1 false
    [(0xedb6ffde7b8e7f96, .force 16 31 (.fork 48 15 32)),
    (0x180018000, .force 42 63 (.force 10 58 (.fork 2 14 62))),
    (0x1000000000000, .force 63 42 (.force 18 30 (.force 16 31 (.force 17 19 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))))))]
    [51, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600041_1048000000100028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600041_1240000000100028,
     True.intro⟩

public theorem win_2004600040_1040000080000028 : Winning 28 0x2004600040 0x1040000080000028 :=
  nodePacked 38 0 false
    [(0xed27ff0f7b0fff07, .force 36 39 (.force 4 55 (.fork 52 7 20))),
    (0x90009000900090, .force 30 18 (.force 14 50 (.force 62 46 (.fork 2 10 42))))]
    [51, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_8010000020041001,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006620000_8010400020040001,
     True.intro⟩

public theorem win_2004600040_1048000000000028 : Winning 28 0x2004600040 0x1048000000000028 :=
  nodePacked 57 0 false
    [(0xedb6ff950100ef97, .force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.fork 23 20 27))))),
    (0x1004220001000, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x2060000, .force 52 7 (.force 20 23 (.force 36 4 (.force 16 31 (.force 24 28 (.fork 48 12 15)))))),
    (0x900000, .force 48 15 (.force 16 31 (.force 0 32 (.force 63 42 (.force 53 58 (.force 49 61 (.force 25 13 (.force 19 28 (.fork 18 17 30))))))))),
    (0x58000000, .force 31 16 (.force 15 48 (.force 63 47 (.force 52 7 (.force 20 23 (.force 4 36 (.force 0 42 (.force 12 8 (.force 29 46 (.force 14 13 (.fork 38 50 55)))))))))))]
    [16, 19, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2424600000_8018000040020001,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2424600000_8088000040020001,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2424600000_8008000040020081,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2424600000_8808000040020001,
     True.intro⟩

public theorem win_2004600040_1240000000000028 : Winning 28 0x2004600040 0x1240000000000028 :=
  nodePacked 51 0 false
    [(0x1008000008081, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0xec26fe5df30b7f16, .force 23 20 (.force 15 48 (.force 39 27 (.fork 7 52 55)))),
    (0x190010208940000, .force 48 15 (.force 50 49 (.force 38 14 (.force 36 39 (.fork 12 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_2000004080000028 : Winning 28 0x2004600040 0x2000004080000028 :=
  nodePacked 42 0 false
    [(0x9bfffb9f7b9fbb93, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 15 48 (.force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_2022004000000008 : Winning 28 0x2004600040 0x2022004000000008 :=
  nodePacked 57 0 false
    [(0xddd5ff9f0002efb7, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x7b981000, .force 7 52 (.force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.fork 5 4 10)))))),
    (0x80010000, .force 15 48 (.force 20 23 (.force 7 52 (.force 5 4 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))),
    (0x8000000040000, .force 52 7 (.force 20 23 (.force 36 4 (.force 16 31 (.force 24 28 (.fork 48 12 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000004040004008 : Winning 28 0x2004600040 0x4000004040004008 :=
  nodePacked 46 0 false
    [(0xbfcfbf9fbb9fbf07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 31 16 (.force 15 48 (.force 63 47 (.force 29 12 (.force 23 20 (.force 25 17 (.fork 27 19 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4040000040004008 : Winning 28 0x2004600040 0x4040000040004008 :=
  nodePacked 46 0 false
    [(0xbb0bbfdfbb9fbf07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 31 16 (.force 15 48 (.force 63 47 (.force 29 12 (.force 23 20 (.force 25 17 (.fork 27 19 24)))))))]
    [50, 58] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_80100000001000b0,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_80000010001000b0,
     True.intro⟩

public theorem win_2004600040_4040400040000008 : Winning 28 0x2004600040 0x4040400040000008 :=
  nodePacked 14 0 false
    [(0xbf0bbb9bbb9fbf07, .force 50 38 (.force 5 53 (.fork 7 4 52))),
    (0xb00444000000b0, .force 2 10 (.force 15 48 (.force 13 12 (.force 16 31 (.force 20 23 (.force 25 49 (.fork 24 27 28)))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604040_4044400040000008,
     True.intro⟩

public theorem win_2004600040_4044000000000018 : Winning 28 0x2004600040 0x4044000000000018 :=
  nodePacked 58 0 false
    [(0x3b9affdffb9f7f87, .force 53 5 (.fork 48 15 63)),
    (0x8021000000008020, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4044000000100008 : Winning 28 0x2004600040 0x4044000000100008 :=
  nodePacked 58 0 false
    [(0xbb0bffdffb8fff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 31 16 (.force 42 10 (.force 47 32 (.fork 63 0 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4044000040000008 : Winning 28 0x2004600040 0x4044000040000008 :=
  nodePacked 58 0 false
    [(0xbb0bbfdfbb9fbf07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 31 16 (.force 42 10 (.force 47 32 (.fork 63 0 15))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2224600000_8002000000022022,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2224600000_8002000000020222,
     True.intro⟩

public theorem win_2004600040_4044004000000008 : Winning 28 0x2004600040 0x4044004000000008 :=
  nodePacked 58 0 false
    [(0xbb0bff9ffb9fff07, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 31 16 (.force 42 10 (.force 47 32 (.fork 63 0 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080400040000008 : Winning 28 0x2004600040 0x4080400040000008 :=
  nodePacked 14 0 false
    [(0xbf3bbf9fbb9fbfb7, .fork 38 50 54),
    (0x44004000000000, .force 10 2 (.force 15 48 (.fork 5 0 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40c0000080000008 : Winning 28 0x2004600040 0x40c0000080000008 :=
  nodePacked 50 0 false
    [(0xbf0bff9b3b9bbbb3, .force 14 38 (.force 2 10 (.fork 18 30 34))),
    (0x400040404, .force 48 15 (.force 51 49 (.force 38 14 (.force 12 25 (.fork 36 24 39))))),
    (0x10004000004000, .force 53 5 (.force 48 15 (.force 51 49 (.force 63 58 (.force 0 42 (.force 34 17 (.fork 18 2 30))))))),
    (0x20000040000000, .force 52 7 (.force 23 20 (.force 15 48 (.force 14 38 (.force 10 2 (.force 0 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_40c4000000000008 : Winning 28 0x2004600040 0x40c4000000000008 :=
  nodePacked 58 0 false
    [(0x3b1affdffb9f7f97, .force 53 5 (.fork 48 15 63)),
    (0x8001000000008020, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x20000000000000, .force 52 7 (.force 31 16 (.force 42 10 (.force 47 32 (.fork 63 0 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4440000000000018 : Winning 28 0x2004600040 0x4440000000000018 :=
  nodePacked 50 0 false
    [(0xbbbbff9bbb9bbba3, .force 18 30 (.force 14 38 (.fork 2 10 34))),
    (0x4000004404, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x440040000, .force 5 53 (.force 14 38 (.force 10 2 (.fork 15 0 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4440000000100008 : Winning 28 0x2004600040 0x4440000000100008 :=
  nodePacked 50 0 false
    [(0xbb0bffcffb8fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00010000000b0, .force 18 30 (.force 14 38 (.fork 2 10 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4440000010000008 : Winning 28 0x2004600040 0x4440000010000008 :=
  nodePacked 50 0 false
    [(0xbb0bffdfeb9fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 14 38 (.force 2 10 (.fork 18 30 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4440000040000008 : Winning 28 0x2004600040 0x4440000040000008 :=
  nodePacked 50 0 false
    [(0xbb0bbfdfbb9fbf07, .force 7 52 (.fork 5 4 53)),
    (0x90400000000090, .force 14 38 (.force 10 2 (.force 15 48 (.fork 5 0 53)))),
    (0x20000000000020, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 14))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004622000_2022200020000001,
     True.intro⟩

public theorem win_2004600040_4440004000000008 : Winning 28 0x2004600040 0x4440004000000008 :=
  nodePacked 50 0 false
    [(0xbb0bff9ffb9fff07, .force 7 52 (.fork 5 4 53)),
    (0xb00000000000b0, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_44c0000000000008 : Winning 28 0x2004600040 0x44c0000000000008 :=
  nodePacked 50 0 false
    [(0xbb1bbf9bbb9bbb93, .force 53 5 (.force 18 30 (.force 2 34 (.fork 14 10 38)))),
    (0x4440044404, .force 16 31 (.force 48 15 (.force 0 32 (.force 51 49 (.force 20 23 (.force 60 40 (.fork 52 7 56))))))),
    (0x20400000000020, .force 52 7 (.force 18 30 (.force 14 38 (.fork 2 10 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_8000004080008001 : Winning 28 0x2004600040 0x8000004080008001 :=
  nodePacked 47 1 false
    [(0x7fcf7f9f7b9f7b0e, .force 7 52 (.fork 5 4 53)),
    (0x30000000000090, .force 42 32 (.force 2 62 (.fork 10 14 58))),
    (0x400, .force 5 53 (.fork 7 4 52))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a04000_800000840b000,
     True.intro⟩

public theorem win_2004600080_10020000008021 : Winning 28 0x2004600080 0x10020000008021 :=
  nodePacked 10 1 false
    [(0xababd99bbb9b3b1a, .force 42 58 (.force 2 62 (.force 14 6 (.force 18 30 (.fork 50 34 38))))),
    (0x5444244400004044, .force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.fork 23 20 27))))),
    (0x40040000, .force 23 20 (.force 39 55 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 38 36 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10020000010021 : Winning 28 0x2004600080 0x10020000010021 :=
  nodePacked 42 1 false
    [(0xbbe2b99abb98bb1a, .force 10 58 (.force 18 30 (.force 2 62 (.force 50 34 (.fork 14 6 38))))),
    (0x4400404040044444, .force 15 48 (.force 32 47 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.fork 25 24 28))))))),
    (0x9000400020000, .force 32 47 (.force 23 20 (.force 39 55 (.force 2 62 (.force 10 58 (.force 6 14 (.fork 38 36 54))))))),
    (0x100000000, .force 48 15 (.force 10 58 (.force 23 20 (.force 39 55 (.force 2 62 (.force 6 14 (.fork 38 36 54))))))),
    (0x4000000000000, .force 47 32 (.force 48 15 (.force 10 58 (.force 23 20 (.force 39 55 (.force 43 35 (.force 3 63 (.fork 18 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10024800000040 : Winning 28 0x2004600080 0x10024800000040 :=
  nodePacked 44 0 false
    [(0xffefed970800ff3f, .force 20 23 (.force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0xf39f0000, .force 5 53 (.force 15 48 (.force 3 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_100b0000000020 : Winning 28 0x2004600080 0x100b0000000020 :=
  nodePacked 42 0 false
    [(0x9001800180118001, .force 2 62 (.force 18 30 (.force 50 34 (.force 10 58 (.fork 14 6 38))))),
    (0x6fee70de7b8e7f5e, .force 31 16 (.force 63 0 (.fork 15 47 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_10124000000040 : Winning 28 0x2004600080 0x10124000000040 :=
  nodePacked 35 0 false
    [(0xffefed970800ff3f, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0xf39f0000, .force 5 53 (.force 15 48 (.force 3 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_18000002001020 : Winning 28 0x2004600080 0x18000002001020 :=
  nodePacked 38 0 false
    [(0xff67ff0ff90fef4f, .force 23 20 (.fork 39 36 55)),
    (0x80009000900010, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_18004000001020 : Winning 28 0x2004600080 0x18004000001020 :=
  nodePacked 25 0 false
    [(0xffe7ff9f0990ef5f, .force 16 31 (.force 18 30 (.fork 17 19 29))),
    (0xf00f0000, .force 15 48 (.force 3 11 (.force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_b0020000000001 : Winning 28 0x2004600080 0xb0020000000001 :=
  nodePacked 54 1 false
    [(0xff0ffddf2000ff7e, .force 20 23 (.force 18 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x9b9b0000, .force 38 6 (.force 18 30 (.force 50 14 (.force 62 58 (.fork 2 34 42))))),
    (0x40040000, .force 23 20 (.force 15 48 (.force 3 11 (.force 63 43 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_111020000000020 : Winning 28 0x2004600080 0x111020000000020 :=
  nodePacked 60 0 false
    [(0xeeeefddf0800ff5f, .force 18 30 (.force 20 23 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0xa00b0000, .force 30 18 (.force 15 45 (.force 3 11 (.force 20 23 (.force 0 40 (.force 42 63 (.fork 2 1 62))))))),
    (0x40040000, .force 20 23 (.force 16 31 (.force 28 24 (.force 12 44 (.force 0 40 (.force 8 4 (.force 42 63 (.fork 25 19 59)))))))),
    (0x13900000, .force 31 16 (.force 30 18 (.force 15 45 (.force 63 47 (.force 62 61 (.fork 42 0 2))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_111080000000020 : Winning 28 0x2004600080 0x111080000000020 :=
  nodePacked 60 0 false
    [(0xeeeed5ddbb9b7757, .force 30 18 (.force 15 45 (.fork 3 11 41))),
    (0x220200008808, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x40040000, .force 20 23 (.force 0 40 (.force 42 63 (.force 3 41 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_131020000000000 : Winning 28 0x2004600080 0x131020000000000 :=
  nodePacked 60 0 false
    [(0x6a0efddf0800ff7f, .force 18 30 (.force 20 23 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0xb20b0000, .force 30 18 (.force 15 45 (.force 20 23 (.force 0 40 (.force 10 5 (.fork 42 58 63)))))),
    (0x40040000, .force 20 23 (.force 16 31 (.force 28 24 (.force 12 44 (.force 0 40 (.force 8 4 (.force 42 63 (.force 58 10 (.fork 25 19 59))))))))),
    (0x1900000, .force 31 16 (.force 30 18 (.force 15 45 (.force 63 47 (.force 62 61 (.fork 42 0 2))))))]
    [54, 55, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2084600001_1040100070000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2084600001_10401000d0000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2084600001_1040300050000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2084600001_1040100050008,
     True.intro⟩

public theorem win_2004600080_8010020000100010 : Winning 28 0x2004600080 0x8010020000100010 :=
  nodePacked 36 0 false
    [(0x7fe07d0f708f0f6f, .force 48 15 (.force 38 39 (.force 50 14 (.force 51 49 (.fork 12 24 25))))),
    (0x6800002007000, .force 39 38 (.force 23 55 (.force 31 16 (.force 27 19 (.fork 15 48 51))))),
    (0x9000089008000, .force 18 30 (.force 53 5 (.force 38 39 (.force 54 6 (.force 50 14 (.force 2 34 (.fork 62 42 58))))))),
    (0xc000000000, .force 48 15 (.force 5 53 (.force 24 12 (.force 31 16 (.force 30 18 (.force 29 28 (.fork 25 17 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_8010024800000000 : Winning 28 0x2004600080 0x8010024800000000 :=
  nodePacked 44 0 false
    [(0x7fefed870002ff6f, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0x100b900010, .force 30 18 (.force 31 16 (.force 15 48 (.force 60 45 (.fork 28 12 29))))),
    (0x90090000, .force 30 18 (.force 15 48 (.force 60 45 (.force 20 23 (.force 0 40 (.fork 5 10 53)))))),
    (0x60040000, .force 31 16 (.force 15 48 (.force 23 20 (.force 39 55 (.fork 27 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600080_8010124000000000 : Winning 28 0x2004600080 0x8010124000000000 :=
  nodePacked 35 0 false
    [(0x7fefed870002ff6f, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0x103b180010, .force 18 30 (.force 48 15 (.force 33 3 (.force 32 34 (.fork 16 0 31))))),
    (0xc0850000, .force 15 48 (.force 3 11 (.force 51 19 (.force 27 39 (.force 25 24 (.force 49 13 (.force 17 29 (.force 1 33 (.fork 0 2 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_8040010080008 : Winning 28 0x2004600800 0x8040010080008 :=
  nodePacked 35 0 false
    [(0xeee6f0d7eb977777, .force 52 7 (.force 56 41 (.fork 48 15 60))),
    (0x10000000000080, .force 16 31 (.force 48 15 (.force 32 0 (.force 41 56 (.fork 33 34 45))))),
    (0x11010b0000008000, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_8040810000008 : Winning 28 0x2004600800 0x8040810000008 :=
  nodePacked 19 0 false
    [(0xfff7fbd76206f7f7, .force 23 20 (.fork 31 16 27)),
    (0x89910000, .force 52 7 (.force 56 41 (.fork 48 15 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_8070000010000 : Winning 28 0x2004600800 0x8070000010000 :=
  nodePacked 43 0 false
    [(0xffe6f0dffb9e7777, .force 7 52 (.fork 15 3 48)),
    (0x11000000008088, .force 23 20 (.force 27 59 (.force 19 31 (.fork 25 24 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_8070000040000 : Winning 28 0x2004600800 0x8070000040000 :=
  nodePacked 43 0 false
    [(0xffe6f0dffb9b7777, .force 7 52 (.fork 15 3 48)),
    (0x11000000008088, .force 23 20 (.force 31 16 (.fork 27 19 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_8070010000000 : Winning 28 0x2004600800 0x8070010000000 :=
  nodePacked 43 0 false
    [(0xffe6f0dfeb9f7777, .force 7 52 (.fork 15 3 48)),
    (0x11000000008088, .force 27 59 (.force 31 16 (.fork 23 19 20)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_8070080000000 : Winning 28 0x2004600800 0x8070080000000 :=
  nodePacked 43 0 false
    [(0xffe6f0df7b9f7777, .force 7 52 (.fork 15 3 48)),
    (0x1000000008008, .force 23 20 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x10000000000080, .force 48 15 (.force 23 20 (.force 53 5 (.fork 63 3 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_80e0000010000 : Winning 28 0x2004600800 0x80e0000010000 :=
  nodePacked 40 0 false
    [(0xffe6f0dffb9e7777, .force 7 52 (.fork 15 3 48)),
    (0x10000000000088, .force 5 53 (.force 15 48 (.force 0 10 (.fork 20 23 60)))),
    (0x1000000008000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_80e0000040000 : Winning 28 0x2004600800 0x80e0000040000 :=
  nodePacked 40 0 false
    [(0xffe6f0dffb9b7777, .force 7 52 (.fork 15 3 48)),
    (0x10000000000088, .force 16 31 (.force 48 15 (.force 0 32 (.fork 20 23 60)))),
    (0x1000000008000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_80e0010000000 : Winning 28 0x2004600800 0x80e0010000000 :=
  nodePacked 40 0 false
    [(0xffe6f0dfeb9f7777, .force 7 52 (.fork 15 3 48)),
    (0x10000000000088, .force 5 53 (.force 15 48 (.force 0 10 (.fork 20 23 60)))),
    (0x1000000008000, .force 5 53 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_80e0080000000 : Winning 28 0x2004600800 0x80e0080000000 :=
  nodePacked 40 0 false
    [(0xffe6f0df7b9f7777, .force 7 52 (.fork 15 3 48)),
    (0x10000000000088, .force 5 53 (.force 15 48 (.force 0 10 (.fork 20 23 60)))),
    (0x1000000008000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_1048040000010000 : Winning 28 0x2004600800 0x1048040000010000 :=
  nodePacked 57 0 false
    [(0x15000100008089, .force 53 5 (.force 49 61 (.force 25 13 (.fork 41 9 56)))),
    (0xeca0fbdefb9e7776, .force 15 48 (.fork 7 3 52)),
    (0x102000000000000, .force 23 20 (.force 53 5 (.force 48 15 (.force 63 58 (.force 3 43 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_1048040080000000 : Winning 28 0x2004600800 0x1048040080000000 :=
  nodePacked 57 0 false
    [(0xeca0fbdf7b9f7777, .force 15 48 (.fork 7 3 52)),
    (0x15000000008088, .force 53 5 (.force 49 61 (.force 25 13 (.fork 41 9 56)))),
    (0x102000000000000, .force 23 20 (.force 53 5 (.force 48 15 (.force 63 58 (.force 3 43 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_1208040000010000 : Winning 28 0x2004600800 0x1208040000010000 :=
  nodePacked 54 0 false
    [(0xed07fbdffb9ef75f, .force 53 5 (.fork 52 7 55)),
    (0xa0000000000020, .force 7 52 (.fork 15 3 48)),
    (0x80, .force 53 5 (.force 55 52 (.fork 38 4 6))),
    (0x10000000000000, .force 6 38 (.force 5 53 (.force 7 4 (.fork 15 3 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600800_1208040080000000 : Winning 28 0x2004600800 0x1208040080000000 :=
  nodePacked 54 0 false
    [(0xed07fbdf7b9ff75f, .force 53 5 (.fork 52 7 55)),
    (0xa0000000000020, .force 7 52 (.fork 15 3 48)),
    (0x80, .force 53 5 (.force 55 52 (.fork 38 4 6))),
    (0x10000000000000, .force 6 38 (.force 5 53 (.force 7 4 (.fork 15 3 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_800511 : Winning 28 0x2004700000 0x800511 :=
  nodePacked 12 1 false
    [(0xffd7ffdb0800e0ce, .force 5 53 (.force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x200004f00e0020, .force 15 48 (.force 13 14 (.force 25 49 (.force 51 38 (.fork 27 24 39))))),
    (0x8000003010000, .force 5 53 (.force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004701000_800711,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004701000_800d11,
     True.intro⟩

end TicTacToe.Qubic
