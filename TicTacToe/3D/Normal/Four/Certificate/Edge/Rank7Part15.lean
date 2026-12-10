module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002648001_28040004820400 : Winning 26 0x2002648001 0x28040004820400 :=
  nodePacked 58 1 false
    [(0xe806d9ddf9197076, .force 7 52 (.force 3 11 (.force 41 60 (.fork 33 45 48)))),
    (0x1000020000000008, .force 13 49 (.force 12 14 (.force 7 52 (.force 4 8 (.force 6 5 (.fork 38 54 55)))))),
    (0x1d0000000000b80, .force 13 49 (.force 12 14 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))))),
    (0x201200200000000, .force 7 52 (.force 3 11 (.force 1 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648002_800000402008d : Winning 26 0x2002648002 0x800000402008d :=
  nodePacked 34 4 false
    [(0xffd5ffd3f9915d50, .force 5 53 (.fork 13 9 49)),
    (0x22000800002220, .force 19 28 (.force 23 20 (.force 31 27 (.force 41 61 (.force 45 33 (.force 47 63 (.force 42 32 (.fork 46 38 44))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402648002_80000040a008d,
     True.intro⟩

public theorem win_2002648002_800000408008d : Winning 26 0x2002648002 0x800000408008d :=
  nodePacked 35 4 false
    [(0xffd5ffd3f9915d50, .force 5 53 (.fork 13 9 49)),
    (0x22000400002220, .force 17 29 (.force 41 61 (.force 45 33 (.force 44 38 (.force 47 46 (.force 42 32 (.fork 43 39 40)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648002_80000040a008d,
     True.intro⟩

public theorem win_2002648004_800000408008b : Winning 26 0x2002648004 0x800000408008b :=
  nodePacked 35 4 false
    [(0xbff37bd0f9917f70, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 42 62 (.fork 32 33 47))),
    (0x100000000, .force 5 53 (.force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.force 42 62 (.fork 34 46 50))))))),
    (0x200000000, .force 42 62 (.force 32 47 (.force 34 50 (.force 38 46 (.force 36 39 (.fork 44 40 41)))))),
    (0x400000000, .force 17 29 (.force 42 62 (.force 47 32 (.force 43 39 (.force 41 40 (.force 44 38 (.fork 45 33 46))))))),
    (0x4000840000000000, .force 29 17 (.force 34 50 (.force 33 32 (.force 45 41 (.fork 13 49 61))))),
    (0x4000000000000, .force 42 62 (.force 32 47 (.force 34 33 (.force 38 46 (.force 36 39 (.fork 44 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002668000_1011020220000008 : Winning 26 0x2002668000 0x1011020220000008 :=
  nodePacked 56 0 false
    [(0xeeeefdddcd907ff7, .fork 19 16 28),
    (0x10090000, .force 13 49 (.force 12 14 (.force 51 38 (.force 27 39 (.fork 26 24 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002680201_8020010028088 : Winning 26 0x2002680201 0x8020010028088 :=
  nodePacked 11 1 false
    [(0x77f7f95fe5957076, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 5 53 (.fork 13 1 49))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002680a01_8020018028088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002680a01_8028010028088,
     True.intro⟩

public theorem win_2002680201_8020018028008 : Winning 26 0x2002680201 0x8020018028008 :=
  nodePacked 39 1 false
    [(0xff67fd5fe5057d76, .force 7 52 (.fork 23 20 55)),
    (0x90000000900000, .force 5 53 (.fork 13 1 49))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220a600081_18028000088028,
     True.intro⟩

public theorem win_2002680201_8028010028008 : Winning 26 0x2002680201 0x8028010028008 :=
  nodePacked 27 1 false
    [(0xfff7fd5f65057576, .fork 23 20 31),
    (0x80900800, .force 7 52 (.force 5 53 (.fork 13 1 49)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a680201_8028010028088,
     True.intro⟩

public theorem win_2002740400_408040004820020 : Winning 26 0x2002740400 0x408040004820020 :=
  nodePacked 0 1 false
    [(0x3000e8801000a, .force 52 7 (.force 4 36 (.force 12 8 (.force 60 40 (.fork 28 19 44))))),
    (0xebf4f8d06000fbd4, .force 28 19 (.force 16 24 (.force 48 32 (.force 3 33 (.fork 60 40 41))))),
    (0x1000030111080000, .force 13 49 (.force 52 7 (.force 4 36 (.force 12 8 (.force 14 15 (.force 6 2 (.fork 38 54 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002805009_10712020 : Winning 26 0x2002805009 0x10712020 :=
  nodePacked 24 1 false
    [(0x8000002, .force 9 6 (.force 38 51 (.fork 36 39 48))),
    (0xfffeffcfe00e0dd4, .force 26 27 (.fork 48 15 36)),
    (0x1001000008200, .force 1 2 (.force 26 27 (.fork 38 50 51)))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003805009_14712020,
     True.intro⟩

public theorem win_2002805009_11702020 : Winning 26 0x2002805009 0x11702020 :=
  nodePacked 16 1 false
    [(0x1000100000002, .force 9 6 (.force 41 57 (.force 43 63 (.force 42 40 (.fork 8 4 59))))),
    (0xfff2ff9ee80e0dd4, .force 38 51 (.force 26 50 (.fork 48 15 32))),
    (0xc004004008200, .force 1 2 (.force 32 48 (.force 42 47 (.fork 8 4 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002809060_10000000702090 : Winning 26 0x2002809060 0x10000000702090 :=
  nodePacked 36 0 false
    [(0xffe7ff0ffd0f4f0f, .fork 38 39 51),
    (0x8008000000000, .fork 48 24 26)]
    [38] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2048c28008_b6280080,
     True.intro⟩

public theorem win_2002809060_10001000702080 : Winning 26 0x2002809060 0x10001000702080 :=
  nodePacked 4 0 false
    [(0x501, .force 51 38 (.force 27 39 (.fork 26 24 48))),
    (0xffefffcffd0f4a0e, .fork 0 8 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_2002809801_80000c0004000508 : Winning 26 0x2002809801 0x80000c0004000508 :=
  nodePacked 58 1 false
    [(0x7bfdf0dff97f02f6, .fork 13 14 49),
    (0x2000000006000, .force 38 51 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 21 22 55))))))))]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_1028040280009_800000d458000,
     transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_1028040280009_800000e458000,
     True.intro⟩

public theorem win_2002809801_80000d0004000108 : Winning 26 0x2002809801 0x80000d0004000108 :=
  nodePacked 41 1 false
    [(0x7efdf0dff87f02d6, .force 10 5 (.fork 13 14 49)),
    (0x2000000006020, .force 45 33 (.force 57 9 (.force 60 30 (.fork 51 38 54))))]
    [10, 24, 56] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_240060900a_8020022022201,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_240060900a_8220022022001,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_240060900a_2008020022022001,
     True.intro⟩

public theorem win_2002809801_80000e0004000108 : Winning 26 0x2002809801 0x80000e0004000108 :=
  nodePacked 40 1 false
    [(0x6ffdf0dff93f02d6, .force 10 5 (.fork 13 14 49)),
    (0x2000000406020, .force 60 20 (.force 44 28 (.force 36 32 (.fork 38 39 51))))]
    [10, 60] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_242040900a_8020002222201,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_242040900a_8008020002222001,
     True.intro⟩

public theorem win_2002818003_84740020 : Winning 26 0x2002818003 0x84740020 :=
  nodePacked 30 2 false
    [(0xeffddddd39085fdc, .force 49 13 (.force 33 17 (.fork 45 41 60))),
    (0x1002220200022000, .force 3 2 (.force 11 7 (.force 32 48 (.force 42 47 (.force 59 8 (.fork 43 27 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002818003_c4700020 : Winning 26 0x2002818003 0xc4700020 :=
  nodePacked 18 2 false
    [(0x100030000000c, .force 13 49 (.force 12 14 (.force 17 19 (.fork 51 34 38)))),
    (0xfffeffdc090a7fd0, .force 48 32 (.fork 3 2 33))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002858003_d4700020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002858003_e4700020,
     True.intro⟩

public theorem win_2002848003_44710020 : Winning 26 0x2002848003 0x44710020 :=
  nodePacked 31 2 false
    [(0x800088000000000c, .force 13 49 (.force 27 19 (.force 51 39 (.fork 12 14 38)))),
    (0x7fff77df280a7fd0, .force 63 47 (.fork 3 2 43))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082848003_45710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082848003_54710020,
     True.intro⟩

public theorem win_2002848003_c4700020 : Winning 26 0x2002848003 0xc4700020 :=
  nodePacked 16 2 false
    [(0x100030000000c, .force 13 49 (.force 12 14 (.force 17 19 (.fork 51 34 38)))),
    (0xfffeffdc090a7fd0, .force 48 32 (.fork 3 2 33))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002858003_d4700020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002858003_e4700020,
     True.intro⟩

public theorem win_2002888009_80c602080 : Winning 26 0x2002888009 0x80c602080 :=
  nodePacked 18 1 false
    [(0xfffeffd4f1105f76, .force 16 17 (.fork 48 32 33)),
    (0x20000, .force 1 2 (.force 10 5 (.force 33 48 (.force 41 45 (.force 9 57 (.force 8 11 (.fork 12 4 6))))))),
    (0x1000300000000, .force 2 1 (.force 34 50 (.fork 17 16 51)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20028c8009_80c612080,
     True.intro⟩

public theorem win_2002888009_80c610080 : Winning 26 0x2002888009 0x80c610080 :=
  nodePacked 31 1 false
    [(0x7fff77d731127f76, .fork 63 43 47),
    (0x8000880000000000, .force 5 10 (.force 13 49 (.fork 1 2 9)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082888009_80c650080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082888009_84c610080,
     True.intro⟩

public theorem win_2002888009_80c640080 : Winning 26 0x2002888009 0x80c640080 :=
  nodePacked 30 1 false
    [(0x400040000000626, .force 60 45 (.force 13 49 (.force 14 12 (.force 62 46 (.fork 63 43 61))))),
    (0xfbfdfbd731125950, .force 5 10 (.force 13 49 (.fork 1 2 9))),
    (0x2000000002000, .force 1 2 (.force 10 5 (.force 45 60 (.force 41 33 (.force 9 57 (.force 8 11 (.fork 12 4 6)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2038409001_100047212000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2038409001_1000c7202000,
     True.intro⟩

public theorem win_2002888009_84c600080 : Winning 26 0x2002888009 0x84c600080 :=
  nodePacked 18 1 false
    [(0xfffeffd4b1107f76, .force 16 17 (.fork 48 32 33)),
    (0x1000300020000, .force 1 2 (.force 13 49 (.fork 5 9 10)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20028c8009_84c610080,
     True.intro⟩

public theorem win_2002888009_88c600080 : Winning 26 0x2002888009 0x88c600080 :=
  nodePacked 16 1 false
    [(0xfffeffd471107f76, .force 18 17 (.fork 48 32 33)),
    (0x1000300020000, .force 5 10 (.force 13 49 (.fork 1 2 9)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002898009_88c640080,
     True.intro⟩

public theorem win_2002888009_8080004641000 : Winning 26 0x2002888009 0x8080004641000 :=
  nodePacked 30 1 false
    [(0x400040000010626, .force 31 27 (.force 29 28 (.force 13 49 (.fork 45 60 61)))),
    (0xfbf0f3df391249d0, .force 5 10 (.force 13 49 (.fork 1 2 9))),
    (0x7000000002000, .force 10 5 (.force 11 7 (.force 9 8 (.force 41 57 (.fork 45 33 60)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2038409001_1000400087200008,
     True.intro⟩

public theorem win_2002888009_8080044601000 : Winning 26 0x2002888009 0x8080044601000 :=
  nodePacked 18 1 false
    [(0xfff6f7dcb9106ff6, .force 16 17 (.fork 48 32 33)),
    (0x1000300030000, .force 31 27 (.force 1 2 (.force 5 10 (.fork 13 9 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002888009_8080084601000 : Winning 26 0x2002888009 0x8080084601000 :=
  nodePacked 16 1 false
    [(0xfff6f7dc79106ff6, .force 18 17 (.fork 48 32 33)),
    (0x1000300020000, .force 1 2 (.force 5 10 (.fork 13 9 49)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002898009_8080084641000,
     True.intro⟩

public theorem win_2002a08005_d000040008402000 : Winning 26 0x2002a08005 0xd000040008402000 :=
  nodePacked 61 1 false
    [(0x2, .fork 5 10 53),
    (0x8, .force 41 1 (.fork 5 10 53)),
    (0xffff9dff51f5ff0, .fork 1 3 41),
    (0x20000000000, .force 3 1 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a08005_e000040008402000 : Winning 26 0x2002a08005 0xe000040008402000 :=
  nodePacked 60 1 false
    [(0xfdffbdfd51d5bda, .force 29 17 (.fork 5 10 53)),
    (0x20000000000420, .force 29 17 (.force 30 45 (.force 31 28 (.fork 26 16 48)))),
    (0x20020000, .force 45 30 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00009_1000000040128880 : Winning 26 0x2002e00009 0x1000000040128880 :=
  nodePacked 45 1 false
    [(0x6fffd3dfbd0d7776, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.fork 41 33 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00009_1000200000128880 : Winning 26 0x2002e00009 0x1000200000128880 :=
  nodePacked 30 1 false
    [(0x6fffd3dfbd0d7776, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 5 53 (.fork 13 9 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00021_2000000410808a : Winning 26 0x2002e00021 0x2000000410808a :=
  nodePacked 11 2 false
    [(0x73de73df61077654, .force 42 63 (.force 59 8 (.force 27 43 (.fork 19 28 31)))),
    (0x401880098080100, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8800040000000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 51 34 (.fork 49 13 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00048_800400010b080 : Winning 26 0x2002e00048 0x800400010b080 :=
  nodePacked 14 0 false
    [(0x407, .force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))),
    (0x7ff7f31ff50f0b30, .force 63 43 (.force 2 10 (.fork 0 1 42))),
    (0x80000c0000000000, .force 2 10 (.force 41 60 (.fork 1 0 61)))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e04048_800400810b080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e04048_800c00010b080,
     True.intro⟩

public theorem win_2002e00048_8004008109080 : Winning 26 0x2002e00048 0x8004008109080 :=
  nodePacked 39 0 false
    [(0xcdd0fd1ff50f4d15, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 60 61)))),
    (0x2227000000000222, .force 43 63 (.force 47 35 (.force 42 32 (.fork 41 40 60)))),
    (0x1000020000000000, .force 13 49 (.force 5 53 (.force 1 9 (.force 0 2 (.fork 63 42 43)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200ae40008_b008004188000,
     True.intro⟩

public theorem win_2002e00048_800c000109080 : Winning 26 0x2002e00048 0x800c000109080 :=
  nodePacked 27 0 false
    [(0xfff7ff1f65070f37, .fork 19 28 31),
    (0x90084000, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 60 61))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ae00048_800c00010b080,
     True.intro⟩

public theorem win_2002e00404_400044004105000 : Winning 26 0x2002e00404 0x400044004105000 :=
  nodePacked 50 0 false
    [(0x6bfbab9b08000bfb, .force 17 29 (.force 19 28 (.fork 18 16 34))),
    (0x8000000000048000, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x10005000f10b0000, .force 34 18 (.force 5 53 (.force 0 15 (.force 13 49 (.fork 1 3 9)))))]
    [13, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402e04004_7444004100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402e04004_5444004100400,
     True.intro⟩

public theorem win_2002e00404_400044404101000 : Winning 26 0x2002e00404 0x400044404101000 :=
  nodePacked 46 0 false
    [(0x7b0abb8bf90fab0b, .force 5 53 (.force 7 52 (.fork 6 4 14))),
    (0x80f50010000000b0, .force 14 6 (.force 28 19 (.force 29 17 (.fork 30 31 62)))),
    (0x40, .force 13 49 (.force 5 53 (.force 0 15 (.fork 1 3 9))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600a00_2000e0002040101,
     True.intro⟩

public theorem win_2002e00404_400444004101000 : Winning 26 0x2002e00404 0x400444004101000 :=
  nodePacked 34 0 false
    [(0x29000000008021, .force 18 50 (.force 14 6 (.force 19 28 (.fork 17 16 29)))),
    (0x7bd6bb9bd90d2992, .force 14 6 (.force 5 53 (.force 0 15 (.fork 17 29 51)))),
    (0x8000000000000208, .force 29 17 (.force 6 14 (.force 50 18 (.force 7 52 (.fork 5 4 53))))),
    (0x24040, .force 50 18 (.force 5 53 (.force 0 15 (.force 13 49 (.fork 1 3 9)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402e00404_400444024101000,
     True.intro⟩

public theorem win_2002e00404_401044004104000 : Winning 26 0x2002e00404 0x401044004104000 :=
  nodePacked 50 0 false
    [(0x7bdabb9b0800bbfb, .force 17 29 (.force 19 28 (.fork 18 16 34))),
    (0x80000000d10d0000, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41))))),
    (0x400000020000, .force 34 18 (.force 19 28 (.force 7 52 (.force 39 55 (.force 27 31 (.force 15 51 (.fork 5 0 53))))))),
    (0x20000000, .force 19 28 (.force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.force 17 33 (.fork 18 16 34)))))))]
    [34, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402e04004_4444004101400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402e04004_4444024101000,
     True.intro⟩

public theorem win_2002e00404_401044404100000 : Winning 26 0x2002e00404 0x401044404100000 :=
  nodePacked 46 0 false
    [(0x8008000000000041, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41))))),
    (0x3bd6bb9b0900bbba, .force 14 6 (.force 28 19 (.force 29 17 (.fork 30 31 62)))),
    (0x40000000f00f0000, .force 13 49 (.force 14 6 (.force 15 12 (.fork 5 0 53))))]
    [14, 53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600a00_2080e0002040100,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600a00_2480e0002040000,
     True.intro⟩

public theorem win_2002e00404_401444004100000 : Winning 26 0x2002e00404 0x401444004100000 :=
  nodePacked 34 0 false
    [(0x8000020029001, .force 6 14 (.force 50 18 (.force 7 52 (.fork 5 4 53)))),
    (0x7bd2bb99d9096bd2, .force 50 18 (.force 17 29 (.force 0 51 (.fork 5 15 53)))),
    (0x8000000200000008, .force 53 5 (.force 18 50 (.force 14 6 (.force 19 28 (.fork 17 16 29))))),
    (0x4000000040020, .force 14 6 (.force 17 29 (.force 0 51 (.force 49 13 (.fork 1 3 33)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402e00404_400444024101000,
     True.intro⟩

public theorem win_2002e00404_421044004100000 : Winning 26 0x2002e00404 0x421044004100000 :=
  nodePacked 63 0 false
    [(0x31140b000000000b, .force 14 6 (.force 19 28 (.force 31 27 (.force 15 47 (.fork 13 12 49))))),
    (0x4acab09bf90fbbf0, .force 3 43 (.force 41 60 (.fork 1 0 61)))]
    [14, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20c06201200_8200446120000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20c06201200_820044e020000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20c06201200_8200447020000000,
     True.intro⟩

public theorem win_2002e00801_1000000040128088 : Winning 26 0x2002e00801 0x1000000040128088 :=
  nodePacked 45 1 false
    [(0x2223020200042222, .force 19 28 (.force 42 63 (.force 62 2 (.force 59 8 (.fork 27 31 43))))),
    (0xcddcddddbd095554, .force 13 49 (.force 5 53 (.force 41 33 (.fork 1 9 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00801_1000200000128088 : Winning 26 0x2002e00801 0x1000200000128088 :=
  nodePacked 30 1 false
    [(0xeffedfdd20007776, .force 26 18 (.force 27 24 (.fork 19 28 31))),
    (0x940d0000, .force 13 49 (.force 42 63 (.force 47 32 (.force 8 59 (.force 9 10 (.fork 5 1 53)))))),
    (0x1000209000000, .force 28 19 (.force 31 29 (.fork 26 16 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00a00_8000020084108008 : Winning 26 0x2002e00a00 0x8000020084108008 :=
  nodePacked 47 0 false
    [(0x77ff79de790f70f7, .force 42 32 (.fork 8 10 59)),
    (0x800040100000500, .force 13 49 (.fork 5 1 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00a00_8000820004108008 : Winning 26 0x2002e00a00 0x8000820004108008 :=
  nodePacked 31 0 false
    [(0x7fff7ddf610775f7, .fork 19 27 28),
    (0x18080000, .force 13 49 (.fork 5 1 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e01040_8000404420100008 : Winning 26 0x2002e01040 0x8000404420100008 :=
  nodePacked 42 0 false
    [(0x7fcfbb8bdd0fef07, .force 7 52 (.fork 5 4 53)),
    (0x300010000000b0, .force 2 62 (.force 14 10 (.fork 13 15 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e01040_8000444020100008 : Winning 26 0x2002e01040 0x8000444020100008 :=
  nodePacked 34 0 false
    [(0x7fcfbb8bdd0fef07, .force 7 52 (.fork 5 4 53)),
    (0x300010000000b0, .force 19 28 (.force 13 49 (.force 31 27 (.force 15 14 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e04004_1044004100402 : Winning 26 0x2002e04004 0x1044004100402 :=
  nodePacked 58 0 false
    [(0xbfc3b9909000bf9, .force 29 17 (.force 28 19 (.force 30 31 (.force 46 62 (.force 12 63 (.fork 13 15 49)))))),
    (0x9002000000001000, .force 19 28 (.force 17 29 (.force 53 5 (.force 52 7 (.force 54 55 (.force 50 62 (.fork 18 16 34))))))),
    (0x2000, .force 7 52 (.force 29 17 (.force 28 19 (.force 30 31 (.force 46 62 (.force 63 12 (.force 3 43 (.force 15 11 (.fork 60 41 45))))))))),
    (0x8000, .force 29 17 (.force 52 7 (.force 28 19 (.force 30 31 (.force 46 62 (.force 63 12 (.force 3 43 (.force 41 60 (.force 33 45 (.force 57 9 (.force 59 56 (.force 55 51 (.fork 53 5 54))))))))))))),
    (0x90090000, .force 53 5 (.force 29 17 (.force 52 7 (.force 54 55 (.force 62 50 (.force 46 30 (.force 63 12 (.force 3 43 (.fork 60 41 61))))))))),
    (0x6000800200060000, .force 19 28 (.force 7 52 (.force 39 55 (.force 27 31 (.force 15 51 (.fork 13 12 49)))))),
    (0x60000000, .force 19 28 (.force 7 52 (.force 39 55 (.force 53 5 (.force 13 49 (.force 15 12 (.fork 27 31 51)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_28000107440000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_28000147400000,
     True.intro⟩

public theorem win_2002e04004_1044404100002 : Winning 26 0x2002e04004 0x1044404100002 :=
  nodePacked 46 0 false
    [(0xbbfebb9b0905bbf9, .force 28 19 (.force 30 62 (.fork 29 17 31))),
    (0x40000000f00a0000, .force 5 53 (.force 7 52 (.fork 6 4 10))),
    (0x400000000000000, .force 10 6 (.force 28 19 (.force 30 62 (.fork 29 17 31))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600900_80e0002040280,
     True.intro⟩

public theorem win_2002e04004_1444004100002 : Winning 26 0x2002e04004 0x1444004100002 :=
  nodePacked 34 0 false
    [(0xfbf0bb9bc800bbf9, .force 18 50 (.force 19 28 (.fork 17 16 29))),
    (0xe0000310f0000, .force 5 53 (.force 7 52 (.fork 6 4 10))),
    (0x400000000000000, .force 10 6 (.force 19 28 (.force 18 50 (.fork 17 16 29))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402e04004_1444004100402,
     True.intro⟩

public theorem win_2002e04004_4044004101400 : Winning 26 0x2002e04004 0x4044004101400 :=
  nodePacked 58 0 false
    [(0x8000000200008001, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2202220020022002, .force 19 28 (.force 7 52 (.force 55 39 (.force 53 5 (.force 63 48 (.force 51 59 (.fork 3 35 43))))))),
    (0x59d99999d90d0bd8, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x20000000000020, .force 7 52 (.force 17 29 (.force 49 13 (.force 1 33 (.force 3 0 (.force 15 11 (.fork 41 60 61)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_10200000074c0000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_1020000047480000,
     True.intro⟩

public theorem win_2002e04004_4044404101000 : Winning 26 0x2002e04004 0x4044404101000 :=
  nodePacked 46 0 false
    [(0xbbbbbb9b0905abfb, .force 28 19 (.force 30 62 (.fork 29 17 31))),
    (0x44400000f00a0000, .force 10 6 (.force 13 49 (.force 5 53 (.force 0 15 (.fork 1 3 9)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600900_8000e0002040201,
     True.intro⟩

public theorem win_2002e04004_4444004101000 : Winning 26 0x2002e04004 0x4444004101000 :=
  nodePacked 34 0 false
    [(0x7b0bbb8bd90fab0b, .force 5 53 (.force 7 52 (.fork 6 4 10))),
    (0x80d00010000000d0, .force 29 17 (.force 13 49 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x400000000000020, .force 10 6 (.force 7 52 (.force 19 28 (.force 27 31 (.force 39 55 (.force 51 15 (.fork 17 0 29))))))),
    (0x20000000000000, .force 7 52 (.force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.force 5 9 (.fork 6 4 10)))))))]
    [10, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402e04004_4444004101400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402e04004_4444024101000,
     True.intro⟩

public theorem win_2002e04004_5044004100400 : Winning 26 0x2002e04004 0x5044004100400 :=
  nodePacked 58 0 false
    [(0xd8d88091d90993d1, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x2203b0a0000082a, .force 7 52 (.force 29 17 (.force 28 19 (.force 30 31 (.force 46 62 (.force 12 63 (.fork 13 15 49))))))),
    (0x2000000000002000, .force 19 28 (.force 7 52 (.force 39 55 (.force 27 31 (.force 51 15 (.force 3 35 (.force 0 1 (.fork 17 29 34)))))))),
    (0x100000000060000, .force 49 13 (.force 53 5 (.force 57 61 (.force 52 7 (.force 54 55 (.force 60 51 (.fork 41 3 9)))))))]
    [29, 34, 46, 49] (by decide +kernel)
    ⟨moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_108808004100b_800880020c008014),
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_280000074c0000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_28000047480000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26018210020_28000807480000,
     True.intro⟩

public theorem win_2002e04004_5044404100000 : Winning 26 0x2002e04004 0x5044404100000 :=
  nodePacked 46 0 false
    [(0x6a00bb8bf90fbb0b, .force 5 53 (.force 7 52 (.fork 6 4 10))),
    (0x91b80010000000f0, .force 49 13 (.force 28 19 (.force 30 62 (.fork 29 17 31)))),
    (0x440000000000000, .force 10 6 (.force 28 19 (.force 29 17 (.fork 30 31 62))))]
    [10, 49] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600900_8080e0002040200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600900_8880e0002040000,
     True.intro⟩

public theorem win_2002e04004_5444004100000 : Winning 26 0x2002e04004 0x5444004100000 :=
  nodePacked 34 0 false
    [(0x6a00bb8bf90fbb0b, .force 5 53 (.force 7 52 (.fork 6 4 10))),
    (0x15f00010000000b0, .force 10 6 (.force 17 29 (.force 0 51 (.force 49 13 (.fork 1 3 33))))),
    (0x8008000000000040, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33)))))]
    [10, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402e04004_5444004100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402e04004_7444004100000,
     True.intro⟩

public theorem win_2002e04004_7044004100000 : Winning 26 0x2002e04004 0x7044004100000 :=
  nodePacked 51 0 false
    [(0x4800bb8bf90fbb0b, .force 7 52 (.force 5 53 (.fork 6 4 10))),
    (0xb3f00010000000f0, .force 19 28 (.force 3 35 (.force 0 1 (.fork 17 29 34)))),
    (0x400000000000000, .force 10 6 (.force 19 28 (.force 3 35 (.force 17 29 (.fork 0 1 34)))))]
    [10, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20906208200_8200846480000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20906208200_820084e080000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20906208200_8200847080000000,
     True.intro⟩

public theorem win_2002e08040_70000004100088 : Winning 26 0x2002e08040 0x70000004100088 :=
  nodePacked 55 0 false
    [(0xdd05ff8ff90f0f27, .force 13 49 (.force 12 14 (.fork 38 4 51))),
    (0x2202004000007000, .force 19 28 (.force 31 27 (.force 63 47 (.force 42 0 (.fork 59 8 51))))),
    (0x8001000000000, .force 4 38 (.force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a630008_80200b1180000,
     True.intro⟩

public theorem win_2002e08040_e0000004100088 : Winning 26 0x2002e08040 0xe0000004100088 :=
  nodePacked 52 0 false
    [(0x80000001, .force 28 19 (.force 13 49 (.force 12 14 (.force 60 44 (.force 45 30 (.fork 29 17 61)))))),
    (0xcd05ded709005f36, .force 29 17 (.force 28 19 (.force 30 31 (.force 45 60 (.fork 13 49 61))))),
    (0x2202000000002000, .force 29 17 (.force 28 19 (.force 30 31 (.force 60 45 (.force 12 44 (.force 48 56 (.force 36 24 (.fork 38 39 51)))))))),
    (0x10082108700f0000, .force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e08040_8000004010110028 : Winning 26 0x2002e08040 0x8000004010110028 :=
  nodePacked 24 0 false
    [(0x7ffeff9fe00e7f97, .fork 26 27 48),
    (0x1000004000000, .force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 42 62 (.force 8 59 (.force 40 56 (.force 41 43 (.fork 45 33 61))))))))),
    (0x8000000, .force 13 49 (.force 12 14 (.fork 48 26 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e08040_8000004011100028 : Winning 26 0x2002e08040 0x8000004011100028 :=
  nodePacked 16 0 false
    [(0x7ffeff9f680e7f97, .fork 26 31 48),
    (0x4000000, .force 7 52 (.force 39 55 (.force 17 29 (.force 19 18 (.fork 27 31 51))))),
    (0x80000000, .force 7 52 (.force 13 49 (.force 12 14 (.force 26 48 (.force 29 17 (.force 39 55 (.force 45 61 (.fork 30 18 60)))))))),
    (0x1000000000000, .force 7 52 (.force 13 49 (.force 12 14 (.force 26 31 (.force 29 17 (.force 39 55 (.force 45 61 (.fork 30 18 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e40200_8000000024101048 : Winning 26 0x2002e40200 0x8000000024101048 :=
  nodePacked 46 0 false
    [(0x7fddbfdfd90bcd95, .force 13 49 (.fork 5 1 53)),
    (0x22000000002022, .force 7 52 (.force 28 19 (.force 41 57 (.force 45 33 (.force 44 47 (.force 55 39 (.fork 38 4 35)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
