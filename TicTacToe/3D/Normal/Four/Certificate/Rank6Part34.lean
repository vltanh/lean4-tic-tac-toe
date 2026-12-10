module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200408a008_1000072400000 : Winning 27 0x200408a008 0x1000072400000 :=
  nodePacked 31 0 false
    [(0x7ffe77df01155ff7, .force 63 47 (.fork 23 27 43)),
    (0x8000880008820000, .force 21 16 (.force 12 14 (.force 9 6 (.fork 5 1 53))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2084009090_8100c000e00000,
     True.intro⟩

public theorem win_200408a008_10000d2400000 : Winning 27 0x200408a008 0x10000d2400000 :=
  nodePacked 29 0 false
    [(0xdefedddd09b75777, .force 11 7 (.force 45 61 (.fork 41 33 56))),
    (0x2100220200000880, .force 51 35 (.force 39 27 (.force 38 36 (.fork 14 12 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200420000b_24800008804 : Winning 27 0x200420000b 0x24800008804 :=
  nodePacked 44 4 false
    [(0x7ffe69967bde77f0, .force 16 31 (.force 32 48 (.fork 42 47 63))),
    (0x8001800180010000, .force 5 53 (.force 9 13 (.force 12 6 (.force 4 8 (.force 60 28 (.force 20 40 (.force 22 23 (.fork 52 7 36)))))))),
    (0x40000000000, .force 16 31 (.force 5 53 (.force 48 32 (.force 33 18 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200420000b_124000008804 : Winning 27 0x200420000b 0x124000008804 :=
  nodePacked 35 4 false
    [(0x7ffe69967bde77f0, .force 16 31 (.force 32 48 (.fork 42 47 63))),
    (0x8001840180010000, .force 51 19 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200019_1000020040448000 : Winning 27 0x2004200019 0x1000020040448000 :=
  nodePacked 45 1 false
    [(0xefdfdddfbb9b6c06, .force 12 8 (.force 5 53 (.fork 6 7 9))),
    (0x200000000013e0, .force 16 31 (.force 32 48 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200019_1101020000400800 : Winning 27 0x2004200019 0x1101020000400800 :=
  nodePacked 52 1 false
    [(0xee6efd0ffb8ff7e6, .force 38 55 (.fork 36 20 39)),
    (0x8000d000100000, .force 5 53 (.force 10 15 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004201088_800400b008000 : Winning 27 0x2004201088 0x800400b008000 :=
  nodePacked 39 0 false
    [(0xffd7ff1ff0df6d07, .force 5 53 (.fork 6 4 9)),
    (0x20000000000270, .force 22 52 (.fork 23 20 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004201088_d004002004000 : Winning 27 0x2004201088 0xd004002004000 :=
  nodePacked 49 0 false
    [(0x7bd0ff9ff9dfad07, .force 5 53 (.fork 6 4 9)),
    (0x8420000000000270, .force 22 52 (.force 11 15 (.fork 41 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042080c0_1024800000410 : Winning 27 0x20042080c0 0x1024800000410 :=
  nodePacked 44 0 false
    [(0xeeeecd85ab8b6127, .force 22 52 (.force 30 18 (.force 60 45 (.force 12 28 (.fork 3 9 11))))),
    (0x210000a08, .force 31 16 (.force 47 63 (.force 45 46 (.force 22 52 (.fork 30 18 60))))),
    (0x1110201040541000, .force 31 16 (.force 63 47 (.force 3 11 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042080c0_1124000000410 : Winning 27 0x20042080c0 0x1124000000410 :=
  nodePacked 35 0 false
    [(0x77766517f3577027, .force 3 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x8000000080808, .force 22 52 (.force 31 16 (.force 47 63 (.force 39 43 (.fork 23 20 55))))),
    (0x8880888008800300, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.fork 3 11 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208208_21000002480400 : Winning 27 0x2004208208 0x21000002480400 :=
  nodePacked 28 0 false
    [(0xc001e0070001, .force 11 7 (.force 41 56 (.force 1 61 (.force 13 5 (.fork 12 6 14))))),
    (0x7bde3fde099069b6, .force 31 16 (.force 63 47 (.force 29 30 (.fork 12 6 46)))),
    (0x1040, .force 11 7 (.force 31 16 (.force 30 29 (.force 41 56 (.fork 45 33 60)))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004289040_421000012400400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004289040_8021000012400400,
     True.intro⟩

public theorem win_2004208208_21000012400400 : Winning 27 0x2004208208 0x21000012400400 :=
  nodePacked 19 0 false
    [(0x7bd67757611679f7, .force 51 35 (.force 27 39 (.fork 31 16 23))),
    (0x8888888810000, .force 11 7 (.force 41 56 (.force 1 61 (.force 13 5 (.fork 12 6 14)))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004288208_421000012400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004288208_8021000012400400,
     True.intro⟩

public theorem win_2004208208_421000002400400 : Winning 27 0x2004208208 0x421000002400400 :=
  nodePacked 63 0 false
    [(0x7bde7fdf699679f7, .fork 31 16 47),
    (0x800080010000, .force 11 7 (.force 41 56 (.force 1 61 (.fork 0 2 42))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006809008_1029001200002,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006809008_2001029001200000,
     True.intro⟩

public theorem win_2004208208_8001000002480400 : Winning 27 0x2004208208 0x8001000002480400 :=
  nodePacked 28 0 false
    [(0xacefddfe9975155, .force 11 7 (.force 41 56 (.force 1 61 (.fork 5 13 53)))),
    (0x61100200000028a2, .force 12 6 (.force 60 44 (.force 30 45 (.fork 31 16 29)))),
    (0x1400000000000000, .force 53 5 (.force 12 6 (.force 14 13 (.force 7 11 (.force 38 50 (.force 39 36 (.fork 55 4 23)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004289040_8021000012400400,
     True.intro⟩

public theorem win_2004208208_8001000012400400 : Winning 27 0x2004208208 0x8001000012400400 :=
  nodePacked 19 0 false
    [(0x7bd67757611679f7, .force 51 35 (.force 27 39 (.fork 31 16 23))),
    (0x8888888810000, .force 11 7 (.force 41 56 (.force 1 61 (.fork 5 13 53)))),
    (0x400000000000000, .force 53 5 (.force 51 35 (.force 27 39 (.fork 31 16 23))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004288208_8021000012400400,
     True.intro⟩

public theorem win_2004208208_8021000002400400 : Winning 27 0x2004208208 0x8021000002400400 :=
  nodePacked 58 0 false
    [(0x8ccfddfe9970105, .force 11 7 (.force 41 56 (.force 1 61 (.force 13 5 (.fork 12 6 14))))),
    (0x5010000000007072, .force 31 16 (.force 11 7 (.force 56 41 (.force 59 57 (.force 27 43 (.force 51 39 (.fork 19 23 35))))))),
    (0x2300020000000880, .force 16 31 (.force 12 6 (.force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.force 19 35 (.force 17 18 (.force 0 34 (.force 2 1 (.fork 4 8 55))))))))))),
    (0x2000000000000, .force 12 6 (.force 11 7 (.force 41 56 (.force 14 13 (.force 45 33 (.force 60 30 (.force 28 44 (.force 16 31 (.force 20 24 (.force 50 38 (.force 54 62 (.force 57 51 (.force 1 61 (.fork 0 2 40))))))))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2224409000_1204000240018,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2224409000_81204000240008,
     True.intro⟩

public theorem win_2004210005_40180400402 : Winning 27 0x2004210005 0x40180400402 :=
  nodePacked 38 3 false
    [(0xfff0fb987b983bf8, .force 50 14 (.force 34 18 (.force 51 17 (.fork 48 15 49)))),
    (0xf00060006c000, .force 4 55 (.force 36 39 (.force 20 52 (.force 53 5 (.force 8 12 (.force 24 28 (.fork 40 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004210005_40180400408 : Winning 27 0x2004210005 0x40180400408 :=
  nodePacked 60 1 false
    [(0x6eee70ce6a8e6262, .force 48 15 (.force 52 56 (.force 20 40 (.force 36 4 (.fork 24 12 28))))),
    (0xb1011101110, .force 53 5 (.force 48 15 (.force 52 56 (.force 54 55 (.force 63 58 (.force 57 51 (.fork 61 49 62))))))),
    (0x8111800000008880, .force 20 40 (.force 24 28 (.force 25 27 (.force 13 49 (.force 29 17 (.force 61 45 (.force 5 53 (.fork 1 9 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004230001_840180108000 : Winning 27 0x2004230001 0x840180108000 :=
  nodePacked 63 1 false
    [(0x77773b9009cc6fee, .force 25 29 (.force 51 34 (.force 55 59 (.fork 38 4 12)))),
    (0x880404872001010, .force 34 51 (.force 53 5 (.force 48 58 (.force 18 19 (.force 3 33 (.fork 2 1 50)))))),
    (0x8000600000000, .force 5 53 (.force 18 19 (.force 22 30 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 29 25 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004230001_8000040180108000 : Winning 27 0x2004230001 0x8000040180108000 :=
  nodePacked 47 1 false
    [(0x2020270000002, .force 18 19 (.force 34 51 (.force 50 2 (.force 38 14 (.force 39 36 (.force 53 5 (.force 55 4 (.force 52 54 (.fork 7 22 23))))))))),
    (0x5ddd39dc09cc0ddc, .force 53 5 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x2220400002007220, .force 18 19 (.force 22 30 (.force 34 51 (.force 2 50 (.force 3 1 (.force 48 33 (.force 52 7 (.fork 60 41 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004240009_60200028002 : Winning 27 0x2004240009 0x60200028002 :=
  nodePacked 49 2 false
    [(0xeffdd0dd20005ff4, .force 31 16 (.force 22 30 (.force 23 20 (.force 27 19 (.fork 25 13 24))))),
    (0x9b092000, .force 5 53 (.force 22 30 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))),
    (0x1000200040d00000, .force 16 31 (.force 48 32 (.force 51 50 (.force 25 13 (.force 12 38 (.fork 24 27 36))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004404029_10e0000000444,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004404029_1070000000444,
     True.intro⟩

public theorem win_2004240009_70200008002 : Winning 27 0x2004240009 0x70200008002 :=
  nodePacked 43 2 false
    [(0x6ffdd0ddbb097ff4, .force 22 30 (.fork 23 20 63)),
    (0x1000200040500000, .force 53 5 (.force 63 23 (.force 48 58 (.fork 16 31 32)))),
    (0x8000000000800000, .force 22 30 (.force 53 5 (.force 52 7 (.force 55 54 (.force 4 38 (.force 36 20 (.force 12 8 (.force 24 48 (.force 25 27 (.force 19 28 (.fork 17 16 29)))))))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406001021_1444000000700,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406001021_1444000000d00,
     True.intro⟩

public theorem win_2004240009_e0200008002 : Winning 27 0x2004240009 0xe0200008002 :=
  nodePacked 40 2 false
    [(0xeffdd0ddbb097ff4, .force 20 60 (.fork 22 23 30)),
    (0x1000000040500000, .force 16 31 (.force 32 48 (.force 36 44 (.force 38 39 (.force 50 14 (.force 17 19 (.fork 34 2 51))))))),
    (0x200000800000, .force 22 30 (.force 60 20 (.force 52 7 (.force 48 56 (.fork 16 31 32)))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2405201001_445000108010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2405201001_10445000008010,
     True.intro⟩

public theorem win_2004240009_2060200008002 : Winning 27 0x2004240009 0x2060200008002 :=
  nodePacked 17 2 false
    [(0xfffdf0dd7bd07ff4, .fork 16 19 31),
    (0x80090000, .force 5 53 (.force 22 30 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004260009_2070200008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004260009_20e0200008002,
     True.intro⟩

public theorem win_2004240009_2000060200020002 : Winning 27 0x2004240009 0x2000060200020002 :=
  nodePacked 49 2 false
    [(0xdfdcf0ddfbd97bd4, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 16 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 25 13 19)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004404029_40000e0000000444,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004404029_4000070000000444,
     True.intro⟩

public theorem win_2004240009_2000070200000002 : Winning 27 0x2004240009 0x2000070200000002 :=
  nodePacked 43 2 false
    [(0xdfdcf0ddfbd97bd4, .force 15 48 (.fork 5 10 53)),
    (0x21000000008420, .force 22 30 (.fork 23 20 63))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406001021_800444000000700,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406001021_800444000000d00,
     True.intro⟩

public theorem win_2004240009_20000e0200000002 : Winning 27 0x2004240009 0x20000e0200000002 :=
  nodePacked 40 2 false
    [(0xcffdf0ddbb09fff4, .force 22 30 (.fork 20 23 60)),
    (0x1000000040d00000, .force 15 48 (.fork 5 10 53))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2405201001_80445000100010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2405201001_90445000000010,
     True.intro⟩

public theorem win_2004240009_2002060200000002 : Winning 27 0x2004240009 0x2002060200000002 :=
  nodePacked 17 2 false
    [(0xdfddf0dd7bd0ddd4, .force 53 5 (.fork 16 19 31)),
    (0x80092220, .force 22 30 (.force 7 52 (.fork 15 11 48)))]
    [40, 43, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004260009_2002070200000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004260009_20020e0200000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004260009_2022060200000002,
     True.intro⟩

public theorem win_2004240009_8000020200420002 : Winning 27 0x2004240009 0x8000020200420002 :=
  nodePacked 49 2 false
    [(0x7ffc7ddc7b987ff4, .force 16 31 (.fork 48 15 32)),
    (0x8000, .force 25 13 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 50 48 (.fork 38 12 14))))))),
    (0x800180010000, .force 5 53 (.fork 15 10 48)),
    (0x1000000000000, .force 25 13 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004240009_8001020200420000 : Winning 27 0x2004240009 0x8001020200420000 :=
  nodePacked 25 1 false
    [(0x22, .force 49 13 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36))))))),
    (0x4404040000002204, .force 53 5 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36))))))),
    (0x3bd0f9ddf999ddd0, .force 1 2 (.force 13 49 (.fork 5 9 53))),
    (0x2000000000000, .force 1 2 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36))))))),
    (0x8000000000000, .force 2 1 (.force 49 13 (.force 27 24 (.force 31 16 (.force 23 19 (.force 50 34 (.force 38 14 (.force 55 4 (.fork 39 7 36)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2005601001_8021005002100000,
     True.intro⟩

public theorem win_2004240081_20200408808 : Winning 27 0x2004240081 0x20200408808 :=
  nodePacked 60 1 false
    [(0x6ffe79dc7b9a7776, .force 16 31 (.force 32 48 (.fork 42 47 63))),
    (0x8001840180010000, .force 5 53 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 20 40 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280003_d2440000 : Winning 27 0x2004280003 0xd2440000 :=
  nodePacked 29 2 false
    [(0xffdeffdf09937bdc, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 3 2 (.force 41 61 (.force 11 56 (.force 42 63 (.force 47 32 (.force 35 51 (.fork 43 39 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280011_1b410000 : Winning 27 0x2004280011 0x1b410000 :=
  nodePacked 20 1 false
    [(0xff6fff0fe086ffee, .force 36 52 (.fork 38 39 55)),
    (0x9000d000000000, .force 5 53 (.fork 15 10 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440040a_2000220000202040 : Winning 27 0x200440040a 0x2000220000202040 :=
  nodePacked 29 0 false
    [(0xdfeedddfdb9f5335, .force 7 52 (.fork 15 11 48)),
    (0x11000000008880, .force 2 0 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440040a_2000220020200040 : Winning 27 0x200440040a 0x2000220020200040 :=
  nodePacked 13 0 false
    [(0x4400040000020005, .force 25 49 (.force 7 52 (.fork 15 11 48))),
    (0x9bffd9dfd99ddbb0, .force 2 0 (.fork 42 58 62))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440240a_2000220022200040,
     True.intro⟩

public theorem win_2004400418_8000d000200080 : Winning 27 0x2004400418 0x8000d000200080 :=
  nodePacked 23 0 false
    [(0xff7eff0dbb1b7b67, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 41 60 (.force 42 58 (.fork 43 40 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400418_b0004000200020 : Winning 27 0x2004400418 0xb0004000200020 :=
  nodePacked 54 0 false
    [(0xff0eff9dbb9b7bc7, .force 18 30 (.fork 48 15 33)),
    (0x240048000, .force 42 58 (.force 2 62 (.force 0 1 (.force 12 8 (.fork 6 9 14))))),
    (0x1000000000000, .force 30 18 (.force 60 41 (.force 51 57 (.force 15 45 (.force 27 39 (.force 25 24 (.fork 19 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440100c_800d002008000 : Winning 27 0x200440100c 0x800d002008000 :=
  nodePacked 27 0 false
    [(0xbbb3fb0ff1bf29b3, .force 42 62 (.force 10 58 (.fork 6 9 14))),
    (0x4444040000004640, .force 52 7 (.force 18 30 (.force 48 33 (.fork 60 41 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440100c_b004002002000 : Winning 27 0x200440100c 0xb004002002000 :=
  nodePacked 50 0 false
    [(0xfff0ff9bb9bbcff3, .fork 18 30 34),
    (0x440040000, .force 42 62 (.force 10 58 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004401401_1000002220060 : Winning 27 0x2004401401 0x1000002220060 :=
  nodePacked 29 1 false
    [(0x33debbdd9990aa82, .force 4 8 (.force 30 18 (.force 46 63 (.force 62 14 (.fork 42 2 58))))),
    (0xcc204402400d4004, .force 8 4 (.force 7 52 (.force 11 9 (.force 3 15 (.fork 41 56 60))))),
    (0x118, .force 7 52 (.force 63 46 (.force 42 58 (.force 47 32 (.force 31 15 (.fork 30 18 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004401401_1000022200060 : Winning 27 0x2004401401 0x1000022200060 :=
  nodePacked 17 1 false
    [(0x3b90fbdb9999ea8a, .force 4 8 (.force 42 58 (.force 2 62 (.force 34 51 (.fork 18 30 50))))),
    (0xc46e040440040004, .force 7 52 (.force 8 4 (.force 11 9 (.force 3 15 (.fork 41 56 60))))),
    (0x110, .force 7 52 (.force 18 30 (.force 34 51 (.force 42 58 (.fork 2 50 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004405001_8000840100208000 : Winning 27 0x2004405001 0x8000840100208000 :=
  nodePacked 31 1 false
    [(0x444400400000064e, .force 4 8 (.force 30 18 (.force 28 29 (.force 25 19 (.force 24 27 (.force 60 44 (.fork 20 16 40))))))),
    (0x3bbb7b9e7b9f29b0, .force 38 50 (.force 6 54 (.force 2 10 (.fork 3 1 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004405001_8021040000200020 : Winning 27 0x2004405001 0x8021040000200020 :=
  nodePacked 58 1 false
    [(0x7bd07b9f799f0fde, .force 38 50 (.force 13 15 (.fork 25 49 51))),
    (0xa80008200a000, .force 30 18 (.force 62 46 (.fork 50 38 54))),
    (0x4004000000000, .force 7 52 (.force 15 13 (.force 30 18 (.force 3 11 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408208_1025000000840 : Winning 27 0x2004408208 0x1025000000840 :=
  nodePacked 35 0 false
    [(0x7b46750772376537, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 52 55))))),
    (0x80b0888008000080, .force 18 30 (.force 19 51 (.force 16 17 (.force 21 31 (.force 20 23 (.fork 28 24 25)))))),
    (0x800000, .force 18 30 (.force 19 51 (.force 16 17 (.force 21 31 (.force 5 53 (.force 0 10 (.fork 1 2 13))))))),
    (0x400000080000000, .force 7 52 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))]
    [12, 19, 24, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804408208_1025000001840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804408208_1025000080840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804408208_1025001000840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804408208_9025000000840,
     True.intro⟩

public theorem win_2004408208_1064000000840 : Winning 27 0x2004408208 0x1064000000840 :=
  nodePacked 51 0 false
    [(0xfff6a003e0b765b7, .force 27 39 (.force 25 24 (.fork 19 28 35))),
    (0x101013001000, .force 35 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 52 55))))),
    (0x8008080000, .force 30 18 (.force 52 7 (.force 60 45 (.force 54 57 (.force 55 53 (.force 63 59 (.force 43 23 (.force 31 47 (.force 29 28 (.force 46 12 (.fork 62 14 61)))))))))))]
    [34, 35, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6024009001_1470002002000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6024009001_1460002002100,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6024009001_201460002002000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6024009001_1460002002200,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6024009001_14e0002002000,
     True.intro⟩

public theorem win_2004408410_81004000a00080 : Winning 27 0x2004408410 0x81004000a00080 :=
  nodePacked 39 0 false
    [(0x800000b001121, .force 30 18 (.force 42 58 (.force 45 60 (.force 62 2 (.force 46 14 (.fork 47 32 44)))))),
    (0xff70ff1ff01f0a4e, .force 0 5 (.force 12 8 (.force 13 14 (.force 25 49 (.fork 27 24 51))))),
    (0x6000000006000, .force 0 5 (.force 8 12 (.force 42 58 (.force 25 59 (.fork 27 24 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440a020_2001040002004100 : Winning 27 0x200440a020 0x2001040002004100 :=
  nodePacked 59 0 false
    [(0xc7eed9ddb9bb1657, .force 30 18 (.force 60 45 (.force 7 52 (.fork 3 11 41)))),
    (0x1010020000000888, .force 21 53 (.force 31 16 (.force 63 47 (.force 23 20 (.force 27 19 (.fork 51 39 55)))))),
    (0x200240040000, .force 9 1 (.force 7 52 (.force 3 11 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440a020_2801040002004000 : Winning 27 0x200440a020 0x2801040002004000 :=
  nodePacked 8 0 false
    [(0x401, .force 30 18 (.force 60 45 (.force 7 52 (.fork 3 11 41)))),
    (0x20000200a02, .force 0 10 (.force 7 52 (.fork 4 6 12))),
    (0xd7fef9dff99f10dc, .force 9 1 (.fork 10 0 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440c400_4001044400002000 : Winning 27 0x200440c400 0x4001044400002000 :=
  nodePacked 46 0 false
    [(0x8008000100230075, .force 7 52 (.force 3 11 (.force 60 41 (.fork 30 18 45)))),
    (0x2ee6bb9afb9c1b0a, .force 7 52 (.force 5 0 (.fork 6 2 4))),
    (0x1110000000000080, .force 18 30 (.force 5 0 (.force 21 53 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440c400_4001444000002000 : Winning 27 0x200440c400 0x4001444000002000 :=
  nodePacked 34 0 false
    [(0xbffabb9bbbbb1bbb, .force 18 30 (.fork 2 6 50)),
    (0x4000040040044, .force 7 52 (.force 3 11 (.force 5 0 (.force 21 53 (.force 23 20 (.force 63 43 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004414001_200400200b000 : Winning 27 0x2004414001 0x200400200b000 :=
  nodePacked 51 1 false
    [(0xeff5df9bb9b00ffe, .force 18 30 (.fork 17 19 34)),
    (0x10002004400e0000, .force 21 31 (.force 32 48 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004428400_1000072200000 : Winning 27 0x2004428400 0x1000072200000 :=
  nodePacked 31 0 false
    [(0x7bde7bde099d7bff, .force 42 58 (.fork 47 32 63)),
    (0x8420840100000000, .force 0 5 (.force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004428400_10000e2200000 : Winning 27 0x2004428400 0x10000e2200000 :=
  nodePacked 28 0 false
    [(0xc420040000000021, .force 7 52 (.force 3 11 (.force 60 41 (.force 12 44 (.force 14 13 (.fork 6 2 9)))))),
    (0x111000000000088e, .force 0 5 (.force 58 42 (.force 51 34 (.force 39 27 (.force 38 36 (.force 50 14 (.fork 54 6 62))))))),
    (0x2acefbdf099d7350, .force 0 5 (.force 7 52 (.force 3 11 (.force 42 58 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004480208_700020202000000 : Winning 27 0x2004480208 0x700020202000000 :=
  nodePacked 59 0 false
    [(0xe0eefdddf9b77577, .force 7 52 (.fork 15 11 48)),
    (0x1011000000008880, .force 51 35 (.force 63 55 (.force 23 43 (.force 31 27 (.fork 21 16 20)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004480208_b00020202000000 : Winning 27 0x2004480208 0xb00020202000000 :=
  nodePacked 58 0 false
    [(0xe0eef9ddf9b77477, .force 7 52 (.fork 15 11 48)),
    (0x1011000000008980, .force 42 10 (.force 62 2 (.force 6 12 (.fork 54 38 50))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6224001010_2020003220002,
     True.intro⟩

public theorem win_2004600014_b000000000000b : Winning 27 0x2004600014 0xb000000000000b :=
  nodePacked 54 5 false
    [(0xbb0ffb9ffb9fbba0, .force 6 38 (.force 10 14 (.fork 42 58 62))),
    (0x4400044000004440, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_40000088a1 : Winning 27 0x2004600018 0x40000088a1 :=
  nodePacked 10 1 false
    [(0xeffedd9cbb9a7346, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x200340050000, .force 23 20 (.force 42 58 (.force 43 63 (.fork 41 40 60)))),
    (0x1001020000000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_b0000000000007 : Winning 27 0x2004600018 0xb0000000000007 :=
  nodePacked 54 5 false
    [(0xff0effddbb9b7fe0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 23 20 (.force 60 41 (.force 51 57 (.force 19 35 (.fork 31 16 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_b0000000040003 : Winning 27 0x2004600018 0xb0000000040003 :=
  nodePacked 54 2 false
    [(0xff0eff9ffb9b5504, .force 6 38 (.force 7 5 (.fork 15 11 48))),
    (0x100400000aae0, .force 23 20 (.force 63 43 (.force 60 41 (.force 57 51 (.force 62 61 (.force 42 2 (.fork 58 10 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_b0000040000003 : Winning 27 0x2004600018 0xb0000040000003 :=
  nodePacked 54 2 false
    [(0xff0eff9fbb9f5504, .force 6 38 (.force 7 5 (.fork 15 11 48))),
    (0x1000000008020, .force 38 6 (.force 60 41 (.force 51 57 (.force 19 35 (.fork 25 12 28))))),
    (0x4000002ac0, .force 48 15 (.force 33 18 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_8000024800040001 : Winning 27 0x2004600018 0x8000024800040001 :=
  nodePacked 44 1 false
    [(0x7fcfed97fb9bff06, .force 7 52 (.fork 5 6 53)),
    (0x60, .force 15 48 (.fork 7 11 52)),
    (0x20000000000080, .force 16 31 (.force 20 23 (.force 24 28 (.force 36 52 (.fork 48 12 15))))),
    (0x10000000000000, .force 15 48 (.force 7 11 (.fork 5 6 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_8000124000040001 : Winning 27 0x2004600018 0x8000124000040001 :=
  nodePacked 35 1 false
    [(0x7feeed97fb9b7766, .force 7 52 (.fork 15 11 48)),
    (0x11000000008880, .force 19 51 (.force 23 20 (.fork 31 16 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_b000000000840040 : Winning 27 0x2004600018 0xb000000000840040 :=
  nodePacked 62 0 false
    [(0xf0fff9ffb1bff07, .force 55 38 (.force 52 7 (.fork 53 5 54))),
    (0xf00040000000a0, .force 2 42 (.force 0 1 (.force 48 15 (.fork 16 31 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600018_d000000000840040 : Winning 27 0x2004600018 0xd000000000840040 :=
  nodePacked 61 0 false
    [(0xf0fff9ffb1bff07, .force 53 5 (.force 52 7 (.fork 55 38 54))),
    (0xf00040000000a0, .force 1 41 (.force 0 2 (.force 48 15 (.fork 16 31 32))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
