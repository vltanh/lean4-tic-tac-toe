module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11009_100a00002 : Winning 29 0x11009 0x100a00002 :=
  nodePacked 41 2 false
    [(0xefffeceeee0eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x100000, .force 22 60 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0x1000111011000000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_e0000010004,
     True.intro⟩

public theorem win_11009_100a00004 : Winning 29 0x11009 0x100a00004 :=
  nodePacked 22 1 false
    [(0x30001d1011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.fork 17 18 34))))),
    (0xcfffe0eeee0eeff0, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100a00010 : Winning 29 0x11009 0x100a00010 :=
  nodePacked 38 1 false
    [(0xfff7ffb0fd00efe6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000e000e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 42 62 (.force 50 26 (.fork 34 18 46)))))))]
    [20, 22] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_440400010004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_444000010004,
     True.intro⟩

public theorem win_11009_100a00020 : Winning 29 0x11009 0x100a00020 :=
  nodePacked 22 1 false
    [(0x2, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0xcfdfe0ceee0eefd4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x30001d1011100000, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0x20000000000, .force 1 2 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_4800500040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_40000800500040,
     True.intro⟩

public theorem win_11009_100a00040 : Winning 29 0x11009 0x100a00040 :=
  nodePacked 20 1 false
    [(0xefffeefeee4eefb6, .force 28 24 (.fork 60 40 44)),
    (0x1000000, .force 8 4 (.force 1 2 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 5 13 (.fork 10 11 15)))))))))),
    (0x10000000, .force 4 8 (.force 36 52 (.force 48 24 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))))),
    (0x1000110000000000, .force 4 8 (.force 24 28 (.fork 36 48 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100a00100 : Winning 29 0x11009 0x100a00100 :=
  nodePacked 22 1 false
    [(0x3100191011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0xceffe0eeee0eeef4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x20000000000, .force 1 2 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44))))))),
    (0x40000000000, .force 1 2 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100a00200 : Winning 29 0x11009 0x100a00200 :=
  nodePacked 20 1 false
    [(0xefffeefeee4eedf6, .force 28 24 (.fork 60 40 44)),
    (0x1000000, .force 1 2 (.force 60 40 (.force 44 28 (.force 41 22 (.force 35 38 (.force 19 51 (.force 18 17 (.force 33 48 (.force 45 37 (.force 15 30 (.force 13 14 (.force 29 61 (.fork 46 47 63))))))))))))),
    (0x10000000, .force 4 8 (.force 2 1 (.force 36 52 (.force 48 24 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))),
    (0x1000110000000000, .force 24 28 (.force 36 48 (.fork 4 8 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100a00400 : Winning 29 0x11009 0x100a00400 :=
  nodePacked 22 1 false
    [(0x30001d1011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0xcfffe0eeee0eebf4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100a08000 : Winning 29 0x11009 0x100a08000 :=
  nodePacked 22 1 false
    [(0x30001d1011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0xcfffe0eeee0e6ff4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100b00000 : Winning 29 0x11009 0x100b00000 :=
  nodePacked 22 1 false
    [(0xedb7fdb6ed06edb6, .force 41 60 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0x240, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))))),
    (0x1248024812080000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100e00000 : Winning 29 0x11009 0x100e00000 :=
  nodePacked 20 1 false
    [(0xefffeefeee0eeff6, .force 28 24 (.fork 60 40 44)),
    (0x1000110011000000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_104200004 : Winning 29 0x11009 0x104200004 :=
  nodePacked 60 1 false
    [(0xefffeeeeeaceeff2, .force 28 44 (.fork 20 24 40)),
    (0x111011100000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200002 : Winning 29 0x11009 0x108200002 :=
  nodePacked 41 2 false
    [(0xefffeceee68eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000111011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 57 (.force 42 59 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200004 : Winning 29 0x11009 0x108200004 :=
  nodePacked 60 1 false
    [(0xefffeeeee6ceeff2, .force 28 44 (.fork 20 24 40)),
    (0x111011100000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200010 : Winning 29 0x11009 0x108200010 :=
  nodePacked 38 1 false
    [(0xfff7ffb0f0d0efe6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000e040e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x3000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 26 50 (.force 22 54 (.force 30 18 (.fork 62 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200020 : Winning 29 0x11009 0x108200020 :=
  nodePacked 42 1 false
    [(0x4000000000000006, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.fork 9 6 57)))))))),
    (0x808000000000110, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.fork 6 9 54)))))))),
    (0x40, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 34 38 (.force 18 50 (.fork 17 19 51))))))))),
    (0x2000020000000080, .force 6 9 (.force 8 4 (.force 25 59 (.force 38 51 (.force 22 54 (.fork 2 1 62)))))),
    (0x200, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 40 41 (.force 20 60 (.fork 24 28 56))))))))),
    (0x597f9def59eec00, .force 2 1 (.force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.fork 8 4 59)))))),
    (0x400000, .force 2 1 (.force 8 4 (.force 25 59 (.force 38 51 (.force 34 46 (.force 50 18 (.force 26 14 (.force 10 58 (.fork 9 6 11))))))))),
    (0x2000000, .force 2 1 (.force 8 4 (.force 22 62 (.force 41 60 (.force 40 43 (.force 24 56 (.force 20 28 (.force 48 36 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))))),
    (0x9240000000000000, .force 2 1 (.force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_48004010400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100201009_400048000010400,
     True.intro⟩

public theorem win_11009_108200040 : Winning 29 0x11009 0x108200040 :=
  nodePacked 48 1 false
    [(0xeefeeeeee6ceeea6, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0x1100111011100110, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200100 : Winning 29 0x11009 0x108200100 :=
  nodePacked 51 1 false
    [(0xfff7fff0f7d0eef6, .force 19 35 (.fork 17 18 34)),
    (0xe000e0000, .force 25 38 (.force 1 2 (.force 9 6 (.force 13 5 (.force 37 49 (.force 41 57 (.force 22 60 (.force 7 52 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200200 : Winning 29 0x11009 0x108200200 :=
  nodePacked 48 1 false
    [(0xeefeeeeee6ceece6, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0x1100111011100110, .force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108200400 : Winning 29 0x11009 0x108200400 :=
  nodePacked 48 1 false
    [(0xeefeeeeee6ceeae6, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0x1100111011100110, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_108208000 : Winning 29 0x11009 0x108208000 :=
  nodePacked 51 1 false
    [(0xfff7fff0f7d06ff6, .force 19 35 (.fork 17 18 34)),
    (0xe000e0000, .force 25 38 (.force 2 1 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_180200004 : Winning 29 0x11009 0x180200004 :=
  nodePacked 60 1 false
    [(0xefffeeee6eceeff2, .force 28 44 (.fork 20 24 40)),
    (0x111011100000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_200200180 : Winning 29 0x11009 0x200200180 :=
  nodePacked 38 1 false
    [(0xf7f7fbb0fdd0ee76, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x808040d000e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_200204100 : Winning 29 0x11009 0x200204100 :=
  nodePacked 60 1 false
    [(0xefffeefdeeceaef6, .force 28 44 (.fork 20 24 40)),
    (0x10001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 22 41 (.force 6 9 (.force 48 32 (.force 52 56 (.force 37 7 (.force 38 54 (.fork 36 24 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_300200004 : Winning 29 0x11009 0x300200004 :=
  nodePacked 60 1 false
    [(0xefffeee0eeceeff2, .force 28 44 (.fork 20 24 40)),
    (0x111011100000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [34, 35] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4044000040000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_444000040000008,
     True.intro⟩

public theorem win_11009_300200100 : Winning 29 0x11009 0x300200100 :=
  nodePacked 60 1 false
    [(0xefffeee0eeceeef6, .force 28 44 (.fork 20 24 40)),
    (0x11001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 14 15 (.force 41 22 (.force 25 57 (.force 38 51 (.force 26 50 (.force 56 11 (.force 48 52 (.fork 24 27 36)))))))))))]
    [34, 35] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4044000000100008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_444000000100008,
     True.intro⟩

public theorem win_11009_400204100 : Winning 29 0x11009 0x400204100 :=
  nodePacked 41 1 false
    [(0xeeffecfbee8eaef6, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1100110011500000, .force 9 6 (.force 25 57 (.force 48 32 (.force 33 18 (.force 37 45 (.force 49 13 (.fork 51 38 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_500200004 : Winning 29 0x11009 0x500200004 :=
  nodePacked 60 1 false
    [(0xeffbeee0eecaeff2, .force 28 44 (.fork 20 24 40)),
    (0x111011100000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [18, 33, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4040000040004008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4044000040000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4440000040000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4040400040000008,
     True.intro⟩

public theorem win_11009_500200100 : Winning 29 0x11009 0x500200100 :=
  nodePacked 60 1 false
    [(0xefffeee0eeceeef6, .force 28 44 (.fork 20 24 40)),
    (0x11001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 14 15 (.force 41 22 (.force 25 57 (.force 37 49 (.force 33 45 (.force 18 48 (.force 19 17 (.fork 51 35 38)))))))))))]
    [33, 35] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4044000000100008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4440000000100008,
     True.intro⟩

public theorem win_11009_801200004 : Winning 29 0x11009 0x801200004 :=
  nodePacked 60 1 false
    [(0xeffeeee6eeceeff2, .force 44 28 (.force 32 48 (.fork 40 20 36))),
    (0x1011100100000, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x100010000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_900200002 : Winning 29 0x11009 0x900200002 :=
  nodePacked 41 2 false
    [(0xefffece0ee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x111001100000, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 17 18 (.fork 51 34 38)))))),
    (0x1000000010400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 26 56 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_400000d0004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_400000b0004,
     True.intro⟩

public theorem win_11009_900200004 : Winning 29 0x11009 0x900200004 :=
  nodePacked 60 1 false
    [(0xefffeee0eeceeff2, .force 20 40 (.fork 28 24 44)),
    (0x111011100000, .force 4 8 (.force 6 9 (.force 22 41 (.force 38 54 (.force 25 51 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_444000040000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4440000040000008,
     True.intro⟩

public theorem win_11009_900200010 : Winning 29 0x11009 0x900200010 :=
  nodePacked 38 1 false
    [(0xedb7edb0ed96eda6, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x1240120010400240, .force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.fork 18 19 48))))),
    (0x8000002080000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 42 62 (.force 50 26 (.fork 34 18 46)))))))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_40011010004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_40010110004,
     True.intro⟩

public theorem win_11009_900200020 : Winning 29 0x11009 0x900200020 :=
  nodePacked 33 1 false
    [(0x20000000a0006, .force 48 18 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xffdcffd4ffd0efd0, .force 1 2 (.force 18 48 (.fork 17 19 49))),
    (0x1000000000000, .force 1 2 (.force 9 6 (.force 17 49 (.force 51 34 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 18 28))))))))]
    [18, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100041009_40200090400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100041009_40004090400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100041009_400040000090400,
     True.intro⟩

public theorem win_11009_900200040 : Winning 29 0x11009 0x900200040 :=
  nodePacked 48 1 false
    [(0xeefeeee0eeceeea6, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0x1100111011100110, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))),
    (0x400000000, .force 33 18 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2002600020_70000000080001,
     True.intro⟩

public theorem win_11009_900200100 : Winning 29 0x11009 0x900200100 :=
  nodePacked 60 1 false
    [(0xeeffeee0eeceeef6, .force 20 40 (.fork 28 24 44)),
    (0x100011001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 41 22 (.force 25 57 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26)))))))))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_444000000100008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4440000000100008,
     True.intro⟩

public theorem win_11009_900200200 : Winning 29 0x11009 0x900200200 :=
  nodePacked 48 1 false
    [(0xeefeeee0eeceece6, .force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))),
    (0x1100111011100110, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))),
    (0x400000000, .force 33 18 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2002600020_70000010000001,
     True.intro⟩

public theorem win_11009_900200400 : Winning 29 0x11009 0x900200400 :=
  nodePacked 60 1 false
    [(0xefffeee0eeceebf6, .force 20 40 (.fork 28 24 44)),
    (0x111011100000, .force 8 4 (.force 6 9 (.force 22 41 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [33, 34] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_444000010000008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600040_4440000010000008,
     True.intro⟩

public theorem win_11009_900208000 : Winning 29 0x11009 0x900208000 :=
  nodePacked 34 1 false
    [(0x4000000040006, .force 51 17 (.force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.force 28 19 (.force 24 20 (.force 26 27 (.force 36 48 (.force 56 11 (.fork 8 4 40))))))))))),
    (0xfff3ff72f7d06ff0, .force 17 51 (.force 18 19 (.fork 2 1 50))),
    (0x80080080a0000, .force 2 1 (.force 6 9 (.force 14 10 (.force 50 18 (.force 38 26 (.force 42 46 (.fork 22 54 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_b00200000 : Winning 29 0x11009 0xb00200000 :=
  nodePacked 34 1 false
    [(0x2, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 17 51 (.force 18 19 (.fork 2 14 50))))))),
    (0x4, .force 9 6 (.force 51 17 (.force 25 38 (.force 41 57 (.force 22 60 (.force 28 19 (.force 24 20 (.force 36 48 (.force 26 27 (.force 56 11 (.fork 8 4 40))))))))))),
    (0xfff3fff0ffd0eff0, .force 17 51 (.force 18 19 (.fork 2 1 50))),
    (0xc0000000e0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_d00200000 : Winning 29 0x11009 0xd00200000 :=
  nodePacked 33 1 false
    [(0x2, .force 48 18 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x4, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 18 48 (.force 17 19 (.fork 1 13 49))))))),
    (0xfffcfff0ffd0eff0, .force 1 2 (.force 18 48 (.fork 17 19 49))),
    (0x30000000e0000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_1800200004 : Winning 29 0x11009 0x1800200004 :=
  nodePacked 60 1 false
    [(0xefffeee6eeceeff2, .force 20 40 (.fork 28 24 44)),
    (0x110111100000, .force 4 8 (.force 6 9 (.force 22 41 (.force 38 54 (.force 25 51 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000420080 : Winning 29 0x11009 0x2000420080 :=
  nodePacked 52 1 false
    [(0xffeeffcefe0cee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2000420100 : Winning 29 0x11009 0x2000420100 :=
  nodePacked 42 1 false
    [(0x402000084006666, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 43 41 (.fork 63 21 23)))))),
    (0x7bedfbdd7b9c8810, .force 2 1 (.force 6 9 (.force 10 14 (.force 26 58 (.fork 21 31 63))))),
    (0x8000000200200000, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 41 43 (.force 1 2 (.force 9 6 (.force 25 57 (.force 26 27 (.force 10 58 (.fork 5 13 15)))))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100201009_14004004002,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100201009_4014004000002,
     True.intro⟩

public theorem win_11009_2000440080 : Winning 29 0x11009 0x2000440080 :=
  nodePacked 52 1 false
    [(0xffeeffceba0aee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600020_1000000048088,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600020_1000000040888,
     True.intro⟩

public theorem win_11009_2000480080 : Winning 29 0x11009 0x2000480080 :=
  nodePacked 52 1 false
    [(0xffeeffceec06ee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600020_1000000041048,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600020_1000000040248,
     True.intro⟩

public theorem win_11009_2000480100 : Winning 29 0x11009 0x2000480100 :=
  nodePacked 25 1 false
    [(0xe020440020224406, .force 9 6 (.force 32 48 (.force 41 57 (.force 38 51 (.force 44 35 (.force 40 36 (.fork 60 20 28))))))),
    (0x1d8db99fdd94a830, .force 9 6 (.force 1 2 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x240024000000240, .force 1 2 (.force 48 32 (.force 33 18 (.force 17 49 (.force 21 29 (.force 26 31 (.fork 24 27 36))))))),
    (0x2000000000000, .force 6 9 (.force 51 38 (.force 17 34 (.force 21 29 (.force 26 31 (.force 48 32 (.fork 24 27 36)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_288009_4084004002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_288009_4004084000002,
     True.intro⟩

public theorem win_11009_2002480000 : Winning 29 0x11009 0x2002480000 :=
  nodePacked 28 1 false
    [(0xefedeedfeca6cf76, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [7, 13, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_2012402000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_2012400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_10002012400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91009_2002012400000,
     True.intro⟩

public theorem win_11009_2004440000 : Winning 29 0x11009 0x2004440000 :=
  nodePacked 30 1 false
    [(0x400000000e666, .force 48 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x4000000010, .force 2 1 (.force 48 32 (.force 6 9 (.force 14 10 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 24 20 36)))))))),
    (0x100, .force 2 1 (.force 6 9 (.force 48 32 (.force 24 36 (.force 28 20 (.force 29 31 (.force 46 63 (.fork 14 10 62)))))))),
    (0xffeaff9fbbba0800, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [7, 48, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1088009_400e004000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1088009_800400e000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1088009_400400e000000,
     True.intro⟩

public theorem win_11009_200b000000 : Winning 29 0x11009 0x200b000000 :=
  nodePacked 26 1 false
    [(0x6, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 58 (.fork 21 31 63))))),
    (0x800080000008ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xf7fdf7dff0fe4000, .force 8 4 (.force 9 6 (.force 1 2 (.force 10 11 (.fork 5 13 15)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088009_400d004000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088009_400400d000000,
     True.intro⟩

public theorem win_11009_2010480000 : Winning 29 0x11009 0x2010480000 :=
  nodePacked 25 1 false
    [(0xe666, .force 4 8 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 51 17 38))))),
    (0xffefffdfedb60800, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_288009_4084014000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_288009_4004084010000,
     True.intro⟩

public theorem win_11009_2080880000 : Winning 29 0x11009 0x2080880000 :=
  nodePacked 27 1 false
    [(0xe6e6, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.force 24 36 (.force 25 26 (.fork 51 17 38))))))),
    (0xffffffdf77760800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2088080000 : Winning 29 0x11009 0x2088080000 :=
  nodePacked 23 1 false
    [(0xe7f6, .force 48 32 (.force 24 36 (.force 20 28 (.force 63 43 (.fork 21 22 42))))),
    (0xffffffdf77760800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2100200004 : Winning 29 0x11009 0x2100200004 :=
  nodePacked 22 1 false
    [(0x3000391011100002, .force 6 9 (.force 38 54 (.force 51 25 (.force 17 34 (.fork 19 18 35))))),
    (0xcfdf40ccee8eefd0, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x200000000, .force 6 9 (.force 4 8 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 41))))))),
    (0x20000000000, .force 6 9 (.force 4 8 (.force 38 54 (.force 25 51 (.force 28 19 (.force 20 24 (.fork 60 40 44)))))))]
    [5, 42, 47, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_4800400042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_24800400002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_104800400002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_288009_40004800400002,
     True.intro⟩

public theorem win_11009_2200400080 : Winning 29 0x11009 0x2200400080 :=
  nodePacked 52 1 false
    [(0xffeeddccfe0eee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600020_1011000000040008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600020_111000000040008,
     True.intro⟩

public theorem win_11009_2200400100 : Winning 29 0x11009 0x2200400100 :=
  nodePacked 41 1 false
    [(0xe020440020224406, .force 9 6 (.force 32 48 (.force 25 57 (.force 38 51 (.force 44 35 (.force 40 36 (.fork 60 20 28))))))),
    (0x1d8db99ddd9ca830, .force 1 2 (.force 9 6 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x242004002000240, .force 1 2 (.force 32 48 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 36)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_20004040810,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100401009_100020004040010,
     True.intro⟩

public theorem win_11009_2400400080 : Winning 29 0x11009 0x2400400080 :=
  nodePacked 52 1 false
    [(0xffeeffcafe0eee66, .force 4 8 (.force 36 20 (.fork 48 24 32))),
    (0xa00110, .force 48 32 (.force 60 56 (.force 28 44 (.fork 20 24 40)))),
    (0x1001101100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_2400400100 : Winning 29 0x11009 0x2400400100 :=
  nodePacked 42 1 false
    [(0x400000084006666, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 43 41 (.fork 63 21 23)))))),
    (0x7beffbdb7b9e8810, .force 2 1 (.force 6 9 (.force 10 14 (.force 26 58 (.fork 21 31 63))))),
    (0x200000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 58 26 (.force 63 53 (.fork 43 23 41))))))))))),
    (0x8000000000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 26 58 (.force 21 31 (.force 48 32 (.force 24 36 (.force 28 20 (.force 25 27 (.force 17 29 (.fork 18 19 33)))))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100201009_4004104002,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100201009_4004004100002,
     True.intro⟩

public theorem win_11009_4100200004 : Winning 29 0x11009 0x4100200004 :=
  nodePacked 15 1 false
    [(0xffffffbeffde6002, .force 4 8 (.force 5 10 (.fork 6 7 9)))]
    [4, 5, 6, 7, 8, 9, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200804,
     True.intro⟩

public theorem win_11009_4100204000 : Winning 29 0x11009 0x4100204000 :=
  nodePacked 18 1 false
    [(0xa0006, .force 48 33 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xff73ffbafbd0afe0, .force 17 19 (.force 34 51 (.fork 2 1 50))),
    (0x88000400000000, .force 4 8 (.force 33 48 (.force 17 19 (.fork 1 2 49))))]
    [4, 26, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_51009_4100204010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_51009_4104204000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_51009_4004100204000,
     True.intro⟩

public theorem win_11009_7002000000 : Winning 29 0x11009 0x7002000000 :=
  nodePacked 39 1 false
    [(0x2, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 14 50))))))))),
    (0x4, .force 4 8 (.force 6 9 (.force 7 5 (.force 23 55 (.force 43 63 (.force 35 47 (.force 51 19 (.fork 15 11 27)))))))),
    (0xd0000000708ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xff2dff0ffd8e4000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_108001009_4007004000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_108001009_4004007000000,
     True.intro⟩

public theorem win_11009_8100200002 : Winning 29 0x11009 0x8100200002 :=
  nodePacked 41 2 false
    [(0xefffec6eee8eeff4, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x1000110011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x1000400000, .force 8 4 (.force 9 6 (.force 11 10 (.force 26 56 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8100200004 : Winning 29 0x11009 0x8100200004 :=
  nodePacked 60 1 false
    [(0xefffee6eeeceeff2, .force 28 44 (.fork 20 24 40)),
    (0x111011100000, .force 22 41 (.force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_8100200010 : Winning 29 0x11009 0x8100200010 :=
  nodePacked 38 1 false
    [(0xfff7ff30fdd0efe6, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0x8000e000e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40))))),
    (0x2000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 42 62 (.force 50 26 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
