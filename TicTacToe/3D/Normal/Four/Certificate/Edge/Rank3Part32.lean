module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20020000040 : Winning 30 0x200003 0x20020000040 :=
  nodePacked 51 2 false
    [(0x3000a000d440c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff4fdf1dfd0bbb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020000080 : Winning 30 0x200003 0x20020000080 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff4fdf1dfd0ff70, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020000100 : Winning 30 0x200003 0x20020000100 :=
  nodePacked 15 2 false
    [(0x7bfe99dc5bde6adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x200004001420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8401442380010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020000200 : Winning 30 0x200003 0x20020000200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfdf0fdf0ddd8fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20007000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2000d000000000,
     True.intro⟩

public theorem win_200003_20020000800 : Winning 30 0x200003 0x20020000800 :=
  nodePacked 26 2 false
    [(0x7fde70df5bde73dc, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x812080010020, .force 42 63 (.force 10 58 (.force 2 3 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))),
    (0x80000c0000008400, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 28 25 (.fork 20 23 24)))))))),
    (0x21000000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020008000 : Winning 30 0x200003 0x20020008000 :=
  nodePacked 51 2 false
    [(0x3002a040d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xfff4fdd1dbd07ff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020040000 : Winning 30 0x200003 0x20020040000 :=
  nodePacked 15 2 false
    [(0x7bde39dedbda6bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x4001420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421c42100010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020080000 : Winning 30 0x200003 0x20020080000 :=
  nodePacked 15 2 false
    [(0x7fde70df5bd67bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80218d2080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020100000 : Winning 30 0x200003 0x20020100000 :=
  nodePacked 15 2 false
    [(0x7fde70df5bce7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80218d2080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20020400000 : Winning 30 0x200003 0x20020400000 :=
  nodePacked 37 2 false
    [(0x6bde79df5b9e7bd4, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x1420000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x1000000008000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))))),
    (0x8000840084010000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1002000008100,
     True.intro⟩

public theorem win_200003_20020800000 : Winning 30 0x200003 0x20020800000 :=
  nodePacked 12 2 false
    [(0x200020000000ec6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdfffddffdf5f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x200, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20021000000 : Winning 30 0x200003 0x20021000000 :=
  nodePacked 15 2 false
    [(0x7bde70df5ade7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x84218d2080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20024000000 : Winning 30 0x200003 0x20024000000 :=
  nodePacked 12 2 false
    [(0x7677b9bbd9dde6ec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_4004804000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_4004004800000,
     True.intro⟩

public theorem win_200003_20028000000 : Winning 30 0x200003 0x20028000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xfff0fdf0d7d8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000004 : Winning 30 0x200003 0x20080000004 :=
  nodePacked 17 3 false
    [(0x7773b9bb0dd9efe8, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 49 33 (.force 51 34 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.fork 48 26 50))))))),
    (0xc000400040000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0x72000000, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000008 : Winning 30 0x200003 0x20080000008 :=
  nodePacked 25 2 false
    [(0x6f77b0bb5d9deee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x80804d4000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [17, 22, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2400008002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002400008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2404008000,
     True.intro⟩

public theorem win_200003_20080000040 : Winning 30 0x200003 0x20080000040 :=
  nodePacked 51 2 false
    [(0x7f7739bb5ddd6eac, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080c44022009110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000080 : Winning 30 0x200003 0x20080000080 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff0fdf17fd0ff70, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000100 : Winning 30 0x200003 0x20080000100 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xfff0fdf17fd0fef0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000200 : Winning 30 0x200003 0x20080000200 :=
  nodePacked 25 2 false
    [(0x7f77b0bf5dddecec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80804d4000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080000800 : Winning 30 0x200003 0x20080000800 :=
  nodePacked 25 2 false
    [(0x7e77b0bf59dde6ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x80804d4000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008400008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8408008000,
     True.intro⟩

public theorem win_200003_20080001000 : Winning 30 0x200003 0x20080001000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0fdf07fd8eff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080002000 : Winning 30 0x200003 0x20080002000 :=
  nodePacked 51 2 false
    [(0x7f7739bb5ddd4eec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080c40022009110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080008000 : Winning 30 0x200003 0x20080008000 :=
  nodePacked 17 2 false
    [(0x7800b0005000c, .force 63 42 (.force 25 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x7ff07df07fd87ff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 63 42 (.force 53 58 (.force 12 46 (.force 9 6 (.fork 5 13 37)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_44400008000,
     True.intro⟩

public theorem win_200003_20080040000 : Winning 30 0x200003 0x20080040000 :=
  nodePacked 12 2 false
    [(0x7f77b0bf5dd9eeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0x80884d4022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080080000 : Winning 30 0x200003 0x20080080000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 42 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))))),
    (0xfff4fdf00550fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3000f70070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_700008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e00008000,
     True.intro⟩

public theorem win_200003_20080100000 : Winning 30 0x200003 0x20080100000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fdf17fc0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20080400000 : Winning 30 0x200003 0x20080400000 :=
  nodePacked 25 2 false
    [(0x6777b9bb0d9defe4, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x1000000470020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 42 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002400008000,
     True.intro⟩

public theorem win_200003_20080800000 : Winning 30 0x200003 0x20080800000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xfff4fdf00550fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x3000f70070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_700008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d00008000,
     True.intro⟩

public theorem win_200003_20081000000 : Winning 30 0x200003 0x20081000000 :=
  nodePacked 51 2 false
    [(0x7777f0bb5cddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800d0022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20082000000 : Winning 30 0x200003 0x20082000000 :=
  nodePacked 48 2 false
    [(0xa104e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfdf4edb07dd0fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2000007000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_200000e000000000,
     True.intro⟩

public theorem win_200003_20084000000 : Winning 30 0x200003 0x20084000000 :=
  nodePacked 25 2 false
    [(0x7677b9bb09dde7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x470020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 8 4 (.fork 10 11 15)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008400008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000408008000,
     True.intro⟩

public theorem win_200003_20088000000 : Winning 30 0x200003 0x20088000000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 42 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))))),
    (0xfff0fdf00550fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x7000f70070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e00008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d00008000,
     True.intro⟩

public theorem win_200003_200a0000000 : Winning 30 0x200003 0x200a0000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0fdf00fd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 3 2 (.force 63 42 (.force 53 58 (.force 5 37 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))))),
    (0x100000000, .force 3 2 (.force 33 18 (.force 49 17 (.force 63 42 (.force 53 58 (.force 37 5 (.force 25 13 (.force 26 15 (.force 24 27 (.force 12 36 (.fork 51 38 50)))))))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2022004000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2220004000000000,
     True.intro⟩

public theorem win_200003_20100000100 : Winning 30 0x200003 0x20100000100 :=
  nodePacked 5 2 false
    [(0x30dc, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8e00, .force 37 53 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0xfffffdfeffdf4000, .force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000200 : Winning 30 0x200003 0x20100000200 :=
  nodePacked 25 2 false
    [(0x7777f9baddddecec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880044000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x420020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 2 3 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100000800 : Winning 30 0x200003 0x20100000800 :=
  nodePacked 25 2 false
    [(0x7e77309ed9dde6ec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080cd6000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008020008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8028008000,
     True.intro⟩

public theorem win_200003_20100001000 : Winning 30 0x200003 0x20100001000 :=
  nodePacked 17 2 false
    [(0x80000010c000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))))),
    (0xfff4fde0fed0eff0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x3000000010000, .force 29 25 (.force 3 2 (.force 51 34 (.force 63 42 (.force 59 55 (.force 35 19 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))))),
    (0x1200000000, .force 25 29 (.force 2 3 (.force 34 51 (.force 18 50 (.force 19 16 (.force 22 28 (.fork 42 62 63))))))),
    (0xc00000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100002000 : Winning 30 0x200003 0x20100002000 :=
  nodePacked 51 2 false
    [(0x7f77b9baddddceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444020001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20100008000 : Winning 30 0x200003 0x20100008000 :=
  nodePacked 38 2 false
    [(0x777739ba7ddd6eec, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000c40480000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20101000000 : Winning 30 0x200003 0x20101000000 :=
  nodePacked 51 2 false
    [(0x7f77b9badcddeeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444022000110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400021000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20102000000 : Winning 30 0x200003 0x20102000000 :=
  nodePacked 5 2 false
    [(0x200000000395c, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xfffdfddefddf4080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x8400, .force 42 63 (.force 37 53 (.force 9 13 (.force 2 3 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x2000000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_80b000,
     True.intro⟩

public theorem win_200003_20104000000 : Winning 30 0x200003 0x20104000000 :=
  nodePacked 25 2 false
    [(0x7677f9bad9dde6ec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880044000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 37 53 (.force 8 4 (.fork 10 11 15)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8008020008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000028008000,
     True.intro⟩

public theorem win_200003_20108000000 : Winning 30 0x200003 0x20108000000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))))),
    (0xfff4fdf0d5d0fff0, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x3000e200f0000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20120000000 : Winning 30 0x200003 0x20120000000 :=
  nodePacked 15 2 false
    [(0x7bde79de5bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8421842080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20180000000 : Winning 30 0x200003 0x20180000000 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff4fdf07fd0fff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20200002000 : Winning 30 0x200003 0x20200002000 :=
  nodePacked 37 2 false
    [(0x7fde79dc7bde5bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x4008000, .force 5 53 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8001840180010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20202000000 : Winning 30 0x200003 0x20202000000 :=
  nodePacked 37 2 false
    [(0x79de79dcf9de79dc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x8401840104010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d080,
     True.intro⟩

public theorem win_200003_20208000000 : Winning 30 0x200003 0x20208000000 :=
  nodePacked 37 2 false
    [(0x880c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x20000000007770, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0xffdffdddf7df0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20220000000 : Winning 30 0x200003 0x20220000000 :=
  nodePacked 37 2 false
    [(0x7bdef0dc5bde7fdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 2 3 (.force 22 62 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x84010d0184010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20280000000 : Winning 30 0x200003 0x20280000000 :=
  nodePacked 37 2 false
    [(0x7bde79dc7bde7bdc, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x8400, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8401840104010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))),
    (0x20000000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 8 12 (.force 25 59 (.force 13 49 (.fork 5 6 9)))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000008082,
     True.intro⟩

public theorem win_200003_20800002000 : Winning 30 0x200003 0x20800002000 :=
  nodePacked 38 2 false
    [(0x7f77b9b3ddddceec, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x80000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8008440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20808000000 : Winning 30 0x200003 0x20808000000 :=
  nodePacked 38 2 false
    [(0x7777b9b3f5ddeeec, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x880000002020110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 34 46 (.fork 50 18 26))))))),
    (0x1000, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8008440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20820000000 : Winning 30 0x200003 0x20820000000 :=
  nodePacked 38 2 false
    [(0x7777b9b3ddddeeec, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x880000002020110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x1000, .force 4 55 (.force 2 3 (.force 42 63 (.force 46 34 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))),
    (0x8008440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20880000000 : Winning 30 0x200003 0x20880000000 :=
  nodePacked 38 2 false
    [(0x7777f0b35dddefec, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x880010022021010, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x80080c0400000000, .force 4 55 (.force 12 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21000002000 : Winning 30 0x200003 0x21000002000 :=
  nodePacked 51 2 false
    [(0x7f77b9abddddceec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080440022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21000008000 : Winning 30 0x200003 0x21000008000 :=
  nodePacked 51 2 false
    [(0x7100a000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xfff0eda1ffd07ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43)))))))),
    (0x4000000000, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21002000000 : Winning 30 0x200003 0x21002000000 :=
  nodePacked 9 2 false
    [(0x1100000001059dc, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))),
    (0x20, .force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 16 48 (.force 26 31 (.force 14 50 (.force 15 13 (.force 7 11 (.force 27 39 (.force 37 47 (.force 22 52 (.force 20 23 (.force 24 28 (.force 30 18 (.fork 60 40 45))))))))))))))))))))),
    (0x4008400, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 5 13 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x2000, .force 3 2 (.force 12 6 (.force 8 4 (.force 42 63 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))))),
    (0xfeeffdeff9cf0000, .force 3 2 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21008000000 : Winning 30 0x200003 0x21008000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 63 42 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))))),
    (0x30000000107f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xffcffdcff7cf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21020000000 : Winning 30 0x200003 0x21020000000 :=
  nodePacked 15 2 false
    [(0x7fde70ce5bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x4000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80218d2180010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_21080000000 : Winning 30 0x200003 0x21080000000 :=
  nodePacked 51 2 false
    [(0x7000a010d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff0fde17ed0eff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400021000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22000002000 : Winning 30 0x200003 0x22000002000 :=
  nodePacked 33 2 false
    [(0x51009000d000c, .force 42 63 (.force 17 49 (.force 25 29 (.force 51 34 (.force 8 59 (.fork 12 4 38)))))),
    (0xfff0ed90fdd0dff0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x20000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36)))))))))))),
    (0x2000000, .force 49 17 (.force 3 2 (.force 48 18 (.force 16 32 (.force 31 26 (.force 63 42 (.force 47 15 (.force 58 53 (.force 43 23 (.force 35 39 (.fork 51 19 50))))))))))),
    (0x8004400000000, .force 17 49 (.force 25 29 (.force 2 3 (.force 42 63 (.force 22 62 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200051_10004000400080,
     True.intro⟩

public theorem win_200003_22008000000 : Winning 30 0x200003 0x22008000000 :=
  nodePacked 33 2 false
    [(0x51009000d000c, .force 42 63 (.force 17 49 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))),
    (0xfff0ed90f7d0fff0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x20000, .force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 4 12 (.force 38 55 (.force 50 14 (.force 51 49 (.force 19 35 (.force 25 59 (.force 22 28 (.force 54 6 (.force 60 57 (.force 56 52 (.fork 20 23 40)))))))))))))))))))),
    (0x4400000000, .force 17 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 25 29 (.force 22 28 (.force 63 42 (.fork 23 20 43)))))))),
    (0x2000000000000, .force 3 2 (.force 48 18 (.force 32 16 (.force 42 63 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))))))),
    (0x8000000000000, .force 17 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 25 29 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.fork 8 9 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_22080000000 : Winning 30 0x200003 0x22080000000 :=
  nodePacked 17 2 false
    [(0x300090005200c, .force 42 63 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xfff4fdd07dd8dff0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x2000000, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 2 3 (.force 25 29 (.force 42 63 (.force 22 62 (.force 8 59 (.force 12 4 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))),
    (0x8000000000000, .force 29 25 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000b000,
     True.intro⟩

end TicTacToe.Qubic
