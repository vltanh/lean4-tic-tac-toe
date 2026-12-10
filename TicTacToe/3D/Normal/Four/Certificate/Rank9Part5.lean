module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200408c20d_1040012402122 : Winning 24 0x200408c20d 0x1040012402122 :=
  nodePacked 59 4 false
    [(0xf7fefbdfe9b70890, .fork 6 10 12),
    (0x1440, .force 38 50 (.force 51 35 (.fork 39 27 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408c20d_801040012402022 : Winning 24 0x200408c20d 0x801040012402022 :=
  nodePacked 8 4 false
    [(0x1050, .fork 11 7 10),
    (0xf7fefbdfe9b70c80, .fork 12 4 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_200440061b_4024000244064 : Winning 24 0x200440061b 0x4024000244064 :=
  nodePacked 34 7 false
    [(0xfffbed93fb9ba080, .fork 8 11 12),
    (0x1900, .force 42 58 (.force 32 47 (.fork 48 15 16)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_4024800244064,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_4124000244064,
     True.intro⟩

public theorem win_200440061b_40240002440c4 : Winning 24 0x200440061b 0x40240002440c4 :=
  nodePacked 34 5 false
    [(0xfffbed93fb9ba020, .fork 8 11 12),
    (0x1900, .fork 5 13 15)]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_40248002440c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_41240002440c4,
     True.intro⟩

public theorem win_200440061b_4024800204064 : Winning 24 0x200440061b 0x4024800204064 :=
  nodePacked 44 7 false
    [(0xfffbed93fb9ba080, .fork 8 11 12),
    (0x400001900, .force 18 30 (.fork 48 15 33))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001453_100124001200b20,
     True.intro⟩

public theorem win_200440061b_40248002040c4 : Winning 24 0x200440061b 0x40248002040c4 :=
  nodePacked 44 5 false
    [(0x1000400008020, .force 18 30 (.fork 8 11 12)),
    (0xfffaed93fb9b3900, .fork 15 5 48)]
    [18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001453_100124001202b00,
     True.intro⟩

public theorem win_200440061b_4124000204064 : Winning 24 0x200440061b 0x4124000204064 :=
  nodePacked 35 7 false
    [(0xfffbed93fb9ba080, .fork 8 11 12),
    (0x400001900, .force 18 30 (.fork 48 15 33))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260428010d_802040002462022,
     True.intro⟩

public theorem win_200440061b_41240002040c4 : Winning 24 0x200440061b 0x41240002040c4 :=
  nodePacked 35 5 false
    [(0xfffbed93fb9ba020, .fork 8 11 12),
    (0x400001900, .force 18 30 (.fork 15 5 48))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260428010d_802040002432022,
     True.intro⟩

public theorem win_200440061b_14024000244044 : Winning 24 0x200440061b 0x14024000244044 :=
  nodePacked 34 5 false
    [(0xffebed93fb9ba0a0, .fork 8 11 12),
    (0x1900, .fork 5 13 15)]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_14024800244044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_14124000244044,
     True.intro⟩

public theorem win_200440061b_14024800204044 : Winning 24 0x200440061b 0x14024800204044 :=
  nodePacked 44 5 false
    [(0xffebed93fb9ba0a0, .fork 8 11 12),
    (0x400001900, .force 18 30 (.fork 5 13 15))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001453_102124001200b00,
     True.intro⟩

public theorem win_200440061b_14124000204044 : Winning 24 0x200440061b 0x14124000204044 :=
  nodePacked 35 5 false
    [(0xffebed93fb9ba0a0, .fork 8 11 12),
    (0x400001900, .force 18 30 (.fork 48 15 33))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260428010d_802040082422022,
     True.intro⟩

public theorem win_200440061b_80024800204844 : Winning 24 0x200440061b 0x80024800204844 :=
  nodePacked 44 5 false
    [(0xa020, .force 42 58 (.force 32 47 (.force 36 40 (.fork 52 7 20)))),
    (0xff7fed97fb9f1180, .fork 5 13 15)]
    [] (by decide +kernel)
    True.intro

public theorem win_200440061b_8002480020c044 : Winning 24 0x200440061b 0x8002480020c044 :=
  nodePacked 44 5 false
    [(0x5003600242062020, .force 12 8 (.force 42 58 (.force 32 47 (.force 36 40 (.fork 52 7 20))))),
    (0xaf7c8d95b9991980, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440061b_80124000204844 : Winning 24 0x200440061b 0x80124000204844 :=
  nodePacked 35 5 false
    [(0x1000000008020, .force 19 51 (.force 25 28 (.force 42 58 (.fork 8 12 59)))),
    (0xff7eed97fb9f3180, .fork 15 5 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_200440061b_8012400020c044 : Winning 24 0x200440061b 0x8012400020c044 :=
  nodePacked 35 5 false
    [(0xa000012082020, .force 12 8 (.force 18 30 (.force 33 48 (.force 32 34 (.fork 42 47 58))))),
    (0xff75ed97e9971980, .force 13 5 (.force 25 49 (.fork 19 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440061b_84024000244044 : Winning 24 0x200440061b 0x84024000244044 :=
  nodePacked 34 5 false
    [(0xa020, .fork 8 11 12),
    (0xff7bed93fb9b1980, .fork 5 13 15)]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_84024800244044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440061b_84124000244044,
     True.intro⟩

public theorem win_200440061b_84024800204044 : Winning 24 0x200440061b 0x84024800204044 :=
  nodePacked 44 5 false
    [(0x40000a020, .force 18 30 (.fork 8 11 12)),
    (0xff7bed93fb9b1980, .fork 5 13 15)]
    [18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001453_2100124001200b00,
     True.intro⟩

public theorem win_200440061b_84124000204044 : Winning 24 0x200440061b 0x84124000204044 :=
  nodePacked 35 5 false
    [(0x1000400008020, .force 18 30 (.fork 8 11 12)),
    (0xff7aed93fb9b3980, .fork 15 5 48)]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260428010d_802040012422022,
     True.intro⟩

public theorem win_200440160b_2400020e054 : Winning 24 0x200440160b 0x2400020e054 :=
  nodePacked 55 5 false
    [(0x1000240050020, .force 7 52 (.force 23 39 (.force 8 11 (.force 63 43 (.force 42 58 (.fork 59 25 51)))))),
    (0x7b7e69943b9a0900, .force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33)))),
    (0x8400840180000000, .force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))))]
    [7, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000492708008_100800000d8e0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000492708008_104800000d8a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000492708008_120800000d8a0001,
     True.intro⟩

public theorem win_200440160b_2480020e044 : Winning 24 0x200440160b 0x2480020e044 :=
  nodePacked 44 4 false
    [(0xff7fed97fb9f00a0, .fork 8 4 11),
    (0x100, .force 52 7 (.force 60 28 (.force 48 56 (.fork 18 30 33)))),
    (0x80000000000800, .force 4 8 (.force 52 7 (.force 20 36 (.fork 60 28 40))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001459_124000208b82,
     True.intro⟩

public theorem win_200440160b_12400020e044 : Winning 24 0x200440160b 0x12400020e044 :=
  nodePacked 35 4 false
    [(0xff7fed97fb9f00a0, .fork 8 4 11),
    (0x900, .force 51 19 (.force 18 30 (.force 33 48 (.fork 17 34 49)))),
    (0x80000000000000, .force 4 8 (.force 42 58 (.force 32 47 (.force 34 33 (.fork 51 17 19)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440160b_12400020e054,
     True.intro⟩

public theorem win_200440421b_80024800200c44 : Winning 24 0x200440421b 0x80024800200c44 :=
  nodePacked 44 5 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x8000, .force 12 8 (.force 28 60 (.force 25 19 (.fork 13 5 49)))),
    (0x1000240040000, .force 12 8 (.force 28 60 (.force 25 19 (.fork 13 5 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440421b_80024800208444 : Winning 24 0x200440421b 0x80024800208444 :=
  nodePacked 44 5 false
    [(0x1002000002002020, .force 12 8 (.force 52 7 (.force 36 20 (.force 48 24 (.fork 32 16 40))))),
    (0xef7ded97e9970880, .force 12 8 (.force 13 5 (.force 25 49 (.fork 28 19 60)))),
    (0x10081100, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440421b_80124000200c44 : Winning 24 0x200440421b 0x80124000200c44 :=
  nodePacked 35 5 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 13 5 (.force 25 49 (.fork 19 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440421b_80124000208444 : Winning 24 0x200440421b 0x80124000208444 :=
  nodePacked 35 5 false
    [(0xa000012082020, .force 18 30 (.force 48 33 (.force 52 7 (.force 20 36 (.fork 60 40 56))))),
    (0xff75ed97e9971980, .force 13 5 (.force 25 49 (.fork 19 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440421b_100024800202444 : Winning 24 0x200440421b 0x100024800202444 :=
  nodePacked 44 5 false
    [(0xfefeed95bb9b19a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 12 8 (.force 52 7 (.force 20 36 (.fork 60 28 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440421b_100124000202444 : Winning 24 0x200440421b 0x100124000202444 :=
  nodePacked 35 5 false
    [(0xeeeeed97fb9f1120, .force 7 52 (.fork 15 11 48)),
    (0x1011000000008880, .force 19 51 (.force 30 18 (.force 12 8 (.force 46 62 (.force 28 25 (.fork 29 31 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440d301_10400030024d0 : Winning 24 0x200440d301 0x10400030024d0 :=
  nodePacked 5 1 false
    [(0x6b5ed05fb80b080e, .force 21 53 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0x200040040000, .force 38 50 (.force 21 53 (.force 20 23 (.force 60 40 (.force 44 28 (.fork 41 3 35)))))),
    (0x14800b8000900000, .force 30 18 (.force 46 62 (.force 63 29 (.force 31 47 (.fork 21 16 53))))),
    (0x8020000000200000, .force 30 18 (.force 38 50 (.force 60 45 (.force 44 28 (.fork 41 3 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004619042_10200820002b1 : Winning 24 0x2004619042 0x10200820002b1 :=
  nodePacked 57 2 false
    [(0xfdbafd9f799e0d0c, .force 14 13 (.fork 38 50 54)),
    (0x44004000006000, .force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006683001_3024810014010 : Winning 24 0x2006683001 0x3024810014010 :=
  nodePacked 44 1 false
    [(0x59d0e997e8860bce, .force 5 53 (.force 10 15 (.fork 42 58 63))),
    (0x2620000000108420, .force 24 27 (.force 29 17 (.fork 63 42 46))),
    (0x8000040001000000, .force 20 23 (.force 29 17 (.force 30 18 (.force 45 61 (.fork 60 15 40)))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816600089_111124000090802,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816600089_1011124000090802,
     True.intro⟩

public theorem win_2006683001_3124010014010 : Winning 24 0x2006683001 0x3124010014010 :=
  nodePacked 35 1 false
    [(0xfff4ed91c8808fe6, .force 51 3 (.fork 17 29 34)),
    (0x420120008, .force 24 27 (.force 5 53 (.force 10 15 (.fork 42 58 63)))),
    (0x201040000, .force 20 23 (.force 17 29 (.fork 51 3 34)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806683001_b124010014010,
     True.intro⟩

public theorem win_2006683001_7024010014010 : Winning 24 0x2006683001 0x7024010014010 :=
  nodePacked 51 1 false
    [(0xfff0ed93c0948fee, .force 24 27 (.fork 17 29 34)),
    (0x421020000, .force 20 23 (.force 5 53 (.force 10 15 (.fork 42 58 63)))),
    (0x100008000000, .force 35 3 (.fork 17 29 34))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1004003209049_104800b008020220,
     True.intro⟩

public theorem win_2006683001_b024010014010 : Winning 24 0x2006683001 0xb024010014010 :=
  nodePacked 50 1 false
    [(0x7ff0a093c9048fee, .force 20 23 (.force 63 42 (.fork 29 17 46))),
    (0x8000090000920000, .force 24 27 (.force 18 30 (.force 2 34 (.force 1 3 (.fork 5 9 53))))),
    (0x440420000000, .force 5 53 (.force 7 52 (.force 1 9 (.force 3 2 (.fork 15 10 11)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008003209049_1048007008020220,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008003209049_1208007008020220,
     True.intro⟩

public theorem win_2006a00c14_800080080080ab : Winning 24 0x2006a00c14 0x800080080080ab :=
  nodePacked 51 6 false
    [(0xfc77fd5ff15f7040, .force 9 8 (.fork 41 56 57)),
    (0x300020000000300, .force 13 49 (.force 42 58 (.fork 22 20 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008151409_294e80020 : Winning 24 0x2008151409 0x294e80020 :=
  nodePacked 25 1 false
    [(0x6246, .force 4 8 (.force 36 52 (.fork 48 24 32))),
    (0xffffffdd01028990, .force 6 9 (.fork 2 1 14))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a151409_2b4e80020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a151409_2d4e80020,
     True.intro⟩

public theorem win_2008438448_b72000a0 : Winning 24 0x2008438448 0xb72000a0 :=
  nodePacked 30 0 false
    [(0xefffdddf009c7b17, .fork 60 41 45),
    (0x1000220000000000, .force 14 2 (.fork 12 9 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008438448_e72000a0 : Winning 24 0x2008438448 0xe72000a0 :=
  nodePacked 28 0 false
    [(0xffb7ff0f009c7b17, .force 38 54 (.fork 39 36 51)),
    (0x4800d000000000, .force 14 2 (.fork 12 9 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008619204_100000604202b : Winning 24 0x2008619204 0x100000604202b :=
  nodePacked 33 4 false
    [(0x6ffec5dda00a4dd0, .force 20 23 (.force 28 24 (.force 60 44 (.fork 45 30 41)))),
    (0x90003a0051900000, .force 39 51 (.force 38 36 (.force 42 62 (.force 32 47 (.fork 34 35 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008619204_100020600202b : Winning 24 0x2008619204 0x100020600202b :=
  nodePacked 18 4 false
    [(0xeffcfedd71004dd0, .force 23 20 (.fork 19 17 31)),
    (0x1000010080980000, .force 34 50 (.force 42 62 (.force 38 46 (.fork 39 36 51)))),
    (0x2000000000000, .force 17 19 (.force 7 52 (.force 23 20 (.fork 39 51 55))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008659204_100020602202b,
     True.intro⟩

public theorem win_2008659004_100020600202b : Winning 24 0x2008659004 0x100020600202b :=
  nodePacked 9 4 false
    [(0xeffcfedd71004dd0, .force 23 20 (.fork 19 17 31)),
    (0x1000010080980000, .force 34 50 (.force 42 62 (.force 38 46 (.fork 39 36 51)))),
    (0x2000000000000, .force 17 19 (.force 7 52 (.force 23 20 (.fork 39 51 55))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008659204_100020602202b,
     True.intro⟩

public theorem win_2008659004_100020602002b : Winning 24 0x2008659004 0x100020602002b :=
  nodePacked 49 4 false
    [(0x1198019000900090, .force 34 50 (.force 42 62 (.force 47 32 (.force 63 31 (.fork 46 29 38))))),
    (0xee60fe09f1080f40, .force 13 14 (.force 23 20 (.force 7 52 (.fork 39 51 55)))),
    (0x4004400004000, .force 51 39 (.force 42 62 (.force 23 20 (.force 31 19 (.fork 47 32 63)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000224403821_200200227800a,
     True.intro⟩

public theorem win_2008699002_800000702002d : Winning 24 0x2008699002 0x800000702002d :=
  nodePacked 34 4 false
    [(0xfff7ffdb70046fd0, .fork 23 20 31),
    (0x900000, .force 14 13 (.force 41 61 (.force 45 33 (.force 60 30 (.force 44 28 (.force 38 35 (.fork 46 42 47))))))),
    (0x80000000, .force 7 52 (.force 41 61 (.force 33 45 (.force 35 32 (.force 38 44 (.force 55 4 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008699004_800000700202b : Winning 24 0x2008699004 0x800000700202b :=
  nodePacked 9 4 false
    [(0xfff7ffdb70044dd0, .fork 23 20 31),
    (0x400100000, .force 17 18 (.force 42 62 (.force 47 32 (.fork 31 23 63)))),
    (0x80800000, .force 7 52 (.force 18 17 (.force 34 50 (.force 42 62 (.force 38 46 (.force 36 39 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008699204_800000702202b,
     True.intro⟩

public theorem win_2008699004_800000702002b : Winning 24 0x2008699004 0x800000702002b :=
  nodePacked 34 4 false
    [(0xfff5ffd970044dd0, .fork 23 20 31),
    (0x200, .force 13 14 (.fork 23 20 31)),
    (0x80900000, .force 42 62 (.force 38 46 (.force 6 54 (.fork 14 10 13))))]
    [13, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2408699004_800000702202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2408699004_800020702002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2408699004_a00000702002b,
     True.intro⟩

public theorem win_2008c19018_8000d084204080 : Winning 24 0x2008c19018 0x8000d084204080 :=
  nodePacked 50 0 false
    [(0xc0900000103, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 18 17 (.fork 33 45 48)))))),
    (0x4001800000000004, .force 0 8 (.force 60 41 (.force 20 40 (.fork 28 24 44)))),
    (0xbf7a7306731e2e60, .force 0 8 (.force 32 48 (.force 42 47 (.fork 2 1 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a119600_84ec2020 : Winning 24 0x200a119600 0x84ec2020 :=
  nodePacked 30 0 false
    [(0xfff7ff1f310249df, .fork 51 38 39),
    (0x800c000000000, .force 11 8 (.fork 3 6 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a119600_c4e82020 : Winning 24 0x200a119600 0xc4e82020 :=
  nodePacked 18 0 false
    [(0xfff7ff1f010249df, .fork 51 38 39),
    (0x800c020000000, .force 28 24 (.force 11 8 (.fork 3 6 7)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a159600_d4e82020,
     True.intro⟩

public theorem win_200a150409_b4e80020 : Winning 24 0x200a150409 0xb4e80020 :=
  nodePacked 30 1 false
    [(0xfffeffdc0102fbd6, .fork 48 32 33),
    (0x1000300000000, .force 13 49 (.force 60 40 (.force 15 45 (.force 12 14 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a150409_d4e80020 : Winning 24 0x200a150409 0xd4e80020 :=
  nodePacked 29 1 false
    [(0xfffeffdc0102fbd6, .fork 48 32 33),
    (0x1000300000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 8 11 (.force 41 57 (.force 42 59 (.fork 40 43 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a159400_d4e80020 : Winning 24 0x200a159400 0xd4e80020 :=
  nodePacked 29 0 false
    [(0xfffdffdf01020bdf, .fork 13 14 49),
    (0x2000000006000, .fork 51 38 39)]
    [] (by decide +kernel)
    True.intro

public theorem win_200c809409_8010a1000200822 : Winning 24 0x200c809409 0x8010a1000200822 :=
  nodePacked 61 2 false
    [(0xd7fcf0cff05f03d4, .force 13 14 (.fork 25 24 49)),
    (0x2000003006000, .force 9 6 (.force 19 31 (.fork 51 35 39))),
    (0x10000000000, .force 42 58 (.force 25 24 (.fork 13 14 49)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000486608900_8818082008030001,
     True.intro⟩

public theorem win_200c809409_8010e1000200820 : Winning 24 0x200c809409 0x8010e1000200820 :=
  nodePacked 40 1 false
    [(0xd7fcf0cff05f03d4, .force 25 24 (.fork 13 14 49)),
    (0x2002000001006000, .force 1 2 (.force 19 31 (.fork 51 35 39))),
    (0x2000000, .force 8 4 (.force 14 13 (.fork 2 1 6)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2464009409_4001444200204030,
     True.intro⟩

public theorem win_2012b11008_81000a14a0001 : Winning 24 0x2012b11008 0x81000a14a0001 :=
  nodePacked 34 1 false
    [(0x40004000000242, .force 63 43 (.force 53 5 (.force 48 58 (.force 15 26 (.fork 13 14 49))))),
    (0xff95ef9b4c04cd94, .force 5 53 (.force 9 6 (.fork 13 1 49))),
    (0x22000000002020, .force 9 6 (.force 41 57 (.force 33 45 (.force 61 1 (.force 32 35 (.force 43 63 (.fork 42 40 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2012b11008_81004a1480001 : Winning 24 0x2012b11008 0x81004a1480001 :=
  nodePacked 17 1 false
    [(0x2202220200002002, .force 5 53 (.force 6 9 (.force 4 7 (.force 36 52 (.fork 38 39 55))))),
    (0xddb5cd994c04cdb4, .force 49 13 (.force 33 1 (.force 9 6 (.fork 41 45 57)))),
    (0x40004000000240, .force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2013c14001_400418c181000 : Winning 24 0x2013c14001 0x400418c181000 :=
  nodePacked 3 1 false
    [(0x6, .force 7 52 (.force 55 39 (.force 63 43 (.force 42 21 (.fork 59 8 51))))),
    (0x3bbbf39e6006aff0, .force 2 1 (.force 42 62 (.fork 63 21 43))),
    (0xc4400c0000200000, .force 2 1 (.force 7 52 (.force 10 6 (.fork 15 5 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2013c14001_500408c181000 : Winning 24 0x2013c14001 0x500408c181000 :=
  nodePacked 21 1 false
    [(0x3bd07b1f60062992, .force 5 53 (.force 10 15 (.force 2 6 (.fork 42 62 63)))),
    (0x840804000000040c, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x4020808000008260, .force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2013e14001_700408c181000,
     True.intro⟩

public theorem win_2013e10001_100408c185000 : Winning 24 0x2013e10001 0x100408c185000 :=
  nodePacked 50 1 false
    [(0x3ff2bb1140000ff2, .force 17 29 (.force 34 51 (.force 2 18 (.fork 42 62 63)))),
    (0x800044040000800c, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x4008008a20060000, .force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100800020322d_800200b00c442,
     True.intro⟩

public theorem win_2013e10001_500408c181000 : Winning 24 0x2013e10001 0x500408c181000 :=
  nodePacked 14 1 false
    [(0x3bd07b1f60062992, .force 5 53 (.force 10 15 (.force 2 6 (.fork 42 62 63)))),
    (0x840804000000040c, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x4020808000008260, .force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2013e14001_700408c181000,
     True.intro⟩

public theorem win_2016e40040_8c1181208 : Winning 24 0x2016e40040 0x8c1181208 :=
  nodePacked 51 0 false
    [(0xffc6ffc72803ed07, .force 5 53 (.fork 7 4 52)),
    (0x30001000000030, .force 48 15 (.fork 49 13 50)),
    (0x80, .force 49 13 (.fork 48 15 50))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_100080200984b_2001240040042a4,
     True.intro⟩

public theorem win_2016e40040_10000c1181208 : Winning 24 0x2016e40040 0x10000c1181208 :=
  nodePacked 36 0 false
    [(0xffb6ff072803edb7, .fork 38 39 54),
    (0x4000c000000000, .force 7 52 (.fork 5 4 53))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2227680200_1100098061048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2227680200_1001000098061048,
     True.intro⟩

public theorem win_2016e40040_80000c1181208 : Winning 24 0x2016e40040 0x80000c1181208 :=
  nodePacked 35 0 false
    [(0xffc6ffc72803ed07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 17 29 (.force 38 54 (.force 41 44 (.force 1 61 (.fork 33 45 49))))),
    (0x1000000000, .force 48 15 (.force 5 53 (.fork 7 4 52)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816e40040_90000c1181208,
     True.intro⟩

public theorem win_2016e40200_8c1181048 : Winning 24 0x2016e40200 0x8c1181048 :=
  nodePacked 51 0 false
    [(0xffd4ffc72803cd95, .force 5 53 (.fork 13 1 49)),
    (0x20001000000022, .force 48 15 (.fork 49 13 50)),
    (0x2000000002000, .force 7 52 (.force 39 55 (.fork 15 27 48)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_100080040d219_40124004002960,
     True.intro⟩

public theorem win_2016e40200_10000c1181048 : Winning 24 0x2016e40200 0x10000c1181048 :=
  nodePacked 36 0 false
    [(0xff66ff072803ed37, .force 39 38 (.fork 7 52 55)),
    (0x9000c000000080, .force 13 49 (.fork 5 1 53))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2227680040_1100098061208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2227680040_1001000098061208,
     True.intro⟩

public theorem win_2016e40200_80000c1181048 : Winning 24 0x2016e40200 0x80000c1181048 :=
  nodePacked 35 0 false
    [(0xffd4ffc72803cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 7 52 (.force 41 57 (.force 38 44 (.fork 55 4 39)))),
    (0x1000000000, .force 48 15 (.force 13 49 (.fork 5 1 53)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816e40200_90000c1181048,
     True.intro⟩

end TicTacToe.Qubic
