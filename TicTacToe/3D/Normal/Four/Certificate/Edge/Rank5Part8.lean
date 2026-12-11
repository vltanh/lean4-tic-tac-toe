module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200229_8020002001004 : Winning 28 0x200229 0x8020002001004 :=
  nodePacked 38 1 false
    [(0xfe77fdbff9df2102, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000000090, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x10000000400cc40, .force 37 53 (.force 39 36 (.force 55 4 (.force 23 7 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_1000000000000454 : Winning 28 0x200229 0x1000000000000454 :=
  nodePacked 14 1 false
    [(0x2002, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.fork 26 15 50)))))))),
    (0xcdd5df9b9ddd0980, .force 13 1 (.force 12 15 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x9000, .force 1 13 (.force 61 41 (.force 53 37 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x220a204462020000, .force 63 42 (.force 13 1 (.force 15 12 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))),
    (0x20002000000000, .force 13 1 (.force 12 15 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 35 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200309_24002001010 : Winning 28 0x200309 0x24002001010 :=
  nodePacked 51 1 false
    [(0x70007144e4006, .force 11 10 (.force 15 7 (.force 27 39 (.force 43 59 (.fork 63 23 42))))),
    (0xfff0fdb0e991ace0, .force 35 19 (.force 2 1 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_300208009_1022004010800,
     True.intro⟩

public theorem win_200309_24802000010 : Winning 28 0x200309 0x24802000010 :=
  nodePacked 44 1 false
    [(0x8000000000c06, .force 12 6 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0xfef7edb7f9dfa0a0, .force 10 11 (.force 2 1 (.fork 6 12 14))),
    (0x100000004004040, .force 1 2 (.force 5 13 (.fork 10 11 15)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040802a_842000200005,
     True.intro⟩

public theorem win_200309_124002000010 : Winning 28 0x200309 0x124002000010 :=
  nodePacked 35 1 false
    [(0x400006, .force 11 10 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 51 19 55))))),
    (0x14000000400bce0, .force 51 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0xfebfedb7f99f4000, .force 12 6 (.force 1 2 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200309_80024800000010 : Winning 28 0x200309 0x80024800000010 :=
  nodePacked 44 1 false
    [(0xc06, .force 12 6 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0xa020, .force 6 12 (.force 2 1 (.fork 10 11 14))),
    (0xff7fedb7ffdf50c0, .force 1 2 (.force 5 13 (.fork 10 11 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200309_80124000000010 : Winning 28 0x200309 0x80124000000010 :=
  nodePacked 35 1 false
    [(0xac26, .force 42 63 (.force 25 59 (.force 51 19 (.fork 17 29 34)))),
    (0xff7fedb7ffdf50c0, .force 1 2 (.force 5 13 (.fork 10 11 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040d_40004010022 : Winning 28 0x20040d 0x40004010022 :=
  nodePacked 51 4 false
    [(0xfff3bbbbd9dc8990, .force 17 34 (.force 6 14 (.force 25 29 (.fork 12 9 38)))),
    (0x4000000004040, .force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x404022001000, .force 35 19 (.force 34 17 (.force 18 50 (.force 14 6 (.fork 33 32 48))))),
    (0x400020000, .force 19 35 (.force 6 14 (.force 9 12 (.force 11 8 (.force 15 7 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20040100b_22400040084,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20040100b_4022000040084,
     True.intro⟩

public theorem win_20040d_40004010042 : Winning 28 0x20040d 0x40004010042 :=
  nodePacked 51 4 false
    [(0xfff0fbb0fbd0bbb0, .force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))),
    (0x7004700064000, .force 15 5 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 15 5 (.force 7 11 (.fork 39 23 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040d_40004011002 : Winning 28 0x20040d 0x40004011002 :=
  nodePacked 22 4 false
    [(0xeffff8fffb0eebf0, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 5 15 (.force 37 53 (.force 7 52 (.fork 6 4 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040d_40004014002 : Winning 28 0x20040d 0x40004014002 :=
  nodePacked 38 4 false
    [(0xa0a0, .force 4 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0xff7ffbbffbde0040, .force 4 55 (.force 8 12 (.force 11 9 (.fork 15 5 7)))),
    (0xb00, .force 5 15 (.force 37 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22)))))),
    (0x1000, .force 55 4 (.force 15 5 (.force 7 11 (.force 23 39 (.force 22 20 (.force 54 6 (.fork 52 37 53))))))),
    (0x80000000000000, .force 15 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_2022000080084,
     True.intro⟩

public theorem win_20040d_20002004008002 : Winning 28 0x20040d 0x20002004008002 :=
  nodePacked 48 4 false
    [(0xfde78df7b0f7bf0, .force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))),
    (0xf000850080d00000, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x20000000000, .force 6 14 (.force 12 9 (.force 4 8 (.force 36 24 (.force 20 52 (.force 22 23 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040d_21002000008002 : Winning 28 0x20040d 0x21002000008002 :=
  nodePacked 26 4 false
    [(0x7bdefbdffbdf7bf0, .fork 42 58 63),
    (0x40000000000, .force 31 16 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 25 51 (.force 27 24 (.force 23 19 (.fork 22 20 54))))))))),
    (0x400000000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 18 30 (.force 14 6 (.fork 50 34 38)))))),
    (0x8000000000000000, .force 58 42 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 54 22 (.force 50 62 (.force 34 18 (.fork 51 17 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200423_400044400008000 : Winning 28 0x200423 0x400044400008000 :=
  nodePacked 46 2 false
    [(0x59dc, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 41 61 (.force 37 53 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 7 52 (.force 4 6 (.fork 12 8 29))))))))),
    (0xfbffbbbbffdf0000, .force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200423_400444000008000 : Winning 28 0x200423 0x400444000008000 :=
  nodePacked 34 2 false
    [(0x6bdc, .force 37 53 (.force 41 61 (.force 17 51 (.fork 33 45 49)))),
    (0x1000, .force 13 9 (.force 37 53 (.force 17 51 (.fork 25 29 49)))),
    (0xfbffbbbbffdf0000, .force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200429_40000008a02 : Winning 28 0x200429 0x40000008a02 :=
  nodePacked 22 2 false
    [(0xeffff8ffff0f71d4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200429_40000008a04 : Winning 28 0x200429 0x40000008a04 :=
  nodePacked 22 1 false
    [(0xeffff8ffff0f71d2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200429_400040000008802 : Winning 28 0x200429 0x400040000008802 :=
  nodePacked 22 2 false
    [(0xebfff8ffff0f73d4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200429_400040000008804 : Winning 28 0x200429 0x400040000008804 :=
  nodePacked 22 1 false
    [(0xebfff8ffff0f73d2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200429_400040002008002 : Winning 28 0x200429 0x400040002008002 :=
  nodePacked 22 2 false
    [(0xe3fff8fffd0f7ad4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 37 53 (.force 52 7 (.force 60 41 (.force 48 56 (.force 16 32 (.force 26 31 (.fork 18 30 33))))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600249_200020004001804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600249_300020004001004,
     True.intro⟩

public theorem win_200429_400040002008004 : Winning 28 0x200429 0x400040002008004 :=
  nodePacked 22 1 false
    [(0xe3fff8fffd0f7ad2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600249_200020004001802,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600249_300020004001002,
     True.intro⟩

public theorem win_200429_400040002008100 : Winning 28 0x200429 0x400040002008100 :=
  nodePacked 59 1 false
    [(0xd00100009050d0, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))),
    (0x1200020000000200, .force 2 1 (.force 6 14 (.force 4 7 (.force 55 38 (.force 51 63 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))))))),
    (0xa10bf03ffd0f0800, .force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))),
    (0x400408c000002000, .force 2 1 (.force 6 14 (.force 12 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))),
    (0x400000, .force 2 1 (.force 6 14 (.force 12 9 (.force 4 7 (.force 55 38 (.force 51 63 (.force 53 37 (.force 52 54 (.force 34 17 (.force 50 18 (.force 36 20 (.fork 48 24 49)))))))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 51 (.force 38 4 (.fork 6 12 54)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_286018000_1000108240008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_286018000_1000101240008,
     True.intro⟩

public theorem win_200429_c00040002008000 : Winning 28 0x200429 0xc00040002008000 :=
  nodePacked 8 1 false
    [(0xf0fffbfffddf6086, .force 12 4 (.fork 9 6 11)),
    (0x1050, .force 1 2 (.fork 9 11 13)),
    (0xa00, .force 2 1 (.force 6 14 (.fork 4 7 12)))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200529_d00040002008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200529_e00040002008000,
     True.intro⟩

public theorem win_200509_2040002002020 : Winning 28 0x200509 0x2040002002020 :=
  nodePacked 37 1 false
    [(0xfffdfbdffddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1050, .force 1 2 (.force 11 9 (.force 41 61 (.force 22 60 (.fork 7 15 52))))),
    (0xa00, .force 1 2 (.force 4 12 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 7 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200509_b00040000000010 : Winning 28 0x200509 0xb00040000000010 :=
  nodePacked 58 1 false
    [(0xf0fffbffffdf7006, .force 15 5 (.fork 11 7 9)),
    (0x80a0, .force 2 1 (.force 6 14 (.fork 9 11 12))),
    (0xa40, .force 1 2 (.force 5 15 (.force 53 37 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 43 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200509_d00040000000010 : Winning 28 0x200509 0xd00040000000010 :=
  nodePacked 57 1 false
    [(0xf0fffbffffdf7046, .force 11 9 (.fork 15 5 7)),
    (0x80a0, .force 2 1 (.force 6 14 (.fork 9 11 12))),
    (0xa00, .force 1 2 (.force 5 15 (.force 53 37 (.fork 61 41 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200609_7000802 : Winning 28 0x200609 0x7000802 :=
  nodePacked 27 2 false
    [(0x76ff70ff705770d4, .force 15 5 (.force 63 42 (.force 23 43 (.fork 31 19 47)))),
    (0x8020, .force 6 12 (.force 63 42 (.force 23 43 (.force 19 31 (.force 22 20 (.force 35 51 (.force 38 54 (.fork 41 44 60)))))))),
    (0x88008c0080800100, .force 6 12 (.force 2 14 (.force 15 5 (.force 51 39 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))),
    (0x10000080000, .force 63 42 (.force 43 23 (.force 15 5 (.force 39 51 (.fork 47 31 35)))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400609_4000e000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400609_80000000e000104,
     True.intro⟩

public theorem win_200609_e000802 : Winning 28 0x200609 0xe000802 :=
  nodePacked 24 2 false
    [(0x72def1cff0df6094, .force 63 42 (.force 12 6 (.force 48 36 (.force 53 58 (.fork 5 15 37))))),
    (0x421003000000120, .force 6 12 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x40, .force 5 15 (.force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.force 36 12 (.force 40 44 (.force 60 20 (.fork 56 8 52))))))))),
    (0x8000040000008000, .force 12 6 (.force 8 4 (.force 48 36 (.force 16 32 (.force 20 28 (.fork 40 56 60))))))]
    [12, 41, 43, 56, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241441_44404018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241441_4044404010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241441_400044404010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241441_4000044404010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241441_4000000044404010,
     True.intro⟩

public theorem win_200609_20006000802 : Winning 28 0x200609 0x20006000802 :=
  nodePacked 56 2 false
    [(0x7adc50ccf0df4084, .force 12 6 (.force 8 4 (.force 5 15 (.force 63 42 (.force 53 37 (.force 48 58 (.fork 24 36 40))))))),
    (0x1050, .force 63 42 (.force 43 23 (.force 5 15 (.force 53 37 (.force 48 58 (.force 33 18 (.force 32 16 (.force 35 34 (.force 52 60 (.force 55 54 (.fork 51 19 59))))))))))),
    (0x20000000000020, .force 6 12 (.force 42 63 (.force 2 14 (.force 22 62 (.force 20 23 (.force 60 40 (.force 38 54 (.force 4 55 (.fork 52 36 48))))))))),
    (0x3a93300000100, .force 6 12 (.force 2 14 (.force 42 63 (.force 22 62 (.force 38 54 (.force 4 55 (.fork 5 7 15))))))),
    (0x8400000000002000, .force 12 6 (.force 5 15 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.fork 48 24 60)))))))),
    (0x8000, .force 63 42 (.force 12 6 (.force 8 4 (.force 24 40 (.force 43 23 (.force 48 36 (.force 18 33 (.force 58 53 (.force 59 57 (.force 51 55 (.force 19 35 (.fork 16 17 32))))))))))))]
    [24, 27, 42] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206091000_100000104000b,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206091000_100000104000d,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206091000_9000001040009,
     True.intro⟩

public theorem win_200609_2000002002022 : Winning 28 0x200609 0x2000002002022 :=
  nodePacked 37 2 false
    [(0xfffdffddfdddc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 32 47 (.force 48 16 (.fork 26 15 58))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_602200009_2002000022022,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_602200009_2002000022202,
     True.intro⟩

public theorem win_200609_100000006000802 : Winning 28 0x200609 0x100000006000802 :=
  nodePacked 41 2 false
    [(0x66fff0fff08ff1f4, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0x88000d0000100000, .force 5 15 (.force 37 53 (.force 6 12 (.force 7 4 (.fork 22 52 60))))),
    (0x1000000000400000, .force 12 6 (.force 4 8 (.force 42 63 (.force 38 55 (.force 34 46 (.force 35 44 (.fork 51 17 19)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408228_2000002222080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408228_2000022202080,
     True.intro⟩

public theorem win_200819_20200028002 : Winning 28 0x200819 0x20200028002 :=
  nodePacked 49 2 false
    [(0x7775d11d775577e4, .force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51)))),
    (0x88000c8088880000, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 13 (.fork 38 51 55)))))),
    (0x4000000000, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 48 50 (.force 53 58 (.force 12 8 (.force 6 9 (.fork 5 7 37))))))))),
    (0x8000000000000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0x80000000000000, .force 42 63 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 13 (.force 51 38 (.force 48 50 (.fork 32 16 47)))))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100484009_1040004000444,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100484009_401040000000444,
     True.intro⟩

public theorem win_200819_2020000028002 : Winning 28 0x200819 0x2020000028002 :=
  nodePacked 33 2 false
    [(0x7775f13d775577e4, .force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51)))),
    (0x8080080000, .force 55 38 (.force 63 42 (.force 43 23 (.fork 59 27 51)))),
    (0x88880c4008800000, .force 48 18 (.force 12 8 (.force 6 9 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200829_1011000000000600 : Winning 28 0x200829 0x1011000000000600 :=
  nodePacked 56 1 false
    [(0x2000000000004046, .force 15 7 (.force 63 42 (.force 31 47 (.fork 26 16 41)))),
    (0xceeefdfffbdfb190, .force 1 2 (.fork 41 26 61)),
    (0x20004000000, .force 7 15 (.force 37 53 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200829_1101000000000600 : Winning 28 0x200829 0x1101000000000600 :=
  nodePacked 52 1 false
    [(0xeecedfdfbf9f7156, .force 7 15 (.fork 37 22 53)),
    (0x8080, .force 2 1 (.force 63 42 (.force 23 43 (.force 20 22 (.force 4 36 (.force 55 38 (.fork 53 37 54))))))),
    (0x20202040400000, .force 15 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200891_111020004000000 : Winning 28 0x200891 0x111020004000000 :=
  nodePacked 60 1 false
    [(0xeeeefdfdfbdb7306, .force 15 3 (.fork 5 6 10)),
    (0x200040468, .force 55 38 (.force 23 39 (.fork 20 22 40)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2009c00008_100d002001000,
     True.intro⟩

public theorem win_200891_1110020004000000 : Winning 28 0x200891 0x1110020004000000 :=
  nodePacked 48 1 false
    [(0xeeeefdfffb9f7306, .force 5 6 (.fork 15 3 10)),
    (0x400060, .force 3 15 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8400, .force 5 6 (.force 53 37 (.fork 63 42 58)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100498008_8000842080000001,
     True.intro⟩

public theorem win_200909_20200020082 : Winning 28 0x200909 0x20200020082 :=
  nodePacked 49 2 false
    [(0xfffdddddffdde024, .force 9 10 (.fork 12 4 6)),
    (0x1050, .force 42 63 (.force 25 59 (.force 10 9 (.force 37 13 (.fork 5 15 53))))),
    (0x600, .force 63 42 (.force 43 23 (.force 59 27 (.force 4 12 (.fork 55 38 51)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_20aa00001_b000001020002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_20aa00001_e000001020002,
     True.intro⟩

public theorem win_200909_e0000008002 : Winning 28 0x200909 0xe0000008002 :=
  nodePacked 40 2 false
    [(0xfffff0ffffdf60a4, .force 12 4 (.fork 9 6 10)),
    (0x10, .force 24 56 (.force 9 10 (.force 20 60 (.force 16 28 (.force 48 32 (.fork 12 6 36)))))),
    (0x40, .force 24 56 (.force 9 10 (.force 20 60 (.force 16 28 (.force 48 32 (.fork 12 4 36)))))),
    (0x1600, .force 60 20 (.force 56 24 (.force 48 52 (.force 16 32 (.force 26 31 (.force 18 33 (.force 17 19 (.force 25 29 (.force 34 51 (.force 50 2 (.force 14 38 (.force 30 22 (.force 62 46 (.force 63 61 (.fork 58 53 54)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200909_2020000020082 : Winning 28 0x200909 0x2020000020082 :=
  nodePacked 33 2 false
    [(0xfffdfdfdffdde024, .force 9 10 (.fork 12 4 6)),
    (0x1650, .force 63 42 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200909_b00020000000010 : Winning 28 0x200909 0xb00020000000010 :=
  nodePacked 58 1 false
    [(0xf0fffdfffddf7006, .force 15 7 (.fork 10 5 9)),
    (0x460, .force 63 42 (.force 48 53 (.force 16 32 (.force 26 31 (.fork 15 7 37))))),
    (0x2008080, .force 9 10 (.force 1 2 (.force 5 13 (.force 63 42 (.fork 53 37 48)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_105508000_1000111018000000,
     True.intro⟩

public theorem win_200909_d00020000000010 : Winning 28 0x200909 0xd00020000000010 :=
  nodePacked 57 1 false
    [(0xf0fffdffffdf7046, .force 10 9 (.fork 15 5 7)),
    (0x80a0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 9 10 (.force 6 12 (.fork 54 38 51)))))))),
    (0x600, .force 15 7 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a09_a0000000122 : Winning 28 0x200a09 0xa0000000122 :=
  nodePacked 40 2 false
    [(0xed26e40fee0f6404, .force 20 60 (.force 22 23 (.force 6 12 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 15 37))))))),
    (0x90, .force 6 12 (.force 20 60 (.force 22 23 (.force 42 63 (.force 62 2 (.force 54 38 (.force 58 50 (.force 26 10 (.force 16 31 (.force 18 30 (.fork 48 32 33))))))))))),
    (0x40, .force 7 15 (.force 20 60 (.force 23 22 (.force 63 42 (.force 55 39 (.force 38 4 (.force 51 59 (.force 25 12 (.fork 17 29 34))))))))),
    (0x258105011001000, .force 15 7 (.force 20 60 (.force 22 23 (.force 63 42 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0x8100a000808000, .force 12 6 (.force 60 20 (.force 28 44 (.force 63 42 (.force 62 61 (.force 29 46 (.force 25 17 (.force 19 22 (.fork 51 35 38))))))))),
    (0x1000000000500000, .force 12 6 (.force 7 15 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.force 39 23 (.force 36 37 (.force 32 44 (.fork 48 16 24)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a09_e0000000022 : Winning 28 0x200a09 0xe0000000022 :=
  nodePacked 40 2 false
    [(0xfffff0ffffdfe004, .force 12 6 (.fork 8 4 10)),
    (0x10, .force 20 60 (.force 22 23 (.force 8 10 (.force 24 56 (.force 16 28 (.force 48 32 (.fork 12 6 36))))))),
    (0x40, .force 20 60 (.force 22 23 (.force 8 10 (.force 24 56 (.force 16 28 (.force 48 32 (.fork 12 4 36))))))),
    (0x80, .force 20 60 (.force 22 23 (.force 8 10 (.force 24 56 (.force 16 28 (.force 48 32 (.fork 12 4 6))))))),
    (0x500, .force 20 60 (.force 22 23 (.force 7 15 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 12 54))))))),
    (0x1000, .force 60 20 (.force 8 10 (.force 56 24 (.force 48 52 (.force 16 32 (.force 26 31 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1008000002000024 : Winning 28 0x20100b 0x1008000002000024 :=
  nodePacked 57 4 false
    [(0x8c0080000d00110, .force 6 9 (.force 61 41 (.force 49 53 (.force 33 17 (.force 48 18 (.force 16 32 (.force 26 31 (.force 15 37 (.force 13 14 (.force 29 45 (.fork 63 42 46))))))))))),
    (0x4000000240, .force 4 8 (.force 61 41 (.force 49 53 (.force 33 17 (.force 48 18 (.force 36 24 (.force 20 52 (.force 23 22 (.fork 63 42 43))))))))),
    (0x6507f3bffd0fe080, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0x30000000000c00, .force 6 9 (.force 63 42 (.force 29 46 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 4 8 55))))))),
    (0x8000040000000000, .force 6 9 (.force 61 41 (.force 49 53 (.force 33 17 (.force 48 18 (.force 24 36 (.force 16 32 (.force 20 28 (.force 22 23 (.force 38 54 (.fork 4 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1048000002000004 : Winning 28 0x20100b 0x1048000002000004 :=
  nodePacked 57 4 false
    [(0x40004009d0, .force 61 41 (.force 53 49 (.force 5 37 (.force 13 9 (.fork 15 10 14))))),
    (0xa620, .force 61 41 (.force 49 53 (.force 63 42 (.force 29 46 (.force 33 17 (.force 48 18 (.force 24 36 (.force 16 32 (.force 28 20 (.fork 31 26 30)))))))))),
    (0xedb7ffbffd9f4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_1208000002000004 : Winning 28 0x20100b 0x1208000002000004 :=
  nodePacked 54 4 false
    [(0xedb0, .force 6 9 (.force 41 61 (.force 22 38 (.force 23 20 (.fork 63 42 43))))),
    (0x240, .force 41 61 (.force 4 8 (.force 55 38 (.force 53 52 (.force 37 5 (.force 33 45 (.force 48 18 (.fork 63 42 58)))))))),
    (0xedb7fffffddf0000, .force 9 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100b_2008000002000044 : Winning 28 0x20100b 0x2008000002000044 :=
  nodePacked 15 4 false
    [(0x80000000000090, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x1421002184010020, .force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38))))),
    (0x356fbde79de6b00, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x4000000000000400, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x8800040000000000, .force 5 10 (.force 14 13 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100d_c00222 : Winning 28 0x20100d 0xc00222 :=
  nodePacked 13 4 false
    [(0x80004000000110, .force 15 14 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 49 (.fork 29 17 46))))))),
    (0x7f75bbb9dd1dccc0, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0xa400622020000, .force 14 15 (.force 4 8 (.force 10 6 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x8000040000000000, .force 4 8 (.force 14 15 (.force 38 55 (.force 50 26 (.force 18 34 (.force 48 33 (.fork 51 25 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100d_8044000000012 : Winning 28 0x20100d 0x8044000000012 :=
  nodePacked 48 5 false
    [(0x8400e660, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0xfff63b9a7bde0980, .force 6 9 (.force 16 32 (.force 26 31 (.force 10 14 (.fork 15 5 37))))),
    (0x100000000, .force 6 9 (.force 33 18 (.force 10 14 (.force 5 15 (.force 37 53 (.force 41 45 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.force 16 31 (.fork 28 24 44)))))))))))),
    (0x2000000000, .force 6 9 (.force 36 24 (.force 18 33 (.force 32 16 (.force 14 10 (.force 40 44 (.force 20 60 (.force 23 22 (.force 63 43 (.force 50 34 (.force 46 29 (.force 62 30 (.fork 58 53 54))))))))))))),
    (0x800000000000, .force 6 9 (.force 33 18 (.force 10 14 (.force 5 15 (.force 37 53 (.force 41 45 (.force 60 22 (.force 20 40 (.force 56 52 (.force 26 11 (.fork 16 31 32)))))))))))]
    [16, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00001_8000000004128020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00001_8000000084108020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00001_8000800004108020,
     True.intro⟩

public theorem win_20100d_8000000004010012 : Winning 28 0x20100d 0x8000000004010012 :=
  nodePacked 22 5 false
    [(0x6ffffcfffb0eefe0, .force 20 23 (.fork 60 40 41)),
    (0x30000900000, .force 6 9 (.force 38 54 (.force 42 62 (.force 34 46 (.fork 51 17 25))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 34 17 (.fork 42 46 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100d_8008004000000012 : Winning 28 0x20100d 0x8008004000000012 :=
  nodePacked 48 5 false
    [(0x8400e660, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0x7776ff9e7bde0980, .force 16 32 (.force 6 9 (.force 10 14 (.force 26 31 (.fork 15 5 37))))),
    (0x100010000, .force 6 9 (.force 33 18 (.force 10 14 (.force 5 15 (.force 37 53 (.force 41 45 (.force 60 22 (.force 56 52 (.force 26 11 (.force 42 58 (.fork 40 20 43))))))))))),
    (0x2000000000, .force 6 9 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 26 31 (.fork 24 27 36)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00001_40004108420,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2002e00001_8444000120000,
     True.intro⟩

public theorem win_201029_2004018002 : Winning 28 0x201029 0x2004018002 :=
  nodePacked 48 2 false
    [(0xfffeffdffbde6c04, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 23 43 (.fork 22 20 60))))))),
    (0x2c0, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_2404008002 : Winning 28 0x201029 0x2404008002 :=
  nodePacked 48 2 false
    [(0xfffeffdbfbdf6c04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_2804008010 : Winning 28 0x201029 0x2804008010 :=
  nodePacked 48 1 false
    [(0x2246, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0xfffeffd7fbdf4d80, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_7000000402 : Winning 28 0x201029 0x7000000402 :=
  nodePacked 39 2 false
    [(0xffffff0fffdfe004, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 63 42 (.force 43 23 (.force 47 35 (.force 15 31 (.force 14 13 (.force 27 51 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_e000000402 : Winning 28 0x201029 0xe000000402 :=
  nodePacked 36 2 false
    [(0xffffff0fffdfe004, .force 4 8 (.fork 6 7 9)),
    (0xbd0, .force 42 63 (.force 48 24 (.force 32 16 (.force 40 44 (.force 41 43 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_44000008012 : Winning 28 0x201029 0x44000008012 :=
  nodePacked 63 2 false
    [(0x6da790ab9d0d6d84, .force 23 43 (.force 22 20 (.force 9 6 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))),
    (0x1250290040d00240, .force 53 37 (.force 48 58 (.force 32 16 (.force 33 18 (.force 29 46 (.force 34 35 (.fork 17 25 51))))))),
    (0x8000022020000, .force 23 43 (.force 20 22 (.force 53 37 (.force 48 58 (.force 40 60 (.force 32 16 (.fork 36 24 44))))))),
    (0x400000000, .force 46 29 (.force 23 43 (.force 22 20 (.force 53 37 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x1000000000, .force 23 43 (.force 9 6 (.force 37 53 (.force 22 20 (.force 52 7 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x20000000000, .force 6 9 (.force 53 37 (.force 48 58 (.force 46 29 (.force 43 23 (.force 32 16 (.force 36 24 (.force 44 40 (.force 47 45 (.force 33 18 (.fork 35 34 39)))))))))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2086408000_b000048200000,
     True.intro⟩

public theorem win_201029_10000000004c4 : Winning 28 0x201029 0x10000000004c4 :=
  nodePacked 14 1 false
    [(0x7356fbbbddddaa02, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0xca8004400020010, .force 13 15 (.force 1 9 (.force 61 41 (.force 29 45 (.fork 63 42 46))))),
    (0x40000000100, .force 13 15 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))),
    (0x2000000, .force 13 15 (.force 1 9 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x8000000020000000, .force 13 15 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1000000008444 : Winning 28 0x201029 0x1000000008444 :=
  nodePacked 14 1 false
    [(0xbfeb0df0b0f2b92, .force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 62 30 (.fork 60 41 61)))))),
    (0x70000b00f4d00000, .force 37 53 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x8400400000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 35 19 (.force 41 44 (.force 1 61 (.force 33 49 (.fork 37 45 53)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201829_1002000008700,
     True.intro⟩

public theorem win_201029_1000000008b00 : Winning 28 0x201029 0x1000000008b00 :=
  nodePacked 10 1 false
    [(0x7000030004400006, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.force 55 4 (.fork 23 7 43)))))))),
    (0xffef0dffb8f60d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000100000, .force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201429_1002000008b00,
     True.intro⟩

public theorem win_201029_1000000020700 : Winning 28 0x201029 0x1000000020700 :=
  nodePacked 11 1 false
    [(0x3420030000100002, .force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))),
    (0xc0000004044, .force 7 15 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0x4bdef0ffff8da090, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x400000, .force 7 15 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x8000000000000000, .force 1 2 (.force 7 15 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 6 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1000000800444 : Winning 28 0x201029 0x1000000800444 :=
  nodePacked 14 1 false
    [(0x7356fbbbdd5daa82, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x880004400000110, .force 37 53 (.force 13 15 (.force 25 49 (.force 29 17 (.fork 63 42 46))))),
    (0x8428000020020000, .force 13 15 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x40002000000, .force 15 13 (.force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.force 28 44 (.force 30 45 (.force 26 18 (.fork 31 16 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1000400000700 : Winning 28 0x201029 0x1000400000700 :=
  nodePacked 11 1 false
    [(0x6a0efcdbff0f6056, .force 7 15 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0x1d0002000808080, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x1020000000500000, .force 7 15 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x8400030000000000, .force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
