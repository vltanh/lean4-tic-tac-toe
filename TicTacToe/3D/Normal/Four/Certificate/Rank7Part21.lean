module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004260009_20e0200008002 : Winning 26 0x2004260009 0x20e0200008002 :=
  nodePacked 40 2 false
    [(0xfffdf0dd7bd07ff4, .fork 16 19 31),
    (0x80090000, .force 20 60 (.fork 22 23 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004260009_2002070200000002 : Winning 26 0x2004260009 0x2002070200000002 :=
  nodePacked 43 2 false
    [(0xddddf0dd7bd0fff4, .fork 16 19 31),
    (0x200000080090000, .force 53 5 (.force 22 30 (.fork 23 20 63)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2406001221_800444008000d00,
     True.intro⟩

public theorem win_2004260009_20020e0200000002 : Winning 26 0x2004260009 0x20020e0200000002 :=
  nodePacked 40 2 false
    [(0xddddf0dd7bd0fff4, .fork 16 19 31),
    (0x200000080090000, .force 53 5 (.force 22 30 (.fork 20 23 60)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2405301001_b0445000000010,
     True.intro⟩

public theorem win_2004260009_2022060200000002 : Winning 26 0x2004260009 0x2022060200000002 :=
  nodePacked 57 2 false
    [(0xddddf0dd7bd0fff4, .fork 16 19 31),
    (0x80090000, .force 22 30 (.force 7 52 (.fork 15 11 48)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6002108228_100010444000d0,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6002108228_100010044400d0,
     True.intro⟩

public theorem win_2004288208_421000012400400 : Winning 26 0x2004288208 0x421000012400400 :=
  nodePacked 63 0 false
    [(0x7bde7fdf699679f7, .fork 31 16 47),
    (0x800080010000, .force 43 23 (.force 51 35 (.force 27 39 (.fork 59 11 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004288208_8021000012400400 : Winning 26 0x2004288208 0x8021000012400400 :=
  nodePacked 58 0 false
    [(0x7bd67757611679f7, .force 51 35 (.force 27 39 (.fork 31 16 23))),
    (0x8888888810000, .force 11 7 (.force 41 56 (.force 1 61 (.force 13 5 (.fork 12 6 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004289040_421000012400400 : Winning 26 0x2004289040 0x421000012400400 :=
  nodePacked 63 0 false
    [(0x7bde7fdf69966bbf, .fork 31 16 47),
    (0x800080010000, .force 14 13 (.force 38 50 (.force 4 55 (.fork 0 8 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004289040_8021000012400400 : Winning 26 0x2004289040 0x8021000012400400 :=
  nodePacked 58 0 false
    [(0x79d67557611660b7, .force 3 9 (.force 51 35 (.force 27 39 (.fork 31 16 23)))),
    (0x2008a0800000b08, .force 31 16 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 27 23 51))))),
    (0x8008088810000, .force 13 14 (.force 3 9 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 45 29 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440020b_24000200854 : Winning 26 0x200440020b 0x24000200854 :=
  nodePacked 55 5 false
    [(0x2020, .force 7 52 (.force 18 30 (.fork 48 15 33))),
    (0xff7eed97fb9f1180, .force 5 13 (.fork 15 10 48)),
    (0x1000000008000, .force 7 52 (.force 23 39 (.force 13 5 (.force 25 49 (.force 19 28 (.fork 27 24 31))))))]
    [10, 14, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_403024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_20401024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_401024a0102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_8000401024a0002,
     True.intro⟩

public theorem win_200440020b_24000200c44 : Winning 26 0x200440020b 0x24000200c44 :=
  nodePacked 14 4 false
    [(0x3020, .force 18 30 (.fork 48 15 33)),
    (0xff7eed97fb9f0180, .force 15 48 (.fork 13 5 12)),
    (0x1000000008000, .force 7 52 (.force 13 5 (.force 18 30 (.force 25 49 (.force 19 28 (.force 17 16 (.fork 51 34 35)))))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_24000200c54,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_24800200c44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_124000200c44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_80024000200c44,
     True.intro⟩

public theorem win_200440020b_24000204844 : Winning 26 0x200440020b 0x24000204844 :=
  nodePacked 10 4 false
    [(0x2020, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16)))),
    (0xff7fed97fb9f1180, .fork 5 13 15),
    (0x8000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_24000204854,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_24800204844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_124000204844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_80024000204844,
     True.intro⟩

public theorem win_200440020b_24000208054 : Winning 26 0x200440020b 0x24000208054 :=
  nodePacked 55 5 false
    [(0x2000000002020, .force 7 52 (.force 23 39 (.force 63 43 (.force 51 59 (.force 18 30 (.force 17 34 (.fork 19 16 35))))))),
    (0x2000080, .force 5 13 (.force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))))),
    (0xef7ccd9599991900, .force 18 30 (.force 33 48 (.force 49 17 (.fork 13 5 25)))),
    (0x1001200260060000, .force 13 5 (.force 7 52 (.force 25 49 (.force 19 28 (.force 23 39 (.fork 27 24 31))))))]
    [10, 14, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_10402024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_30400024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_10400024a0102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_241420000d_8010400024a0002,
     True.intro⟩

public theorem win_200440020b_24000208444 : Winning 26 0x200440020b 0x24000208444 :=
  nodePacked 14 4 false
    [(0x20020a0, .force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0xef7ccd95b9991900, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25)))),
    (0x1001200200060000, .force 7 52 (.force 13 5 (.force 25 49 (.force 19 28 (.force 27 24 (.force 23 31 (.force 55 39 (.force 63 43 (.fork 51 35 59))))))))),
    (0x40000000, .force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 20 16 (.force 52 7 (.force 4 36 (.force 8 12 (.fork 40 56 60))))))))),
    (0x2000000000000, .force 5 13 (.force 18 30 (.force 48 33 (.force 16 32 (.force 19 17 (.force 52 7 (.force 60 56 (.force 20 40 (.fork 28 24 25)))))))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_24000208454,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_24800208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_124000208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440420b_80024000208444,
     True.intro⟩

public theorem win_200440020b_2400020c044 : Winning 26 0x200440020b 0x2400020c044 :=
  nodePacked 10 4 false
    [(0x8020000020009a0, .force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33)))),
    (0xf37de997f99f1000, .force 13 5 (.force 8 11 (.force 25 49 (.fork 42 58 59)))),
    (0x400040000000000, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25))))]
    [4, 13, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_2400020c054,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_2400020e044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_2480020c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_12400020c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440060b_8002400020c044,
     True.intro⟩

public theorem win_200440020b_24800200844 : Winning 26 0x200440020b 0x24800200844 :=
  nodePacked 44 4 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 13 5 (.force 7 52 (.force 25 49 (.force 24 27 (.force 28 19 (.force 60 12 (.fork 20 16 40)))))))]
    [4, 10, 14, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_124000204302,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_124000204700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_124000204b00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_2000124000204300,
     True.intro⟩

public theorem win_200440020b_24800208044 : Winning 26 0x200440020b 0x24800208044 :=
  nodePacked 44 4 false
    [(0x2000002002020, .force 18 30 (.force 48 33 (.force 32 16 (.force 40 36 (.force 60 20 (.fork 52 7 56)))))),
    (0xef7ccd9599991980, .force 18 30 (.force 33 48 (.force 49 17 (.fork 13 5 25)))),
    (0x1200260060000, .force 13 5 (.force 25 49 (.force 28 19 (.force 60 12 (.force 20 40 (.fork 24 16 27)))))),
    (0x1000000000000000, .force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 16 20 (.force 48 32 (.fork 18 30 33)))))))]
    [4, 10, 14, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_124000208302,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_124000208700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_124000208b00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001051_2000124000208300,
     True.intro⟩

public theorem win_200440020b_124000200844 : Winning 26 0x200440020b 0x124000200844 :=
  nodePacked 35 4 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 13 5 (.force 19 51 (.fork 25 28 49)))]
    [4, 10, 14, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_8000401024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_800040302420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_802040102420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_800040112420002,
     True.intro⟩

public theorem win_200440020b_124000208044 : Winning 26 0x200440020b 0x124000208044 :=
  nodePacked 35 4 false
    [(0x20000120020a0, .force 51 19 (.force 18 30 (.force 33 48 (.fork 34 17 32)))),
    (0xff75ed97e9971900, .force 13 5 (.force 25 49 (.fork 19 28 51))),
    (0x8000000080000, .force 18 30 (.force 33 48 (.force 13 5 (.fork 49 17 25))))]
    [4, 10, 14, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_8010400024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_801040202420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_803040002420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240420010d_801040012420002,
     True.intro⟩

public theorem win_200440020b_80024000200844 : Winning 26 0x200440020b 0x80024000200844 :=
  nodePacked 4 5 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 8 12 (.force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 40 56 (.fork 20 16 60)))))))]
    [10, 14, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80024000200c44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80024000204844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80024800200844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80124000200844,
     True.intro⟩

public theorem win_200440020b_80024000208044 : Winning 26 0x200440020b 0x80024000208044 :=
  nodePacked 4 5 false
    [(0xc0a040002003920, .force 18 30 (.force 48 33 (.force 52 7 (.force 20 36 (.fork 60 40 56))))),
    (0xf375e997f99f0080, .force 8 12 (.force 10 11 (.force 13 5 (.force 25 49 (.fork 42 58 59)))))]
    [10, 14, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80024000208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_8002400020c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80024800208044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440021b_80124000208044,
     True.intro⟩

public theorem win_2004401025_1044000040448 : Winning 26 0x2004401025 0x1044000040448 :=
  nodePacked 33 1 false
    [(0xf7cebb89f90b6002, .force 4 8 (.force 52 7 (.force 20 36 (.fork 21 23 53)))),
    (0x810001002008b90, .force 21 53 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 60 40 44))))),
    (0x20000000900000, .force 8 4 (.force 41 45 (.force 56 11 (.force 24 40 (.force 25 27 (.force 9 57 (.fork 13 1 49)))))))]
    [21, 34, 46] (by decide +kernel)
    ⟨moveForcesPacked 41 45 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_600700041d_1041008601062)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204401025_1044400040448,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204401025_1444000040448,
     True.intro⟩

public theorem win_2004401025_1044400000448 : Winning 26 0x2004401025 0x1044400000448 :=
  nodePacked 46 1 false
    [(0x7b4eb309fb0b6202, .force 52 7 (.force 21 53 (.force 20 23 (.fork 4 8 36)))),
    (0x90089200108990, .force 18 30 (.force 21 53 (.force 16 31 (.force 17 19 (.fork 29 25 63))))),
    (0x8420000000a00000, .force 4 8 (.force 52 7 (.force 20 36 (.force 60 40 (.force 44 28 (.force 45 47 (.fork 30 15 18)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_2206180009_8000008e68000,
     True.intro⟩

public theorem win_2004401025_1444000000448 : Winning 26 0x2004401025 0x1444000000448 :=
  nodePacked 34 1 false
    [(0xfffabb9bbbbbeb92, .fork 18 30 50),
    (0x4000040000000, .force 4 8 (.force 52 7 (.force 20 36 (.fork 21 23 53))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_2206880009_8000008768000,
     True.intro⟩

public theorem win_2004401025_40044400000448 : Winning 26 0x2004401025 0x40044400000448 :=
  nodePacked 46 1 false
    [(0xbfbebb99bbbb0b92, .force 15 48 (.force 14 13 (.fork 30 18 62))),
    (0x400100024004e000, .force 4 8 (.force 21 53 (.force 20 23 (.fork 52 7 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004401025_40444000000448 : Winning 26 0x2004401025 0x40444000000448 :=
  nodePacked 34 1 false
    [(0xffbbbb9bbbbbeb92, .fork 18 30 50),
    (0x4000040040000, .force 48 15 (.force 16 32 (.fork 21 31 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20044010a1_1110020000008808 : Winning 26 0x20044010a1 0x1110020000008808 :=
  nodePacked 48 1 false
    [(0xeeeedddfbbbf6606, .fork 4 6 8),
    (0x200000000150, .force 30 18 (.force 16 32 (.fork 21 31 53)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002001619000_800d00e004000,
     True.intro⟩

public theorem win_200440240a_2000220022200040 : Winning 26 0x200440240a 0x2000220022200040 :=
  nodePacked 17 0 false
    [(0x4600040000000005, .force 9 5 (.force 7 52 (.fork 15 11 48))),
    (0x99ffd9dfd99dd9b0, .force 2 0 (.fork 42 58 62))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200442240a_2000220022200240,
     True.intro⟩

public theorem win_2004404029_1070000000444 : Winning 26 0x2004404029 0x1070000000444 :=
  nodePacked 43 1 false
    [(0x7bdef0dffb0fbb92, .force 21 53 (.fork 23 20 63)),
    (0x8420000000b00000, .force 38 50 (.force 39 36 (.force 35 47 (.force 51 19 (.force 12 25 (.fork 15 13 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004404029_10e0000000444 : Winning 26 0x2004404029 0x10e0000000444 :=
  nodePacked 40 1 false
    [(0x6bdef0dffb0fbb92, .force 21 53 (.fork 20 23 60)),
    (0x1000000000100000, .force 21 53 (.force 16 31 (.force 18 30 (.force 17 19 (.force 38 50 (.force 51 34 (.fork 25 12 29))))))),
    (0x8420000000a00000, .force 20 60 (.force 52 7 (.force 36 4 (.fork 38 39 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004404029_4000070000000444 : Winning 26 0x2004404029 0x4000070000000444 :=
  nodePacked 43 1 false
    [(0xbfeef0dffbbf3312, .force 7 52 (.fork 15 11 48)),
    (0x11000000008880, .force 21 53 (.fork 23 20 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004404029_40000e0000000444 : Winning 26 0x2004404029 0x40000e0000000444 :=
  nodePacked 40 1 false
    [(0xafdff0dffb0fbb92, .force 21 53 (.fork 20 23 60)),
    (0x1020000000b00000, .force 7 52 (.fork 15 11 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004405201_400044400000460 : Winning 26 0x2004405201 0x400044400000460 :=
  nodePacked 46 1 false
    [(0xbbefbb9bbbbba91e, .force 7 52 (.fork 30 18 62)),
    (0x4010000040040080, .force 4 8 (.fork 15 13 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004405201_400444000000460 : Winning 26 0x2004405201 0x400444000000460 :=
  nodePacked 34 1 false
    [(0xfbfebb9bfbbf090e, .fork 15 13 48),
    (0x1000000000010, .force 7 52 (.force 18 30 (.force 2 50 (.force 3 1 (.fork 15 11 13))))),
    (0x8080, .force 4 8 (.force 18 30 (.force 2 50 (.force 3 1 (.force 33 48 (.fork 41 45 60)))))),
    (0x2000, .force 7 52 (.force 18 30 (.force 2 50 (.force 3 1 (.fork 15 11 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408031_100c000204440 : Winning 26 0x2004408031 0x100c000204440 :=
  nodePacked 2 1 false
    [(0x200002000000000a, .force 52 7 (.force 20 36 (.force 60 40 (.fork 30 18 45)))),
    (0x10000000000880, .force 3 1 (.force 30 18 (.fork 60 41 45))),
    (0xdfeefd1ffb9f3300, .force 3 1 (.fork 7 11 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004448041_1024040000488 : Winning 26 0x2004448041 0x1024040000488 :=
  nodePacked 51 1 false
    [(0xff76ed0300206b36, .force 27 39 (.force 25 24 (.force 19 28 (.fork 17 16 34)))),
    (0x8000903b991000, .force 34 17 (.force 2 50 (.force 42 62 (.force 47 32 (.fork 63 21 31))))),
    (0x480020000, .force 27 39 (.force 25 24 (.force 13 49 (.force 12 14 (.force 8 4 (.force 42 59 (.force 47 32 (.force 28 19 (.force 44 60 (.force 46 45 (.fork 63 21 29)))))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_1002002418003_8002000104a00028,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_1002002418003_8002080104200028,
     True.intro⟩

public theorem win_200460002c_2004000000d440 : Winning 26 0x200460002c 0x2004000000d440 :=
  nodePacked 13 0 false
    [(0x203, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0xffdffbdffb9f0990, .fork 1 0 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200460002c_2004000000e440 : Winning 26 0x200460002c 0x2004000000e440 :=
  nodePacked 12 0 false
    [(0x3000020000000003, .force 16 31 (.force 20 23 (.force 52 7 (.force 36 4 (.fork 24 28 48))))),
    (0xcfdff9dffb9f0b90, .force 1 0 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600222_2002000200a081 : Winning 26 0x2004600222 0x2002000200a081 :=
  nodePacked 38 2 false
    [(0x48044d0400040504, .force 16 31 (.force 6 54 (.force 20 23 (.force 24 28 (.force 36 39 (.force 55 4 (.fork 12 3 48))))))),
    (0xb79bb09bb99b1010, .force 14 50 (.force 30 18 (.force 62 46 (.force 2 42 (.fork 6 10 54))))),
    (0x40000000, .force 20 23 (.force 36 39 (.force 55 4 (.force 16 31 (.force 6 54 (.force 14 50 (.force 10 2 (.force 11 8 (.force 12 3 (.fork 24 28 48)))))))))),
    (0x40000000000000, .force 16 31 (.force 20 23 (.force 36 39 (.force 55 4 (.force 24 28 (.force 14 50 (.force 12 48 (.force 30 18 (.force 62 46 (.force 2 42 (.fork 6 3 10)))))))))))]
    [3, 6, 11, 14] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406640004_5044040010009,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406640004_5044040030008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406640004_5044140010008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406640004_7044040010008,
     True.intro⟩

public theorem win_2004601202_210024802000001 : Winning 26 0x2004601202 0x210024802000001 :=
  nodePacked 44 2 false
    [(0xfdcfed97f99fcddc, .fork 5 13 53),
    (0x20000000002020, .force 30 18 (.force 60 28 (.fork 15 45 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601202_210124002000001 : Winning 26 0x2004601202 0x210124002000001 :=
  nodePacked 35 2 false
    [(0xfdcfed97f99fcddc, .fork 5 13 53),
    (0x20000000002020, .force 3 6 (.force 18 30 (.fork 48 15 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200460200c_2002220220000002 : Winning 26 0x200460200c 0x2002220220000002 :=
  nodePacked 17 0 false
    [(0xddccdddddb9d5771, .force 7 52 (.fork 15 11 48)),
    (0x211000000008880, .force 53 5 (.force 16 31 (.fork 18 19 30)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200462200c_2022220220000002,
     True.intro⟩

public theorem win_2004604102_2000000b031 : Winning 26 0x2004604102 0x2000000b031 :=
  nodePacked 10 2 false
    [(0x44004000000044, .force 7 52 (.force 9 11 (.force 16 31 (.force 18 30 (.force 17 19 (.force 42 58 (.fork 25 29 59))))))),
    (0xffbbfd9ffb9f0a88, .force 6 2 (.fork 38 50 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604102_200000000000b031 : Winning 26 0x2004604102 0x200000000000b031 :=
  nodePacked 10 2 false
    [(0x44004000000044, .force 7 52 (.force 9 11 (.force 16 31 (.force 18 30 (.force 17 19 (.force 42 58 (.fork 25 29 59))))))),
    (0xdfbbdf9fdb9f0a88, .force 6 2 (.fork 38 50 54))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604502_200000002000b031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004604502_200020000000b031,
     True.intro⟩

public theorem win_2004604102_200000002000b011 : Winning 26 0x2004604102 0x200000002000b011 :=
  nodePacked 45 2 false
    [(0x5eff9cdd4a0e0244, .force 20 23 (.force 41 33 (.force 56 11 (.force 24 40 (.fork 16 28 31))))),
    (0x100030281910888, .force 30 18 (.force 46 62 (.force 38 50 (.force 47 44 (.fork 42 32 34))))),
    (0x10000400, .force 5 53 (.force 30 18 (.force 46 62 (.force 38 50 (.force 44 47 (.fork 41 33 35))))))]
    [5, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400182_1000000010105d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400182_1001000010101d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400182_101000000010101d,
     True.intro⟩

public theorem win_2004604102_200020000000b011 : Winning 26 0x2004604102 0x200020000000b011 :=
  nodePacked 29 2 false
    [(0xdfffdfdf0b9a0acc, .force 30 18 (.fork 31 16 28)),
    (0x400, .force 5 53 (.force 30 18 (.fork 31 16 28))),
    (0x90050000, .force 25 17 (.force 42 59 (.force 2 62 (.fork 10 6 58))))]
    [5, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00814_800080000080ab,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00814_8000800800808b,
     True.intro⟩

public theorem win_2004620102_2008000402001011 : Winning 26 0x2004620102 0x2008000402001011 :=
  nodePacked 38 2 false
    [(0xdff7ff9b3990eeec, .force 18 30 (.fork 16 19 31)),
    (0xc0090000, .force 33 49 (.force 48 15 (.force 3 18 (.fork 41 45 60)))),
    (0x40000, .force 33 49 (.force 48 15 (.force 52 7 (.force 41 45 (.fork 56 11 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620402_8020408008021 : Winning 26 0x2004620402 0x8020408008021 :=
  nodePacked 39 2 false
    [(0xff67fd5bf30d7b5c, .force 7 52 (.fork 23 20 55)),
    (0x90000000900080, .force 25 29 (.fork 49 13 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620402_8028400008021 : Winning 26 0x2004620402 0x8028400008021 :=
  nodePacked 27 2 false
    [(0xfff7fd5bd09d7bdc, .fork 25 24 29),
    (0x23000000, .force 31 16 (.fork 23 19 20))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004628002_9020000810021 : Winning 26 0x2004628002 0x9020000810021 :=
  nodePacked 32 2 false
    [(0xfff0fddcd91c5fdc, .force 25 29 (.fork 49 13 33)),
    (0x222002000, .force 7 52 (.force 18 30 (.force 42 47 (.force 2 62 (.force 10 58 (.force 14 6 (.fork 50 34 38))))))),
    (0x4000000000000, .force 49 33 (.fork 25 13 29))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104628002_b020000810021,
     True.intro⟩

public theorem win_2004628002_9020400010021 : Winning 26 0x2004628002 0x9020400010021 :=
  nodePacked 32 2 false
    [(0xfff4fdd899985fdc, .force 49 33 (.force 18 30 (.fork 25 13 29))),
    (0x262042000, .force 7 52 (.force 3 11 (.force 23 20 (.force 47 42 (.fork 63 31 43)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104628002_b020400010021,
     True.intro⟩

public theorem win_2004628002_b020000800021 : Winning 26 0x2004628002 0xb020000800021 :=
  nodePacked 50 2 false
    [(0xfff0fddf33107fdc, .force 16 31 (.fork 18 19 30)),
    (0x480c0000, .force 29 25 (.force 14 38 (.force 12 13 (.force 63 46 (.fork 31 16 47))))),
    (0x80000000, .force 29 25 (.force 14 38 (.force 12 13 (.force 46 63 (.fork 30 18 62)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6114508000_1011000042010041,
     True.intro⟩

public theorem win_2004628002_b020400000021 : Winning 26 0x2004628002 0xb020400000021 :=
  nodePacked 50 2 false
    [(0xfff0fddb3b907fdc, .force 16 31 (.fork 18 19 30)),
    (0xc00c0000, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 14))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6114508000_1011010042010001,
     True.intro⟩

public theorem win_2004648002_1020042000089 : Winning 26 0x2004648002 0x1020042000089 :=
  nodePacked 38 2 false
    [(0x79d0fd9f099a0d54, .force 16 31 (.force 5 53 (.force 14 50 (.fork 13 9 12)))),
    (0x80220000b0003020, .force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58)))),
    (0x404000000004000, .force 39 36 (.force 51 27 (.force 55 4 (.force 63 59 (.fork 31 16 47))))),
    (0x8000000000000, .force 54 6 (.force 50 14 (.force 62 58 (.fork 2 34 42))))]
    [9, 16, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6002621004_8040024000419,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6002621004_8040024080019,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6002621004_408040024000019,
     True.intro⟩

public theorem win_2004680900_8000e000a020000 : Winning 26 0x2004680900 0x8000e000a020000 :=
  nodePacked 40 0 false
    [(0xf7eef0dff1957077, .force 9 10 (.force 7 52 (.fork 15 3 48))),
    (0x11000000008488, .force 16 31 (.force 24 56 (.fork 20 23 28)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2416204004_4000444040500040,
     True.intro⟩

public theorem win_2004681008_d004002804000 : Winning 26 0x2004681008 0xd004002804000 :=
  nodePacked 49 0 false
    [(0xfff0ff9f3910aff7, .force 16 31 (.fork 18 17 30)),
    (0xc0070000, .force 53 5 (.force 61 57 (.fork 41 1 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700410_1010000040808021 : Winning 26 0x2004700410 0x1010000040808021 :=
  nodePacked 45 1 false
    [(0xaa2adb1fbb0f3b0e, .force 58 42 (.force 38 55 (.force 54 6 (.fork 50 14 62)))),
    (0x44c404c0000040c0, .force 16 31 (.force 28 24 (.force 41 33 (.force 61 1 (.force 13 29 (.fork 25 19 49))))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006440204_d000041001048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006440204_7000041001048,
     True.intro⟩

public theorem win_2004700410_1011000000808021 : Winning 26 0x2004700410 0x1011000000808021 :=
  nodePacked 56 1 false
    [(0x6eee4cdf020660ce, .force 16 31 (.force 24 28 (.force 8 40 (.fork 11 9 41)))),
    (0x8000b300b9081b00, .force 30 18 (.force 38 55 (.force 14 50 (.fork 6 2 54))))]
    [16, 30] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5806450000_d000041081008,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_5806450000_9000041081048,
     True.intro⟩

public theorem win_2004700410_1110000000808021 : Winning 26 0x2004700410 0x1110000000808021 :=
  nodePacked 48 1 false
    [(0xee0adf1fbb0f3b0a, .force 38 55 (.force 14 50 (.fork 6 2 54))),
    (0xe400c0000040c4, .force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30)))),
    (0x200000000000, .force 30 18 (.force 38 55 (.force 14 50 (.fork 6 2 54))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2204e88000_8021800080140008,
     True.intro⟩

public theorem win_2004708010_1011000000800421 : Winning 26 0x2004708010 0x1011000000800421 :=
  nodePacked 56 1 false
    [(0xeeeeffcf20006bce, .force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))),
    (0x1008001000, .force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))),
    (0xd30e0000, .force 38 55 (.force 14 50 (.force 12 13 (.force 39 36 (.force 11 41 (.force 3 7 (.fork 6 9 54)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_21062a8000_b008028010001,
     True.intro⟩

public theorem win_2004740001_870040820000 : Winning 26 0x2004740001 0x870040820000 :=
  nodePacked 43 1 false
    [(0x6ffe50de3b087ffe, .force 48 15 (.fork 16 31 32)),
    (0x9001200180018000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004800419_4000701060 : Winning 26 0x2004800419 0x4000701060 :=
  nodePacked 54 1 false
    [(0x7bb6739e790f6b86, .force 42 58 (.force 47 32 (.force 63 43 (.fork 15 31 48)))),
    (0x1000100008000, .force 2 1 (.force 63 43 (.force 58 42 (.force 50 62 (.force 34 18 (.force 51 17 (.force 59 55 (.fork 57 56 60)))))))),
    (0x84008c0080000000, .force 2 1 (.force 48 15 (.force 18 33 (.force 16 32 (.force 34 50 (.fork 17 19 51))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2224180009_8004002e60000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2224180009_8000002e61000,
     True.intro⟩

public theorem win_2004800419_40000000701060 : Winning 26 0x2004800419 0x40000000701060 :=
  nodePacked 38 1 false
    [(0xff3eff0ffa0f6306, .force 15 48 (.force 7 11 (.fork 39 36 55))),
    (0x81009001008880, .force 2 1 (.force 42 58 (.force 34 46 (.fork 50 14 18))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004800609_20000702022 : Winning 26 0x2004800609 0x20000702022 :=
  nodePacked 61 2 false
    [(0xdffffddffb0fc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 58 (.force 32 47 (.fork 48 15 16)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004800609_1020000700022 : Winning 26 0x2004800609 0x1020000700022 :=
  nodePacked 61 2 false
    [(0xdffefddffb0fe084, .force 8 11 (.fork 12 4 6)),
    (0x1050, .force 11 8 (.force 63 43 (.force 42 58 (.force 47 32 (.fork 15 7 31))))),
    (0x900, .force 6 12 (.force 14 2 (.force 50 38 (.force 58 42 (.force 62 54 (.fork 63 43 60))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
