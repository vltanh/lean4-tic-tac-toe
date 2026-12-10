module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200201009_8020008008002 : Winning 28 0x200201009 0x8020008008002 :=
  nodePacked 39 2 false
    [(0x7ff6717077526ff4, .force 63 42 (.force 43 23 (.force 48 18 (.force 35 47 (.fork 32 16 34))))),
    (0x80018c0d808d0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 38 36 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201009_8028000008002 : Winning 28 0x200201009 0x8028000008002 :=
  nodePacked 27 2 false
    [(0xfff6ec0c70da6ff4, .force 48 18 (.force 16 32 (.force 24 36 (.fork 26 25 31)))),
    (0x1117187050000, .force 8 4 (.force 63 42 (.force 43 23 (.force 11 59 (.fork 9 6 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201009_8070000000002 : Winning 28 0x200201009 0x8070000000002 :=
  nodePacked 43 2 false
    [(0x6537f0bdfd0fcc84, .force 23 63 (.force 6 9 (.force 22 20 (.force 38 54 (.fork 4 8 55))))),
    (0x1240004002002370, .force 23 63 (.force 20 22 (.force 48 18 (.force 24 36 (.fork 16 28 32))))),
    (0x8880000000d00000, .force 9 6 (.force 8 4 (.force 11 10 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201009_80e0000000002 : Winning 28 0x200201009 0x80e0000000002 :=
  nodePacked 40 2 false
    [(0xfff6e0ecfedaeff4, .force 48 18 (.force 36 24 (.fork 32 16 44))),
    (0x1101101050000, .force 4 8 (.force 6 9 (.force 20 60 (.force 22 23 (.fork 38 54 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208003_1000000070008 : Winning 28 0x200208003 0x1000000070008 :=
  nodePacked 19 2 false
    [(0xdfdeddddffd07bd4, .force 5 10 (.force 41 61 (.fork 37 45 53))),
    (0x20002000000420, .force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x2000220000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208003_10000000e0008 : Winning 28 0x200208003 0x10000000e0008 :=
  nodePacked 16 2 false
    [(0x7ff67bf57bd07ff4, .force 63 42 (.fork 31 26 47)),
    (0x8000840084000000, .force 5 10 (.force 41 61 (.fork 37 45 53)))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200218003_10008000e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200218003_90000000e0008,
     True.intro⟩

public theorem win_200208009_20000070002 : Winning 28 0x200208009 0x20000070002 :=
  nodePacked 19 2 false
    [(0x7fff70dc77507ff4, .force 63 42 (.force 31 47 (.fork 23 27 43))),
    (0x80008d2188800000, .force 5 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 51 35 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_200000d0002 : Winning 28 0x200208009 0x200000d0002 :=
  nodePacked 17 2 false
    [(0x7ff7707077507ff4, .force 34 51 (.force 35 32 (.force 63 42 (.force 47 31 (.fork 43 23 39))))),
    (0x80088d8d88800000, .force 5 10 (.force 7 11 (.force 4 6 (.force 25 29 (.force 37 53 (.force 13 49 (.fork 12 8 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_200000e0002 : Winning 28 0x200208009 0x200000e0002 :=
  nodePacked 16 2 false
    [(0xffdefddcfbd07bd4, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 63 42 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_20400040006 : Winning 28 0x200208009 0x20400040006 :=
  nodePacked 50 4 false
    [(0x7bfaf9d87bda59d0, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002104012620, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x8000040080000000, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_24800040002 : Winning 28 0x200208009 0x24800040002 :=
  nodePacked 44 2 false
    [(0x7bde6114fbda7bd4, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x42100a104010000, .force 11 7 (.force 10 5 (.force 9 8 (.force 63 42 (.force 47 31 (.force 46 45 (.fork 12 6 29))))))),
    (0x80008c0000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_124000040002 : Winning 28 0x200208009 0x124000040002 :=
  nodePacked 35 2 false
    [(0xfff7edb0ffd07ff4, .force 51 19 (.fork 34 17 32)),
    (0x80005000b0000, .force 7 11 (.force 5 10 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_1000005021000 : Winning 28 0x200208009 0x1000005021000 :=
  nodePacked 36 1 false
    [(0x3000222040400006, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0xcffeddcdb09d6ff0, .force 1 2 (.force 41 61 (.force 45 37 (.fork 60 22 30))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1200208009_1000007021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1200208009_100000d021000,
     True.intro⟩

public theorem win_200208009_1001004021000 : Winning 28 0x200208009 0x1001004021000 :=
  nodePacked 24 1 false
    [(0x2000222000000006, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))),
    (0xdfdeddcddadd4bd0, .force 1 2 (.force 41 61 (.force 37 45 (.fork 5 10 53)))),
    (0x20000020002420, .force 1 2 (.force 41 61 (.force 45 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_1020000002022 : Winning 28 0x200208009 0x1020000002022 :=
  nodePacked 9 2 false
    [(0xfffefdfdffdf4004, .force 11 7 (.force 8 10 (.fork 12 4 6))),
    (0x1d50, .force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 51 17 19)))))),
    (0x80, .force 63 42 (.force 12 6 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_4020000040006 : Winning 28 0x200208009 0x4020000040006 :=
  nodePacked 34 4 false
    [(0xfff3fdf0ffd17ff0, .force 35 32 (.fork 51 17 19)),
    (0x80009000a0000, .force 5 10 (.force 7 11 (.force 42 63 (.force 38 46 (.fork 4 6 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_4020400040002 : Winning 28 0x200208009 0x4020400040002 :=
  nodePacked 2 4 false
    [(0x5bd0, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xfffbfdf9ffdb2000, .force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_8020400040004 : Winning 28 0x200208009 0x8020400040004 :=
  nodePacked 50 1 false
    [(0x7372f9d87bda7bd2, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x80000000000420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x8c01040180010000, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x4000000, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 62 54 (.force 61 60 (.force 57 49 (.force 47 31 (.force 11 7 (.force 43 23 (.fork 59 27 56))))))))))),
    (0x2000000000, .force 10 5 (.force 11 7 (.force 8 9 (.force 4 12 (.force 38 55 (.force 26 14 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_b020000000002 : Winning 28 0x200208009 0xb020000000002 :=
  nodePacked 50 2 false
    [(0x4800f0ddfb0f7054, .force 63 42 (.force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.fork 23 20 43)))))),
    (0x3670000000500720, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 38 14 (.force 55 4 (.fork 23 39 43))))))),
    (0x180000000800880, .force 63 42 (.force 31 47 (.force 26 16 (.force 14 38 (.force 10 5 (.force 6 2 (.fork 12 9 13))))))),
    (0x2004000000, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 34 18 (.force 42 63 (.force 22 62 (.fork 38 46 54))))))))),
    (0x80000d0000000000, .force 7 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_b020000000080 : Winning 28 0x200208009 0xb020000000080 :=
  nodePacked 50 1 false
    [(0x6, .force 63 42 (.force 31 47 (.force 26 16 (.force 14 38 (.force 12 13 (.force 46 29 (.force 30 62 (.force 22 18 (.fork 23 20 43))))))))),
    (0x5fc0000004400c70, .force 63 42 (.force 2 1 (.force 34 18 (.force 35 32 (.force 47 31 (.fork 43 23 39)))))),
    (0x2030f9fdfb9f7300, .force 10 5 (.force 42 63 (.force 58 26 (.force 62 54 (.fork 2 1 22))))),
    (0x8000000000000000, .force 5 10 (.force 53 37 (.force 1 2 (.force 13 9 (.force 14 12 (.force 38 26 (.force 55 4 (.force 54 52 (.force 22 6 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 62 46 58)))))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2081600008_900000000e000020,
     True.intro⟩

public theorem win_200208009_c020000040004 : Winning 28 0x200208009 0xc020000040004 :=
  nodePacked 34 1 false
    [(0x3ff071707f1b7ff2, .force 63 42 (.force 43 23 (.force 35 32 (.fork 47 31 39)))),
    (0xc0008c8080c00000, .force 5 10 (.force 32 35 (.force 37 53 (.fork 48 16 26)))),
    (0x900000000, .force 5 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600208009_d020000040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600208009_e020000040004,
     True.intro⟩

public theorem win_200208009_d020000000002 : Winning 28 0x200208009 0xd020000000002 :=
  nodePacked 49 2 false
    [(0x1c000c000404bd4, .force 5 10 (.force 37 53 (.force 25 13 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))))),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 31 47 (.force 26 16 (.force 25 24 (.force 29 17 (.force 12 46 (.fork 13 14 37)))))))))),
    (0x5d0c02801000, .force 5 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 37 53 (.force 36 39 (.fork 52 20 22))))))),
    (0x7a30a031f91f2000, .force 63 42 (.force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 39 43)))))),
    (0x8400000000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [26] (by decide +kernel)
    ⟨moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000708202_1200020002800021),
     True.intro⟩

public theorem win_200208009_d020000000080 : Winning 28 0x200208009 0xd020000000080 :=
  nodePacked 49 1 false
    [(0x20006, .force 5 10 (.force 37 53 (.force 25 13 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))))),
    (0xfff0fdfdffdd7f70, .fork 1 2 17)]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_2000000004440002 : Winning 28 0x200208009 0x2000000004440002 :=
  nodePacked 30 2 false
    [(0xc9ddd9ddbb9b7bd4, .force 5 10 (.force 37 53 (.fork 45 41 60))),
    (0x1020222000000020, .force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 51 17 19)))))),
    (0x400, .force 11 7 (.force 42 63 (.force 60 45 (.force 40 20 (.force 43 41 (.force 27 59 (.force 51 39 (.force 34 17 (.fork 35 19 32))))))))),
    (0x602040000000000, .force 45 60 (.force 37 41 (.fork 5 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208009_2000000040440002 : Winning 28 0x200208009 0x2000000040440002 :=
  nodePacked 26 2 false
    [(0xdfdeffddbb9b7bd4, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 63 42 (.fork 31 16 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208081_1000222000000008 : Winning 28 0x200208081 0x1000222000000008 :=
  nodePacked 22 1 false
    [(0xef7fdd0dff0f7b06, .force 5 10 (.force 23 20 (.force 55 39 (.fork 4 6 38)))),
    (0x5000000470, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47))))),
    (0x80008000900000, .force 63 42 (.force 5 10 (.force 4 6 (.force 12 8 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000000021 : Winning 28 0x200208408 0x222000000021 :=
  nodePacked 51 1 false
    [(0x76775555f3577356, .force 7 11 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x8980000000000880, .force 19 35 (.force 27 39 (.force 18 48 (.force 16 17 (.fork 31 23 26))))),
    (0x88880c880000, .force 11 7 (.force 9 8 (.force 48 18 (.force 49 50 (.force 17 1 (.force 25 29 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000000024 : Winning 28 0x200208408 0x222000000024 :=
  nodePacked 63 0 false
    [(0x425040404040001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bdad9d9fbdb7bd2, .force 48 18 (.force 58 53 (.fork 42 0 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000000030 : Winning 28 0x200208408 0x222000000030 :=
  nodePacked 6 0 false
    [(0xffefddddff9f6007, .force 11 7 (.fork 9 8 12)),
    (0x10000000401b80, .force 2 14 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.fork 0 1 17))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000000060 : Winning 28 0x200208408 0x222000000060 :=
  nodePacked 42 0 false
    [(0x10011, .force 7 11 (.force 26 58 (.force 18 48 (.force 22 30 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.fork 25 24 28))))))))),
    (0x7bff59dd7bde7b06, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400800084000000, .force 48 18 (.force 0 63 (.force 1 2 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))),
    (0x8000000000000000, .force 26 58 (.force 16 31 (.force 48 18 (.force 0 32 (.force 1 2 (.force 17 49 (.force 25 29 (.force 8 59 (.fork 11 7 9)))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800409_700222,
     True.intro⟩

public theorem win_200208408_2220000000a0 : Winning 28 0x200208408 0x2220000000a0 :=
  nodePacked 42 0 false
    [(0x800080010001, .force 18 48 (.force 26 58 (.force 22 30 (.force 2 62 (.force 50 34 (.fork 14 6 38)))))),
    (0x7bef59dd7b9e7b06, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400000004000000, .force 48 18 (.force 0 63 (.force 1 2 (.force 32 16 (.force 17 49 (.fork 34 35 51)))))),
    (0x8000000000000000, .force 26 58 (.force 16 31 (.force 48 18 (.force 0 32 (.force 1 2 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39)))))))))]
    [4, 6, 22, 52] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800409_702022,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800409_700222,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800409_20000700022,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800409_2000000000700022,
     True.intro⟩

public theorem win_200208408_222000000120 : Winning 28 0x200208408 0x222000000120 :=
  nodePacked 63 0 false
    [(0x421040004040001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bded9ddfbdb7ad6, .force 48 18 (.force 58 53 (.fork 42 0 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000000220 : Winning 28 0x200208408 0x222000000220 :=
  nodePacked 13 0 false
    [(0x100000013, .force 7 11 (.force 14 12 (.force 2 6 (.force 18 48 (.force 50 34 (.force 26 38 (.force 22 30 (.fork 42 58 62)))))))),
    (0x79fe59dc79da0900, .force 48 18 (.force 14 12 (.force 2 6 (.force 0 1 (.force 16 32 (.force 26 31 (.fork 42 58 63))))))),
    (0x8400840084010000, .force 14 12 (.force 2 6 (.force 0 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))))),
    (0x1000000040000, .force 14 12 (.force 2 6 (.force 0 1 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 51 17 19)))))))))]
    [2, 6, 7, 12, 14, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_222000000224,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_222000000260,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_2220000002a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_222000001220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_222000004220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_222002000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020a408_200222000000220,
     True.intro⟩

public theorem win_200208408_222000000820 : Winning 28 0x200208408 0x222000000820 :=
  nodePacked 26 0 false
    [(0x8400040000000001, .force 16 31 (.force 18 48 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))),
    (0x7bff59dd7bde73d6, .force 31 16 (.force 42 58 (.fork 63 0 47))),
    (0x800080010000, .force 18 48 (.force 22 30 (.force 23 20 (.force 42 58 (.fork 63 0 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000001020 : Winning 28 0x200208408 0x222000001020 :=
  nodePacked 63 0 false
    [(0x421040004040001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bded9ddfbdb6bd6, .force 48 18 (.force 58 53 (.fork 42 0 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000004020 : Winning 28 0x200208408 0x222000004020 :=
  nodePacked 63 0 false
    [(0x421040004040001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bded9ddfbdb3bd6, .force 42 0 (.force 48 18 (.fork 58 26 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208408_222000400020 : Winning 28 0x200208408 0x222000400020 :=
  nodePacked 42 0 false
    [(0x10000000000001, .force 7 11 (.force 26 58 (.force 18 48 (.force 16 31 (.force 19 17 (.force 35 51 (.force 34 32 (.force 38 46 (.fork 50 2 14))))))))),
    (0x7bef59dd7b9e7b56, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400800084010000, .force 0 63 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x8000000000000000, .force 26 58 (.force 16 31 (.force 48 18 (.force 0 32 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800409_20000700022,
     True.intro⟩

public theorem win_200208408_10222000000020 : Winning 28 0x200208408 0x10222000000020 :=
  nodePacked 22 0 false
    [(0xc000040000005bd7, .force 20 23 (.force 18 48 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))))),
    (0x3fefd9ddff9f2000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020a001_b000000020002 : Winning 28 0x20020a001 0xb000000020002 :=
  nodePacked 50 2 false
    [(0x7ff07b9c7bd00ffc, .force 63 42 (.force 31 47 (.force 26 16 (.fork 14 12 38)))),
    (0x4004005000, .force 5 10 (.force 37 53 (.force 45 41 (.force 61 29 (.force 60 30 (.fork 63 42 62)))))),
    (0x8021800d0000, .force 14 12 (.force 10 5 (.force 42 63 (.fork 26 38 58)))),
    (0x8000040000000000, .force 14 12 (.force 38 26 (.force 10 5 (.force 6 2 (.force 22 54 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020a001_e000000020002 : Winning 28 0x20020a001 0xe000000020002 :=
  nodePacked 48 2 false
    [(0xffd0ffddfbdd5bdc, .force 5 10 (.fork 37 26 53)),
    (0x20002004000420, .force 3 18 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 16 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401009_1020004028000 : Winning 28 0x200401009 0x1020004028000 :=
  nodePacked 37 1 false
    [(0xeeeefdddfbbd6406, .force 4 8 (.force 7 52 (.fork 6 5 9))),
    (0x1010000000000190, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 53 (.force 23 20 (.fork 63 42 43)))))),
    (0x260, .force 2 1 (.force 4 8 (.force 52 7 (.force 20 36 (.force 42 62 (.fork 21 23 63))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002281008_1208020000410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002281008_1048020000410000,
     True.intro⟩

public theorem win_200401009_1022000028000 : Winning 28 0x200401009 0x1022000028000 :=
  nodePacked 26 1 false
    [(0x6400000000206426, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 24 16 27))))))),
    (0x99fef9ddf99d0990, .force 2 1 (.force 6 9 (.force 10 14 (.fork 42 58 62)))),
    (0x200040002000240, .force 2 1 (.force 4 8 (.force 18 30 (.force 50 34 (.force 38 14 (.force 21 55 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 60 40 44))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200404009_4004004040004 : Winning 28 0x200404009 0x4004004040004 :=
  nodePacked 34 1 false
    [(0xfff3ffb0fbb1bff2, .force 35 32 (.fork 51 17 19)),
    (0x80009000a0000, .force 41 60 (.force 37 45 (.force 7 52 (.force 15 11 (.force 5 10 (.force 4 6 (.fork 12 8 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408009_24800040040 : Winning 28 0x200408009 0x24800040040 :=
  nodePacked 44 1 false
    [(0x6, .force 10 5 (.force 7 11 (.force 37 52 (.force 26 48 (.force 42 58 (.force 47 32 (.fork 63 21 31))))))),
    (0x2acee995fbbb7310, .force 10 5 (.force 7 11 (.force 37 52 (.force 26 48 (.force 42 58 (.fork 2 1 62)))))),
    (0x110002004000ca0, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 60 40 (.force 28 12 (.force 25 19 (.force 30 45 (.fork 29 17 31))))))))),
    (0xd421040000000000, .force 1 2 (.force 7 11 (.force 37 52 (.force 49 17 (.force 13 25 (.fork 5 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408009_124000040040 : Winning 28 0x200408009 0x124000040040 :=
  nodePacked 35 1 false
    [(0xfff7edb0ffb07fb6, .force 51 19 (.fork 34 17 32)),
    (0x80005000b0000, .force 7 11 (.force 5 10 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408028_222000000081 : Winning 28 0x200408028 0x222000000081 :=
  nodePacked 12 1 false
    [(0x202, .force 18 48 (.force 26 30 (.force 14 13 (.force 50 38 (.force 2 34 (.force 42 62 (.fork 10 6 58))))))),
    (0xffffddddffbf0d14, .force 9 6 (.fork 13 1 14)),
    (0x40, .force 48 18 (.force 13 14 (.force 1 9 (.force 49 17 (.force 51 50 (.force 19 35 (.fork 25 28 38))))))),
    (0x6000, .force 6 9 (.force 18 48 (.force 26 30 (.force 38 54 (.force 25 51 (.force 19 28 (.force 27 24 (.force 31 23 (.fork 16 17 21)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408028_222000000084 : Winning 28 0x200408028 0x222000000084 :=
  nodePacked 51 0 false
    [(0x400020401, .force 18 48 (.force 26 30 (.force 19 35 (.force 25 28 (.fork 27 24 39))))),
    (0xfff759d0ffb57b52, .force 35 19 (.force 34 32 (.fork 0 10 17))),
    (0x840900080000, .force 0 10 (.force 17 34 (.force 49 1 (.fork 48 18 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408028_222000040080 : Winning 28 0x200408028 0x222000040080 :=
  nodePacked 12 0 false
    [(0xffffddddffbb0d15, .force 9 6 (.fork 13 1 14)),
    (0x2, .force 10 0 (.force 6 9 (.fork 14 2 13))),
    (0x6240, .force 0 10 (.force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408048_a000000020003 : Winning 28 0x200408048 0xa000000020003 :=
  nodePacked 34 2 false
    [(0xffe4ffd9fbb07734, .force 48 18 (.force 7 11 (.fork 37 26 52))),
    (0x100020040d0880, .force 38 54 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 12 9 13)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c28008_9000d00000001,
     True.intro⟩

public theorem win_200408048_a000400020002 : Winning 28 0x200408048 0xa000400020002 :=
  nodePacked 0 2 false
    [(0xfff0fff9ffbd7304, .force 5 10 (.fork 7 4 11)),
    (0xcb0, .force 41 60 (.force 37 45 (.fork 48 18 26)))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200408049_b000400020002,
     moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2084600011_1b890000),
     True.intro⟩

public theorem win_200408048_b000000020002 : Winning 28 0x200408048 0xb000000020002 :=
  nodePacked 50 0 false
    [(0xeee0ddd9ffbd7734, .force 7 11 (.force 37 52 (.fork 41 45 60))),
    (0x1110222000000880, .force 54 38 (.force 12 9 (.force 62 58 (.force 2 42 (.fork 14 10 13)))))]
    [0, 34] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c18008_9000d00000001,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c18008_1000d00020001,
     True.intro⟩

public theorem win_200501001_1000000040888 : Winning 28 0x200501001 0x1000000040888 :=
  nodePacked 15 1 false
    [(0x6f5ed45dbf0b6056, .force 5 10 (.force 21 23 (.force 60 40 (.force 45 30 (.fork 37 41 53))))),
    (0x10202b2000000720, .force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))))),
    (0x8080008000a00000, .force 4 8 (.force 10 5 (.force 14 13 (.force 2 6 (.force 60 40 (.force 30 45 (.fork 62 42 46))))))),
    (0x40000000, .force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200501001_1000000048088 : Winning 28 0x200501001 0x1000000048088 :=
  nodePacked 11 1 false
    [(0x7776bb19d9006666, .force 4 8 (.force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x800040000000110, .force 60 40 (.force 28 44 (.force 21 23 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))),
    (0x84044200b0000, .force 8 4 (.force 21 23 (.force 40 60 (.force 42 63 (.force 43 41 (.fork 59 25 27)))))),
    (0x8080008000a00000, .force 8 4 (.force 9 10 (.force 60 40 (.force 28 44 (.force 25 19 (.force 57 41 (.fork 51 38 54))))))),
    (0x2000000, .force 21 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 63 42 (.force 29 46 (.fork 31 26 30)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200501801_1000004048088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200501801_1002000048088,
     True.intro⟩

public theorem win_200501001_1000000048808 : Winning 28 0x200501001 0x1000000048808 :=
  nodePacked 7 1 false
    [(0xffeeffcdfbab6066, .force 4 8 (.fork 52 36 37)),
    (0x4000710, .force 37 52 (.force 41 45 (.force 60 40 (.force 21 23 (.force 63 42 (.fork 61 1 62)))))),
    (0x10001000000000, .force 4 8 (.force 6 5 (.force 38 54 (.fork 21 23 55))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200501081_1002000048808,
     True.intro⟩

public theorem win_200501001_1000004048008 : Winning 28 0x200501001 0x1000004048008 :=
  nodePacked 37 1 false
    [(0xffeeffcdfbab6666, .force 4 8 (.fork 52 7 36)),
    (0x10000000000110, .force 21 23 (.force 60 40 (.force 41 45 (.force 61 1 (.fork 63 42 62))))),
    (0x1000000800, .force 7 52 (.force 4 8 (.force 5 6 (.fork 21 23 53))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2000281018_1000020012400200,
     True.intro⟩

public theorem win_200501001_1002000048008 : Winning 28 0x200501001 0x1002000048008 :=
  nodePacked 26 1 false
    [(0xeffeeecce0a06776, .force 60 40 (.force 28 44 (.force 24 16 (.fork 25 19 27)))),
    (0x100011111b0b0000, .force 4 8 (.force 21 23 (.force 38 55 (.force 50 14 (.force 54 6 (.force 58 62 (.fork 42 10 63)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_204401401_1101020000040008,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_204401401_1011020000040008,
     True.intro⟩

public theorem win_200688000_1000080040088 : Winning 28 0x200688000 0x1000080040088 :=
  nodePacked 37 0 false
    [(0xfffcffdd0d915f75, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000072022002, .force 5 53 (.force 20 23 (.force 0 10 (.force 41 45 (.force 40 60 (.fork 42 43 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201001009_800000e008000 : Winning 28 0x201001009 0x800000e008000 :=
  nodePacked 39 1 false
    [(0xfff6ff6df0fb6ff6, .fork 48 18 36),
    (0x40000, .force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 48 32 36))))),
    (0x1000000000, .force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 48 18 32)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_241001009_1001222000008000,
     True.intro⟩

public theorem win_201001009_800800e000000 : Winning 28 0x201001009 0x800800e000000 :=
  nodePacked 15 1 false
    [(0xfff6ff6df0fb6ff6, .fork 48 18 36),
    (0x1001000040000, .force 1 2 (.force 9 6 (.fork 5 10 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201008009_100000e000002 : Winning 28 0x201008009 0x100000e000002 :=
  nodePacked 60 2 false
    [(0xeffeddddb0bb7ff4, .force 45 30 (.fork 41 22 37)),
    (0x222040440000, .force 40 20 (.force 8 56 (.force 11 7 (.fork 10 5 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201008009_100000e000020 : Winning 28 0x201008009 0x100000e000020 :=
  nodePacked 60 1 false
    [(0xeffeddddb0bb7fd6, .force 45 30 (.fork 41 22 37)),
    (0x222040440000, .force 40 20 (.force 8 56 (.force 11 7 (.force 9 10 (.fork 12 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201008009_100000e000040 : Winning 28 0x201008009 0x100000e000040 :=
  nodePacked 60 1 false
    [(0xeffeddddb0bb7fb6, .force 45 30 (.fork 41 22 37)),
    (0x222040440000, .force 40 20 (.force 8 56 (.force 11 7 (.fork 10 5 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201008009_100000e000080 : Winning 28 0x201008009 0x100000e000080 :=
  nodePacked 51 1 false
    [(0x2000000000006, .force 34 17 (.fork 35 19 32)),
    (0xfff4fff9f0fd7f70, .force 1 2 (.fork 17 34 49))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002610800_20000004088088,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002610800_20000014008088,
     True.intro⟩

public theorem win_201008009_100000e000200 : Winning 28 0x201008009 0x100000e000200 :=
  nodePacked 41 1 false
    [(0xeffcddddb0bf5df6, .force 45 37 (.fork 60 22 30)),
    (0x1002000040402000, .force 5 10 (.force 37 45 (.force 21 53 (.fork 1 2 61)))),
    (0x202000000000, .force 22 60 (.force 1 2 (.force 21 61 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
