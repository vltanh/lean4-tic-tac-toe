module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2806001053_2000124000204b00 : Winning 24 0x2806001053 0x2000124000204b00 :=
  nodePacked 10 2 false
    [(0xdfffed97f9df200c, .fork 5 7 15),
    (0x80a0, .force 42 58 (.force 32 47 (.force 33 34 (.fork 49 13 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001053_2000124000208700 : Winning 24 0x2806001053 0x2000124000208700 :=
  nodePacked 11 2 false
    [(0x1008000c, .force 7 5 (.force 24 27 (.force 36 48 (.fork 52 20 22)))),
    (0x180000004000a0, .force 3 2 (.force 49 13 (.force 33 17 (.force 48 18 (.fork 32 16 34))))),
    (0xdfe7ed97e9976000, .force 3 2 (.force 7 5 (.force 22 52 (.fork 19 28 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001053_2000124000208b00 : Winning 24 0x2806001053 0x2000124000208b00 :=
  nodePacked 10 2 false
    [(0xd7e6e507f08f600c, .force 7 5 (.force 24 27 (.force 36 48 (.fork 52 20 22)))),
    (0x8190890095000a0, .force 3 2 (.force 42 58 (.force 32 47 (.force 33 34 (.fork 49 13 17)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001451_124000204b02 : Winning 24 0x2806001451 0x124000204b02 :=
  nodePacked 61 2 false
    [(0xdfffed97f9df200c, .fork 5 7 15),
    (0xa0, .force 13 49 (.force 42 58 (.force 32 47 (.force 24 27 (.fork 48 15 16))))),
    (0x8000, .force 13 49 (.force 42 58 (.force 32 47 (.force 24 27 (.fork 48 16 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001451_124000208b02 : Winning 24 0x2806001451 0x124000208b02 :=
  nodePacked 61 2 false
    [(0xd7e6e507f00f4004, .force 24 27 (.force 36 48 (.force 52 20 (.fork 7 5 22)))),
    (0x809089009900008, .force 7 5 (.force 13 49 (.force 2 14 (.force 42 58 (.fork 22 52 62))))),
    (0x10000000400020, .force 13 49 (.force 42 58 (.force 32 47 (.force 48 16 (.fork 24 27 36)))))]
    [7, 13] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_20600102084c8_2002482b11,
     moveForcesPacked 5 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_20600102084e8_2002482b13),
     True.intro⟩

public theorem win_2806001451_124000208b80 : Winning 24 0x2806001451 0x124000208b80 :=
  nodePacked 3 1 false
    [(0x4, .force 49 13 (.force 51 19 (.force 48 50 (.fork 24 27 36)))),
    (0xdfffed97f9df2020, .fork 2 1 14),
    (0x2000000000004000, .force 1 2 (.force 49 13 (.force 17 33 (.fork 51 19 34))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806001459_124000208b82,
     True.intro⟩

public theorem win_2806001451_100124000200b02 : Winning 24 0x2806001451 0x100124000200b02 :=
  nodePacked 61 2 false
    [(0xdeffec97f8df600c, .fork 5 7 15),
    (0x20, .force 13 49 (.fork 15 14 48)),
    (0x80, .force 13 49 (.fork 15 5 14)),
    (0x8000, .force 24 27 (.force 42 58 (.force 32 47 (.fork 48 16 36)))),
    (0x10000000000, .force 24 27 (.force 42 58 (.force 32 47 (.fork 48 15 16))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_20600102084c8_800082002482b00,
     True.intro⟩

public theorem win_2806001451_100124001200b00 : Winning 24 0x2806001451 0x100124001200b00 :=
  nodePacked 40 1 false
    [(0xc004, .force 20 60 (.force 52 36 (.fork 7 5 22))),
    (0xdeffec97f8df0088, .force 14 2 (.fork 15 5 13)),
    (0x20, .force 14 2 (.fork 15 13 48)),
    (0x2000, .force 14 2 (.fork 15 5 48))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6002818c48_800280842000b2,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6002818c48_20800280842000b0,
     True.intro⟩

public theorem win_2806001451_2000124000204b00 : Winning 24 0x2806001451 0x2000124000204b00 :=
  nodePacked 1 2 false
    [(0xdfffed97f9df200c, .fork 5 7 15),
    (0x80a0, .force 42 58 (.force 32 47 (.force 33 34 (.fork 49 13 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001451_2000124000208b00 : Winning 24 0x2806001451 0x2000124000208b00 :=
  nodePacked 1 2 false
    [(0xd7e6e507f08f600c, .force 7 5 (.force 24 27 (.force 36 48 (.fork 52 20 22)))),
    (0x8190890095000a0, .force 3 2 (.force 42 58 (.force 32 47 (.force 33 34 (.fork 49 13 17)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001451_2100124000200b00 : Winning 24 0x2806001451 0x2100124000200b00 :=
  nodePacked 1 2 false
    [(0xdeffec97f8df600c, .fork 5 7 15),
    (0x100000080a0, .force 24 27 (.fork 2 3 14))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806001453_2100124001200b00,
     True.intro⟩

public theorem win_2806001851_124000204702 : Winning 24 0x2806001851 0x124000204702 :=
  nodePacked 61 2 false
    [(0xdffeed87f0df200c, .force 5 7 (.force 24 27 (.fork 48 15 36))),
    (0xa0, .force 13 49 (.force 24 27 (.fork 48 15 36))),
    (0x1001009008000, .force 13 49 (.force 7 5 (.force 29 45 (.force 46 63 (.force 22 52 (.force 30 18 (.fork 28 19 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001851_124000208702 : Winning 24 0x2806001851 0x124000208702 :=
  nodePacked 61 2 false
    [(0xdff0ed00f0dc400c, .force 5 7 (.force 24 27 (.force 49 13 (.force 48 36 (.force 32 16 (.force 34 33 (.fork 51 17 50))))))),
    (0xa0, .force 13 49 (.force 24 27 (.force 36 48 (.force 20 52 (.force 60 40 (.force 63 62 (.fork 29 45 46))))))),
    (0x2000200022000, .force 5 7 (.force 24 27 (.force 36 48 (.force 20 52 (.force 60 40 (.force 63 62 (.force 28 16 (.force 29 46 (.force 30 31 (.fork 22 18 19)))))))))),
    (0xd009509010000, .force 13 49 (.force 7 5 (.force 29 45 (.force 46 63 (.force 22 52 (.force 30 18 (.fork 28 19 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001851_2000124000204700 : Winning 24 0x2806001851 0x2000124000204700 :=
  nodePacked 1 2 false
    [(0xdffeed87f0df20ac, .force 24 27 (.fork 48 15 36)),
    (0x8000, .force 3 2 (.force 19 51 (.force 22 28 (.fork 7 5 52)))),
    (0x1001009000000, .force 3 2 (.force 19 51 (.force 22 28 (.fork 7 5 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806001851_2000124000208700 : Winning 24 0x2806001851 0x2000124000208700 :=
  nodePacked 1 2 false
    [(0x1008000c, .force 7 5 (.force 24 27 (.force 36 48 (.fork 52 20 22)))),
    (0x180000004000a0, .force 3 2 (.force 49 13 (.force 33 17 (.force 48 18 (.fork 32 16 34))))),
    (0xdfe7ed97e9976000, .force 3 2 (.force 7 5 (.force 22 52 (.fork 19 28 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28064000d1_b0124000000128 : Winning 24 0x28064000d1 0xb0124000000128 :=
  nodePacked 54 1 false
    [(0x10002, .force 27 24 (.force 15 48 (.force 51 39 (.force 60 57 (.fork 30 18 45))))),
    (0xdf0fed970002fe04, .force 28 19 (.force 24 27 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x20000000f9bc0000, .force 49 13 (.force 48 15 (.force 51 50 (.force 34 17 (.fork 32 16 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28064000d1_d0124000000128 : Winning 24 0x28064000d1 0xd0124000000128 :=
  nodePacked 53 1 false
    [(0xff0eec86e0a67e06, .force 28 19 (.force 48 15 (.force 16 32 (.fork 24 20 27)))),
    (0x1011100008000, .force 28 19 (.force 24 27 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x10000, .force 48 15 (.force 49 13 (.force 51 50 (.force 34 17 (.force 58 63 (.force 42 10 (.fork 32 33 47))))))),
    (0x19180000, .force 48 15 (.force 49 13 (.force 51 50 (.force 34 17 (.force 58 63 (.force 42 10 (.fork 32 16 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806402203_2002124010001024 : Winning 24 0x2806402203 0x2002124010001024 :=
  nodePacked 60 3 false
    [(0xcccced97e9bf4d58, .force 48 15 (.fork 52 7 56)),
    (0x111000000008080, .force 20 40 (.force 21 23 (.force 42 63 (.force 8 59 (.fork 10 11 58)))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1046082000d08_b00000104210281,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1046082000d08_d00000104210281,
     True.intro⟩

public theorem win_2806402203_2022124000001024 : Winning 24 0x2806402203 0x2022124000001024 :=
  nodePacked 57 3 false
    [(0x1008200240040008, .force 28 19 (.force 48 15 (.force 16 32 (.fork 24 20 27)))),
    (0xcdd4cd95a9b34dd0, .force 18 30 (.force 48 15 (.force 3 33 (.fork 19 28 51)))),
    (0x1000000008000, .force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x80000, .force 18 30 (.force 48 15 (.force 32 16 (.fork 33 3 34))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_1044012d10002_7000020189280000,
     True.intro⟩

public theorem win_2806402203_2202124000001024 : Winning 24 0x2806402203 0x2202124000001024 :=
  nodePacked 53 3 false
    [(0x82002400c0008, .force 48 15 (.force 63 58 (.force 32 16 (.fork 42 21 47)))),
    (0xcdd4cd95a9b34dd0, .force 18 30 (.force 48 15 (.force 3 33 (.fork 19 28 51)))),
    (0x1001000000008000, .force 28 19 (.force 24 27 (.force 30 18 (.force 16 20 (.fork 31 21 29)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_104401a510002_7000020181a80000,
     True.intro⟩

public theorem win_280a630002_80000b108000d : Winning 24 0x280a630002 0x80000b108000d :=
  nodePacked 30 4 false
    [(0xfff5ffd50494dff0, .fork 49 13 33),
    (0x2000200002000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a630002_80000e108000d : Winning 24 0x280a630002 0x80000e108000d :=
  nodePacked 28 4 false
    [(0xfff5ffd50494dff0, .fork 49 13 33),
    (0x2000200002000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a630002_280000b1080009 : Winning 24 0x280a630002 0x280000b1080009 :=
  nodePacked 30 2 false
    [(0xffd5ffd50494dff4, .fork 49 13 33),
    (0x2000, .force 33 49 (.fork 41 45 61)),
    (0x2000200000000, .force 7 52 (.force 18 26 (.force 23 20 (.force 41 61 (.force 57 9 (.force 38 44 (.fork 39 36 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a630002_280000e1080009 : Winning 24 0x280a630002 0x280000e1080009 :=
  nodePacked 28 2 false
    [(0xffd5ffd50494dff4, .fork 49 13 33),
    (0x2000, .force 33 49 (.fork 41 45 61)),
    (0x2000200000000, .force 7 52 (.force 23 20 (.force 41 61 (.force 57 9 (.force 38 44 (.fork 39 36 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a630004_80000b108000b : Winning 24 0x280a630004 0x80000b108000b :=
  nodePacked 30 4 false
    [(0x3ff37bd000907ff0, .force 18 26 (.force 42 62 (.force 32 47 (.fork 34 33 50)))),
    (0xc004840704048000, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a630004_80000e108000b : Winning 24 0x280a630004 0x80000e108000b :=
  nodePacked 28 4 false
    [(0xb7f733560494b6f0, .force 42 62 (.force 47 32 (.force 43 39 (.fork 59 8 11)))),
    (0x4800cc0100004900, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x8000000000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280e580008_8024211818000 : Winning 24 0x280e580008 0x8024211818000 :=
  nodePacked 42 0 false
    [(0xf6f77014e02670f7, .force 59 8 (.force 43 11 (.fork 47 32 39))),
    (0x900898100000900, .force 2 62 (.force 0 1 (.force 7 52 (.force 10 58 (.force 6 14 (.force 5 4 (.fork 21 53 63))))))),
    (0x600, .force 47 32 (.force 59 8 (.fork 43 11 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812008249_1048124000403000 : Winning 24 0x2812008249 0x1048124000403000 :=
  nodePacked 57 1 false
    [(0xedb7ed97edbf4016, .force 11 7 (.fork 10 5 8)),
    (0x420, .force 48 26 (.force 32 16 (.fork 33 18 34))),
    (0x980, .force 10 5 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812200249_1048124000401002 : Winning 24 0x2812200249 0x1048124000401002 :=
  nodePacked 57 2 false
    [(0xcd95ed97ed9fcd94, .force 53 5 (.fork 49 13 61)),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 33 34 (.fork 48 16 18)))),
    (0x2002000000002000, .force 5 53 (.force 7 4 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812208248_1048124000401002 : Winning 24 0x2812208248 0x1048124000401002 :=
  nodePacked 57 0 false
    [(0xed07ed97ed9f6505, .force 5 53 (.fork 7 4 11)),
    (0xb00000000008b0, .force 29 17 (.force 31 30 (.fork 26 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2813600041_10080000040b1208 : Winning 24 0x2813600041 0x10080000040b1208 :=
  nodePacked 18 1 false
    [(0xef83ff97e890ad06, .force 54 38 (.force 5 53 (.fork 7 4 52))),
    (0x340040000040b0, .force 42 63 (.force 47 32 (.force 43 39 (.force 40 41 (.fork 8 56 59)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640041_10480000040b1208,
     True.intro⟩

public theorem win_2813600041_1048000004091208 : Winning 24 0x2813600041 0x1048000004091208 :=
  nodePacked 57 1 false
    [(0xed07ffd7e890ed06, .force 5 53 (.fork 7 4 52)),
    (0x90000000040090, .force 17 29 (.force 53 5 (.fork 49 13 61))),
    (0x20000000000020, .force 23 20 (.force 42 63 (.force 47 32 (.force 39 43 (.fork 7 52 55)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200a203604001_902100800b022,
     True.intro⟩

public theorem win_2813600041_1048000004181208 : Winning 24 0x2813600041 0x1048000004181208 :=
  nodePacked 57 1 false
    [(0x2022000000002022, .force 52 7 (.force 42 63 (.force 62 2 (.force 47 32 (.force 43 39 (.force 40 41 (.fork 8 56 59))))))),
    (0xcd95ffd7e887cd94, .force 53 5 (.fork 49 13 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2813600201_10080000040b1048 : Winning 24 0x2813600201 0x10080000040b1048 :=
  nodePacked 18 1 false
    [(0x22000000002022, .force 42 63 (.force 32 47 (.force 33 34 (.fork 41 45 57)))),
    (0xed95ffd7e890cd94, .force 5 53 (.fork 13 1 49)),
    (0x40000000000000, .force 57 41 (.force 5 53 (.fork 13 1 49)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640201_12080000040b1048,
     True.intro⟩

public theorem win_2813600201_1208000004091048 : Winning 24 0x2813600201 0x1208000004091048 :=
  nodePacked 54 1 false
    [(0xed07ffd7e890ed06, .force 53 5 (.fork 52 7 55)),
    (0xb00000000400b0, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.fork 42 47 63)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200320a604001_902800100b022,
     True.intro⟩

public theorem win_2813600201_1208000004181048 : Winning 24 0x2813600201 0x1208000004181048 :=
  nodePacked 54 1 false
    [(0xed07ffd7e887ed06, .force 53 5 (.fork 52 7 55)),
    (0xb00000000000b0, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2813640001_10080000040b1048 : Winning 24 0x2813640001 0x10080000040b1048 :=
  nodePacked 9 1 false
    [(0x22000000002022, .force 42 63 (.force 32 47 (.force 33 34 (.fork 41 45 57)))),
    (0xed95ffd7e890cd94, .force 5 53 (.fork 13 1 49)),
    (0x40000000000000, .force 57 41 (.force 5 53 (.fork 13 1 49)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640201_12080000040b1048,
     True.intro⟩

public theorem win_2813640001_10080000040b1208 : Winning 24 0x2813640001 0x10080000040b1208 :=
  nodePacked 6 1 false
    [(0xef83ff97e890ad06, .force 54 38 (.force 5 53 (.fork 7 4 52))),
    (0x340040000040b0, .force 42 63 (.force 47 32 (.force 43 39 (.force 40 41 (.fork 8 56 59)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2813640041_10480000040b1208,
     True.intro⟩

public theorem win_2813640001_10480000040b1008 : Winning 24 0x2813640001 0x10480000040b1008 :=
  nodePacked 57 1 false
    [(0x127020200002822, .force 42 63 (.force 47 32 (.force 39 43 (.force 23 20 (.fork 7 52 55))))),
    (0xec90fdd5e890c5d4, .force 9 41 (.force 13 49 (.fork 5 1 53)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_1036c10200040_1048141100001208,
     True.intro⟩

public theorem win_2813640001_12080000040b1008 : Winning 24 0x2813640001 0x12080000040b1008 :=
  nodePacked 54 1 false
    [(0xed07ffd7e890ed16, .force 53 5 (.fork 52 7 55)),
    (0x300000000000a0, .force 42 63 (.force 32 47 (.force 34 33 (.fork 38 6 46)))),
    (0x80000000000200, .force 6 38 (.force 5 53 (.fork 7 4 52)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_1036c10200200_1208141100001048,
     True.intro⟩

public theorem win_2816e40000_80000c1181048 : Winning 24 0x2816e40000 0x80000c1181048 :=
  nodePacked 9 0 false
    [(0xffd4ffc72803cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 7 52 (.force 41 57 (.force 38 44 (.fork 55 4 39)))),
    (0x1000000000, .force 48 15 (.force 13 49 (.fork 5 1 53)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816e40200_90000c1181048,
     True.intro⟩

public theorem win_2816e40000_80000c1181208 : Winning 24 0x2816e40000 0x80000c1181208 :=
  nodePacked 6 0 false
    [(0xffc6ffc72803ed07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 17 29 (.force 38 54 (.force 41 44 (.force 1 61 (.fork 33 45 49))))),
    (0x1000000000, .force 48 15 (.force 5 53 (.fork 7 4 52)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816e40040_90000c1181208,
     True.intro⟩

public theorem win_2816e40000_90000c1181008 : Winning 24 0x2816e40000 0x90000c1181008 :=
  nodePacked 36 0 false
    [(0xff60ff072803ed37, .force 39 38 (.fork 7 52 55)),
    (0x9400c000000080, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [6, 9, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3816e40000_90000c1181048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3816e40000_90000c1181208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3816e40000_b0000c1181008,
     True.intro⟩

public theorem win_281a630000_80000e108000b : Winning 24 0x281a630000 0x80000e108000b :=
  nodePacked 2 4 false
    [(0xb7f733560494b6f0, .force 42 62 (.force 47 32 (.force 43 39 (.fork 59 8 11)))),
    (0x4800cc0100004900, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x8000000000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281a630000_80000e108000d : Winning 24 0x281a630000 0x80000e108000d :=
  nodePacked 1 4 false
    [(0xfff5ffd50494dff0, .fork 49 13 33),
    (0x2000200002000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281a630000_280000e1080009 : Winning 24 0x281a630000 0x280000e1080009 :=
  nodePacked 1 2 false
    [(0xffd5ffd50494dff4, .fork 49 13 33),
    (0x2000, .force 33 49 (.fork 41 45 61)),
    (0x2000200000000, .force 7 52 (.force 23 20 (.force 41 61 (.force 57 9 (.force 38 44 (.fork 39 36 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281c641000_80040c108000b : Winning 24 0x281c641000 0x80040c108000b :=
  nodePacked 2 4 false
    [(0xeee6ef9322916770, .force 52 7 (.force 60 44 (.fork 48 15 56))),
    (0x1110100000028880, .force 34 50 (.force 42 62 (.fork 32 33 47))),
    (0x1000000000000, .force 42 62 (.force 32 47 (.fork 34 33 50)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c641004_80044c108000b,
     True.intro⟩

public theorem win_281c641000_80040c108000d : Winning 24 0x281c641000 0x80040c108000d :=
  nodePacked 1 4 false
    [(0xffd6ff9322910dd0, .force 5 53 (.force 13 9 (.fork 15 14 48))),
    (0x2100000000e220, .force 41 61 (.force 11 56 (.force 43 59 (.force 47 39 (.fork 42 32 40)))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c641002_80040c10a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c641002_80044c108000d,
     True.intro⟩

public theorem win_281c641000_80040c10a0009 : Winning 24 0x281c641000 0x80040c10a0009 :=
  nodePacked 34 1 false
    [(0x1110100000008882, .force 2 50 (.force 42 62 (.fork 32 33 47))),
    (0xeee6ef9322916770, .force 52 7 (.force 60 44 (.fork 48 15 56))),
    (0x1000000000000, .force 32 33 (.force 42 47 (.fork 2 50 62)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c1c641000_80040c10a000d,
     True.intro⟩

public theorem win_281c641000_80044c1080009 : Winning 24 0x281c641000 0x80044c1080009 :=
  nodePacked 17 1 false
    [(0xeee6ab9322916770, .force 52 7 (.force 60 44 (.fork 48 15 56))),
    (0x1111100000008880, .force 25 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))]
    [1, 2, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661000_80044c108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661000_80044c108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661000_80444c1080009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281c661000_84044c1080009,
     True.intro⟩

public theorem win_281e640000_80040c1081048 : Winning 24 0x281e640000 0x80040c1081048 :=
  nodePacked 9 0 false
    [(0xffd4ff872093cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 41 57 (.force 11 56 (.force 8 10 (.fork 59 42 43)))),
    (0x1000000000, .force 48 15 (.force 13 49 (.fork 5 1 53)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281e640200_90040c1081048,
     True.intro⟩

public theorem win_281e640000_80040c1081208 : Winning 24 0x281e640000 0x80040c1081208 :=
  nodePacked 6 0 false
    [(0xffc6ff872093ed07, .force 5 53 (.fork 7 4 52)),
    (0x10000000000090, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x1000000020, .force 48 15 (.force 13 49 (.force 29 17 (.force 45 61 (.force 33 41 (.force 32 34 (.force 0 16 (.fork 42 47 63)))))))),
    (0x20000000000000, .force 7 52 (.force 5 4 (.force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 42 47 (.force 2 62 (.fork 10 14 58)))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281e640040_90040c1081208,
     True.intro⟩

public theorem win_281e640000_90040c1081008 : Winning 24 0x281e640000 0x90040c1081008 :=
  nodePacked 36 0 false
    [(0x7fe0f7872003ed27, .force 20 23 (.fork 52 4 7)),
    (0x8014080000900090, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33)))))]
    [6, 9, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381e640000_90040c1081048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381e640000_90040c1081208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381e640000_b0040c1081008,
     True.intro⟩

public theorem win_2822602201_8002524000021002 : Winning 24 0x2822602201 0x8002524000021002 :=
  nodePacked 33 2 false
    [(0x3ffd019108008df4, .force 28 19 (.force 20 23 (.force 31 30 (.fork 16 24 26)))),
    (0x40000800c19c0008, .force 5 53 (.force 15 10 (.force 48 26 (.fork 32 16 34)))),
    (0x40000004000, .force 34 32 (.force 20 23 (.force 28 19 (.force 16 24 (.fork 31 26 30))))),
    (0x800004010000, .force 45 61 (.force 20 23 (.force 60 40 (.force 15 30 (.fork 5 10 53)))))]
    [28, 34, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a22602201_8002524010021002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a22602201_8002524400021002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a22602201_8002724000021002,
     True.intro⟩

public theorem win_2846401012_20801240002d0000 : Winning 24 0x2846401012 0x20801240002d0000 :=
  nodePacked 17 0 false
    [(0xdf7ded95b990cfed, .fork 49 13 33),
    (0x2000200002000, .force 48 15 (.fork 24 27 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846401012_20801240002e0000 : Winning 24 0x2846401012 0x20801240002e0000 :=
  nodePacked 16 0 false
    [(0x1000100008101, .force 24 27 (.force 20 28 (.fork 52 7 36))),
    (0xdf7eed96b9906eec, .force 0 8 (.fork 48 15 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846411002_20001240002e0010 : Winning 24 0x2846411002 0x20001240002e0010 :=
  nodePacked 55 0 false
    [(0xdd5ced97b9900fed, .force 13 49 (.fork 15 14 48)),
    (0x22300000000e000, .force 7 52 (.force 39 23 (.force 47 43 (.force 42 32 (.force 2 62 (.force 3 0 (.force 10 58 (.force 9 6 (.fork 8 11 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846411002_20801240002e0000 : Winning 24 0x2846411002 0x20801240002e0000 :=
  nodePacked 4 0 false
    [(0x1000100008101, .force 24 27 (.force 20 28 (.fork 52 7 36))),
    (0xdf7eed96b9906eec, .force 0 8 (.fork 48 15 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846411010_801240002e0002 : Winning 24 0x2846411010 0x801240002e0002 :=
  nodePacked 61 0 false
    [(0x100010000a321, .force 24 27 (.force 20 28 (.fork 52 7 36))),
    (0xdf7ced96b9904ccc, .force 49 13 (.force 48 15 (.fork 0 8 32)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_2444014208084_140024024d2000,
     True.intro⟩

public theorem win_2846411010_20801240002e0000 : Winning 24 0x2846411010 0x20801240002e0000 :=
  nodePacked 1 0 false
    [(0x1000100008101, .force 24 27 (.force 20 28 (.fork 52 7 36))),
    (0xdf7eed96b9906eec, .force 0 8 (.fork 48 15 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846421002_20001240002d0010 : Winning 24 0x2846421002 0x20001240002d0010 :=
  nodePacked 55 0 false
    [(0xdf7ded95b990cfed, .fork 49 13 33),
    (0x2000200002000, .force 48 15 (.fork 24 27 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846421002_20801240002d0000 : Winning 24 0x2846421002 0x20801240002d0000 :=
  nodePacked 4 0 false
    [(0xdf7ded95b990cfed, .fork 49 13 33),
    (0x2000200002000, .force 48 15 (.fork 24 27 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846421010_801240002d0002 : Winning 24 0x2846421010 0x801240002d0002 :=
  nodePacked 61 0 false
    [(0xdf7ccd9799900fed, .force 13 49 (.force 45 29 (.fork 15 14 48))),
    (0x220002000a000, .force 52 7 (.force 36 20 (.fork 24 27 48))),
    (0x4000, .force 13 49 (.force 45 29 (.fork 15 48 60))),
    (0x1000000000000, .force 13 49 (.force 45 29 (.fork 15 14 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846421010_20801240002d0000 : Winning 24 0x2846421010 0x20801240002d0000 :=
  nodePacked 1 0 false
    [(0xdf7ded95b990cfed, .fork 49 13 33),
    (0x2000200002000, .force 48 15 (.fork 24 27 36))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
