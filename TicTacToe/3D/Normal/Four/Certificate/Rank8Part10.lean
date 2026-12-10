module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004009291_1024000200d02 : Winning 25 0x2004009291 0x1024000200d02 :=
  nodePacked 61 2 false
    [(0xdffeed97fbdf6004, .fork 6 3 5),
    (0x28, .force 22 52 (.force 13 14 (.force 45 29 (.fork 30 18 60)))),
    (0x40, .force 22 52 (.force 30 18 (.force 14 13 (.force 60 45 (.fork 62 46 63)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000405788000_1208002088820001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000405788000_1048002088820001,
     True.intro⟩

public theorem win_2004009291_1024800200d00 : Winning 25 0x2004009291 0x1024800200d00 :=
  nodePacked 44 1 false
    [(0xdffeed97fbdf6004, .fork 6 3 5),
    (0x68, .force 22 52 (.force 60 28 (.fork 30 18 45)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200408c20d_1040012402122,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200408c20d_801040012402022,
     True.intro⟩

public theorem win_2004009291_1124000200d00 : Winning 25 0x2004009291 0x1124000200d00 :=
  nodePacked 35 1 false
    [(0xdffeed97fbdf6004, .fork 6 3 5),
    (0x8, .force 13 14 (.fork 5 1 6)),
    (0x60, .force 14 13 (.force 22 52 (.force 30 18 (.force 62 46 (.force 42 2 (.force 47 32 (.force 63 31 (.fork 60 45 61))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004089941_10400124000b4,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004089941_40010400124000b0,
     True.intro⟩

public theorem win_2004009291_2001024000200d00 : Winning 25 0x2004009291 0x2001024000200d00 :=
  nodePacked 1 2 false
    [(0x4c, .fork 13 5 14),
    (0xdffeed97fbdf6020, .fork 3 2 6)]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009293_2001024800200d00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009293_2001124000200d00,
     True.intro⟩

public theorem win_2004089901_1040012400034 : Winning 25 0x2004089901 0x1040012400034 :=
  nodePacked 62 1 false
    [(0xbffefbdfe9b72002, .force 9 10 (.fork 3 6 7)),
    (0x408, .force 14 13 (.force 30 46 (.force 45 60 (.fork 41 33 56)))),
    (0x40, .force 7 3 (.force 14 13 (.force 30 46 (.force 45 60 (.fork 41 33 56))))),
    (0x4200, .force 41 56 (.force 45 33 (.force 60 30 (.force 63 61 (.force 31 47 (.force 23 27 (.fork 3 7 43)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1080066208040_8000002000871208,
     True.intro⟩

public theorem win_2004089901_10400124000b0 : Winning 25 0x2004089901 0x10400124000b0 :=
  nodePacked 6 1 false
    [(0xbffefbdfe9b76002, .fork 9 3 10),
    (0x8, .force 14 13 (.fork 10 2 9)),
    (0x600, .force 13 14 (.force 41 56 (.force 45 33 (.force 61 29 (.force 21 1 (.force 31 16 (.force 63 47 (.fork 60 30 62))))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004089941_10400124000b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004089941_40010400124000b0,
     True.intro⟩

public theorem win_2004089901_4001040012400030 : Winning 25 0x2004089901 0x4001040012400030 :=
  nodePacked 2 1 false
    [(0x42, .force 7 3 (.force 9 10 (.force 14 13 (.force 38 50 (.force 39 36 (.force 23 55 (.fork 27 31 51))))))),
    (0x8, .force 14 13 (.fork 10 6 9)),
    (0xbffefbdfe9b76600, .fork 3 1 7)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004089905_40010400124000b0,
     True.intro⟩

public theorem win_200408c00d_1040012400122 : Winning 25 0x200408c00d 0x1040012400122 :=
  nodePacked 59 4 false
    [(0xf7fefbdfe9b70090, .force 6 10 (.fork 12 9 13)),
    (0x1c40, .force 51 35 (.force 39 27 (.fork 38 36 50))),
    (0x200, .force 13 12 (.force 51 35 (.force 39 27 (.fork 38 36 50))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_1004012011803_2108121104200000,
     True.intro⟩

public theorem win_200408c00d_1040012402022 : Winning 25 0x200408c00d 0x1040012402022 :=
  nodePacked 9 4 false
    [(0xf7fefbdfe9b70890, .fork 6 10 12),
    (0x1440, .force 38 50 (.force 51 35 (.fork 39 27 36)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200408c20d_1040012402122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200408c20d_801040012402022,
     True.intro⟩

public theorem win_200408c00d_801040012400022 : Winning 25 0x200408c00d 0x801040012400022 :=
  nodePacked 8 4 false
    [(0xed0, .force 13 12 (.force 38 50 (.force 51 35 (.fork 39 27 36)))),
    (0xf7fefbdfe9b71000, .force 11 7 (.fork 10 6 9))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200408c10d_801040012402022,
     True.intro⟩

public theorem win_200440021b_80024000200c44 : Winning 25 0x200440021b 0x80024000200c44 :=
  nodePacked 14 5 false
    [(0xb120, .force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0xff7fed97fb9f0080, .force 12 8 (.fork 13 5 15))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80024800200c44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80124000200c44,
     True.intro⟩

public theorem win_200440021b_80024000204844 : Winning 25 0x200440021b 0x80024000204844 :=
  nodePacked 10 5 false
    [(0x2020, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16)))),
    (0xff7fed97fb9f1180, .fork 5 13 15),
    (0x8000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_80024800204844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_80124000204844,
     True.intro⟩

public theorem win_200440021b_80024000208444 : Winning 25 0x200440021b 0x80024000208444 :=
  nodePacked 14 5 false
    [(0x1002200002022020, .force 12 8 (.force 52 7 (.force 36 20 (.force 48 24 (.fork 18 30 33))))),
    (0xef7ccd95b9991980, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25)))),
    (0x1000240040000, .force 8 12 (.force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 40 56 (.fork 20 16 60)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80024800208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80124000208444,
     True.intro⟩

public theorem win_200440021b_8002400020c044 : Winning 25 0x200440021b 0x8002400020c044 :=
  nodePacked 10 5 false
    [(0xff7fed97fb9f00a0, .fork 8 11 12),
    (0x1900, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25)))),
    (0x2000, .force 12 8 (.force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_8002480020c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_8012400020c044,
     True.intro⟩

public theorem win_200440021b_80024800200844 : Winning 25 0x200440021b 0x80024800200844 :=
  nodePacked 44 5 false
    [(0x100000000a020, .force 12 8 (.force 52 7 (.force 20 36 (.fork 60 28 40)))),
    (0xff7eed97fb9f1180, .force 5 13 (.fork 15 10 48))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001053_2000124000204700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001053_2000124000204b00,
     True.intro⟩

public theorem win_200440021b_80024800208044 : Winning 25 0x200440021b 0x80024800208044 :=
  nodePacked 44 5 false
    [(0x1003200242062020, .force 52 7 (.force 36 20 (.force 32 40 (.force 42 47 (.force 10 58 (.fork 8 11 12)))))),
    (0xef7ccd95b9991980, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001053_2000124000208700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001053_2000124000208b00,
     True.intro⟩

public theorem win_200440021b_80124000200844 : Winning 25 0x200440021b 0x80124000200844 :=
  nodePacked 35 5 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 13 5 (.force 25 49 (.fork 19 28 51)))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240428010d_800040312420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240428010d_802040112420002,
     True.intro⟩

public theorem win_200440021b_80124000208044 : Winning 25 0x200440021b 0x80124000208044 :=
  nodePacked 35 5 false
    [(0xa000012082020, .force 18 30 (.force 48 33 (.force 52 7 (.force 20 36 (.fork 60 40 56))))),
    (0xff75ed97e9971980, .force 13 5 (.force 25 49 (.fork 19 28 51)))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240428010d_801040212420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_240428010d_803040012420002,
     True.intro⟩

public theorem win_200440060b_24000204854 : Winning 25 0x200440060b 0x24000204854 :=
  nodePacked 55 5 false
    [(0x2020, .force 7 52 (.force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16))))),
    (0xff7fed97fb9f1180, .fork 5 13 15),
    (0x8000, .force 7 52 (.force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_20401024a0102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_8020401024a0002,
     True.intro⟩

public theorem win_200440060b_2400020c054 : Winning 25 0x200440060b 0x2400020c054 :=
  nodePacked 55 5 false
    [(0xb0208000a000920, .force 7 52 (.force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33))))),
    (0x400040000001000, .force 13 5 (.force 7 52 (.force 18 30 (.force 33 48 (.fork 49 17 25))))),
    (0xf07de197f19f0000, .force 8 11 (.force 42 58 (.force 25 59 (.fork 13 5 49))))]
    [7, 13, 35, 44] (by decide +kernel)
    ⟨moveForcesPacked 5 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261424000d_70400024b0002),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_70400024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_30400024a0102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_8030400024a0002,
     True.intro⟩

public theorem win_200440060b_2400020e044 : Winning 25 0x200440060b 0x2400020e044 :=
  nodePacked 12 4 false
    [(0xff7fed97fb9f00a0, .fork 8 4 11),
    (0x900, .force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33)))),
    (0x80000000000000, .force 4 8 (.force 18 30 (.force 42 58 (.force 48 33 (.fork 32 16 47)))))]
    [4, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440160b_2400020e054,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440160b_2480020e044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440160b_12400020e044,
     True.intro⟩

public theorem win_200440060b_24800204844 : Winning 25 0x200440060b 0x24800204844 :=
  nodePacked 44 4 false
    [(0x2020, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16)))),
    (0xff7fed97fb9f1180, .fork 5 13 15),
    (0x8000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_124000204b02,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_2000124000204b00,
     True.intro⟩

public theorem win_200440060b_2480020c044 : Winning 25 0x200440060b 0x2480020c044 :=
  nodePacked 44 4 false
    [(0x8020000020009a0, .force 18 30 (.force 48 33 (.force 32 16 (.fork 42 47 58)))),
    (0xf37de997f99f1000, .force 13 5 (.force 8 11 (.force 25 49 (.fork 42 58 59)))),
    (0x400040000000000, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25))))]
    [4, 13, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_124000208b02,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_124000208b80,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_2000124000208b00,
     True.intro⟩

public theorem win_200440060b_124000204844 : Winning 25 0x200440060b 0x124000204844 :=
  nodePacked 35 4 false
    [(0x1000000008020, .force 51 19 (.force 34 17 (.force 32 33 (.fork 42 47 58)))),
    (0xff7eed97fb9f3180, .fork 15 5 48)]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_8020401024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_802040112420002,
     True.intro⟩

public theorem win_200440060b_12400020c044 : Winning 25 0x200440060b 0x12400020c044 :=
  nodePacked 35 4 false
    [(0xa0000120800a0, .force 18 30 (.force 33 48 (.force 32 34 (.fork 42 47 58)))),
    (0xff75ed97e9971900, .force 13 5 (.force 25 49 (.fork 19 28 51)))]
    [4, 13, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_8030400024a0002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_807040002420002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_803040012420002,
     True.intro⟩

public theorem win_200440060b_4024000204054 : Winning 25 0x200440060b 0x4024000204054 :=
  nodePacked 55 5 false
    [(0x20, .force 7 52 (.fork 15 11 48)),
    (0xff7bed93fb9b1980, .fork 5 13 15),
    (0x2000, .force 7 52 (.fork 15 5 11)),
    (0x8000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33)))),
    (0x400000000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16))))]
    [18, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_20400024a2022,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_20400024a2102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_261420000d_8020400024a2002,
     True.intro⟩

public theorem win_200440060b_4024000244044 : Winning 25 0x200440060b 0x4024000244044 :=
  nodePacked 34 4 false
    [(0xa020, .force 42 58 (.force 32 47 (.force 35 33 (.fork 51 17 19)))),
    (0xff7bed93fb9b1980, .fork 5 13 15)]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440060b_4024000244054,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440060b_4024800244044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440060b_4124000244044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240440060b_84024000244044,
     True.intro⟩

public theorem win_200440060b_4024800204044 : Winning 25 0x200440060b 0x4024800204044 :=
  nodePacked 44 4 false
    [(0x400002020, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16)))),
    (0xff7bed93fb9b1980, .fork 5 13 15),
    (0x8000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33))))]
    [4, 18, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_100124000200b02,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_100124001200b00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001451_2100124000200b00,
     True.intro⟩

public theorem win_200440060b_4124000204044 : Winning 25 0x200440060b 0x4124000204044 :=
  nodePacked 35 4 false
    [(0x400002020, .force 18 30 (.force 19 51 (.force 16 17 (.fork 48 15 32)))),
    (0xff7bed93fb9b1980, .fork 5 13 15),
    (0x8000, .force 18 30 (.force 19 51 (.force 16 17 (.fork 48 32 33))))]
    [4, 18, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_8020400024a2002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_802040002422022,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_260420010d_802040012422002,
     True.intro⟩

public theorem win_200440060b_80024000204844 : Winning 25 0x200440060b 0x80024000204844 :=
  nodePacked 4 5 false
    [(0x2020, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 15 16)))),
    (0xff7fed97fb9f1180, .fork 5 13 15),
    (0x8000, .force 18 30 (.force 42 58 (.force 32 47 (.fork 48 16 33))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_80024800204844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_80124000204844,
     True.intro⟩

public theorem win_200440060b_8002400020c044 : Winning 25 0x200440060b 0x8002400020c044 :=
  nodePacked 4 5 false
    [(0xff7fed97fb9f00a0, .fork 8 11 12),
    (0x1900, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25)))),
    (0x2000, .force 12 8 (.force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_8002480020c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_8012400020c044,
     True.intro⟩

public theorem win_200440060b_84024000204044 : Winning 25 0x200440060b 0x84024000204044 :=
  nodePacked 4 5 false
    [(0xff7bed93fb9ba0a0, .fork 8 11 12),
    (0x400001900, .force 18 30 (.fork 48 15 33))]
    [18, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_84024000244044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_84024800204044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440061b_84124000204044,
     True.intro⟩

public theorem win_200440420b_24000200c54 : Winning 25 0x200440420b 0x24000200c54 :=
  nodePacked 55 5 false
    [(0x100000000a020, .force 7 52 (.force 23 39 (.force 30 18 (.force 63 43 (.force 46 62 (.force 29 12 (.force 28 31 (.force 19 25 (.fork 51 35 59))))))))),
    (0x1080, .force 5 13 (.force 18 30 (.fork 48 15 33))),
    (0xff7eed97fb9f0100, .force 15 48 (.fork 13 5 12))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418708008_10480000c08a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418708008_12080000c08a0001,
     True.intro⟩

public theorem win_200440420b_24000208454 : Winning 25 0x200440420b 0x24000208454 :=
  nodePacked 55 5 false
    [(0x2000000002020, .force 7 52 (.force 23 39 (.force 18 30 (.force 63 43 (.force 51 59 (.force 17 34 (.fork 19 16 35))))))),
    (0x2000080, .force 5 13 (.force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))))),
    (0xef7ccd9599991900, .force 18 30 (.force 33 48 (.force 49 17 (.fork 13 5 25)))),
    (0x1001200260060000, .force 13 5 (.force 7 52 (.force 25 49 (.force 23 39 (.force 27 24 (.fork 19 28 31))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418708008_10480000848a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000418708008_12080000848a0001,
     True.intro⟩

public theorem win_200440420b_24800200c44 : Winning 25 0x200440420b 0x24800200c44 :=
  nodePacked 44 4 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 13 5 (.force 7 52 (.force 25 49 (.force 24 27 (.force 28 19 (.force 60 12 (.fork 20 16 40)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001851_124000204702,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001851_2000124000204700,
     True.intro⟩

public theorem win_200440420b_24800208444 : Winning 25 0x200440420b 0x24800208444 :=
  nodePacked 44 4 false
    [(0x2000022022020, .force 18 30 (.force 48 33 (.force 32 16 (.force 40 36 (.force 60 20 (.fork 52 7 56)))))),
    (0xef7ccd9599991980, .force 18 30 (.force 33 48 (.force 49 17 (.fork 13 5 25)))),
    (0x1200240040000, .force 13 5 (.force 7 52 (.force 25 49 (.force 24 27 (.force 28 19 (.force 60 12 (.fork 20 16 40))))))),
    (0x1000000000000000, .force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 16 20 (.force 48 32 (.fork 18 30 33)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001851_124000208702,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806001851_2000124000208700,
     True.intro⟩

public theorem win_200440420b_124000200c44 : Winning 25 0x200440420b 0x124000200c44 :=
  nodePacked 35 4 false
    [(0xff7eed95bb9b31a0, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 13 5 (.force 19 51 (.fork 25 28 49)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440420b_124000200c54,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440420b_80124000200c44,
     True.intro⟩

public theorem win_200440420b_124000208444 : Winning 25 0x200440420b 0x124000208444 :=
  nodePacked 35 4 false
    [(0x20000120020a0, .force 18 30 (.force 33 48 (.force 51 19 (.fork 34 17 32)))),
    (0xff75ed97e9971900, .force 13 5 (.force 25 49 (.fork 19 28 51))),
    (0x8000000080000, .force 18 30 (.force 13 5 (.force 33 48 (.fork 49 17 25))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440420b_124000208454,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440420b_80124000208444,
     True.intro⟩

public theorem win_200440420b_80024000200c44 : Winning 25 0x200440420b 0x80024000200c44 :=
  nodePacked 4 5 false
    [(0xb120, .force 18 30 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0xff7fed97fb9f0080, .force 12 8 (.fork 13 5 15))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80024800200c44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80124000200c44,
     True.intro⟩

public theorem win_200440420b_80024000208444 : Winning 25 0x200440420b 0x80024000208444 :=
  nodePacked 4 5 false
    [(0x1002200002022020, .force 12 8 (.force 52 7 (.force 36 20 (.force 48 24 (.fork 18 30 33))))),
    (0xef7ccd95b9991980, .force 13 5 (.force 18 30 (.force 33 48 (.fork 49 17 25)))),
    (0x1000240040000, .force 8 12 (.force 13 5 (.force 25 49 (.force 24 27 (.force 28 19 (.force 40 56 (.fork 20 16 60)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80024800208444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440421b_80124000208444,
     True.intro⟩

public theorem win_2004409241_1060002002508 : Winning 25 0x2004409241 0x1060002002508 :=
  nodePacked 59 1 false
    [(0xb7b2b00bb1b908b2, .force 18 30 (.force 38 54 (.force 50 14 (.force 34 2 (.force 39 36 (.fork 51 17 27)))))),
    (0x4004401440004004, .force 7 52 (.force 4 5 (.force 38 54 (.force 55 21 (.force 51 63 (.fork 39 23 27)))))),
    (0x800c000020000, .force 7 52 (.force 5 4 (.force 21 53 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 60 40 44))))))),
    (0x8000000, .force 7 52 (.force 4 5 (.force 38 54 (.force 55 21 (.force 51 63 (.fork 39 23 36))))))]
    [18, 40, 43, 54] (by decide +kernel)
    ⟨transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_1024480420009_1048000006250002,
     transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_1024480420009_1008000007250002,
     transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_1024480420009_100800000e250002,
     moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_108001468b000_8008102082844008),
     True.intro⟩

public theorem win_2004409241_1060002042408 : Winning 25 0x2004409241 0x1060002042408 :=
  nodePacked 33 1 false
    [(0xe6eef0ddf9bb4806, .force 7 52 (.fork 4 5 8)),
    (0x1100000000000020, .force 38 54 (.force 36 39 (.force 52 7 (.fork 4 8 20))))]
    [4, 7, 8, 40, 43, 52, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204409241_1060002042418,
     moveForcesPacked 38 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_6005408249_41021002205820),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204409241_1060002042508,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204409241_1070002042408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204409241_10e0002042408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204409241_11060002042408,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204409341_801060002042418),
     True.intro⟩

public theorem win_2004409241_1070002002408 : Winning 25 0x2004409241 0x1070002002408 :=
  nodePacked 43 1 false
    [(0xe6eef0ddf9bb4806, .force 7 52 (.fork 4 5 8)),
    (0x11100002000000b0, .force 18 30 (.force 38 54 (.force 50 14 (.force 34 2 (.force 51 17 (.fork 39 27 36)))))),
    (0x800000000000000, .force 8 4 (.force 38 54 (.force 18 30 (.force 50 14 (.force 34 2 (.force 51 17 (.fork 39 27 36)))))))]
    [8, 18] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_6024008249_1020002221822,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_6024008249_1021002221820,
     True.intro⟩

public theorem win_2004409241_10e0002002408 : Winning 25 0x2004409241 0x10e0002002408 :=
  nodePacked 40 1 false
    [(0x6eeef0dd680a4826, .force 8 4 (.force 20 60 (.force 24 56 (.force 52 7 (.force 16 28 (.fork 21 23 31)))))),
    (0x1110000291310090, .force 18 30 (.force 38 54 (.force 39 36 (.force 50 14 (.force 34 2 (.fork 51 17 27))))))]
    [8, 18, 23, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406008249_1444000401484,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406008249_1444001401480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406008249_1444020401480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406008249_8001444000401480,
     True.intro⟩

public theorem win_200442240a_2000220022200240 : Winning 25 0x200442240a 0x2000220022200240 :=
  nodePacked 57 0 false
    [(0xddeedddfd99d5135, .force 7 52 (.fork 15 11 48)),
    (0x11000000008880, .force 2 0 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601222_20024802002081 : Winning 25 0x2004601222 0x20024802002081 :=
  nodePacked 44 2 false
    [(0xffdeed95b99b4d14, .force 3 6 (.force 18 30 (.fork 48 15 33))),
    (0x1000240048048, .force 16 31 (.force 28 60 (.fork 20 23 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601222_20124002002081 : Winning 25 0x2004601222 0x20124002002081 :=
  nodePacked 35 2 false
    [(0xffdeed95b99b4d14, .force 3 6 (.force 18 30 (.fork 48 15 33))),
    (0x48, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x1000240048000, .force 3 6 (.force 19 51 (.force 23 20 (.fork 31 16 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004604502_200000002000b031 : Winning 25 0x2004604502 0x200000002000b031 :=
  nodePacked 45 2 false
    [(0x44004000000044, .force 7 52 (.force 41 33 (.fork 11 9 56))),
    (0x5fbb9f9fdb9f0a88, .force 6 2 (.fork 38 50 54))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400382_1001000010105d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006400382_101000000010105d,
     True.intro⟩

public theorem win_2004604502_200020000000b031 : Winning 25 0x2004604502 0x200020000000b031 :=
  nodePacked 29 2 false
    [(0x1044004000000004, .force 30 18 (.fork 31 16 28)),
    (0xcfbbdf9f9b9f0a88, .force 6 2 (.fork 38 50 54)),
    (0x40, .force 7 52 (.force 30 18 (.fork 31 16 28)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006a00c14_800080080080ab,
     True.intro⟩

public theorem win_2004619002_10200820000b1 : Winning 25 0x2004619002 0x10200820000b1 :=
  nodePacked 6 2 false
    [(0xfdbafd9f799e0d0c, .force 14 13 (.fork 38 50 54)),
    (0x44004000006000, .force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45)))),
    (0x200000000000000, .force 9 3 (.force 14 13 (.fork 38 50 54)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004619042_10200820002b1,
     True.intro⟩

public theorem win_2004619002_1020082000231 : Winning 25 0x2004619002 0x1020082000231 :=
  nodePacked 57 2 false
    [(0xeceecddd20026d44, .force 7 52 (.force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45))))),
    (0x100300251040008, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.fork 54 6 60))))),
    (0x1010000008980000, .force 14 13 (.force 50 38 (.force 18 30 (.force 2 34 (.force 42 62 (.fork 10 6 58))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000804429021_8002001390408,
     True.intro⟩

public theorem win_2004619002_201020082000031 : Winning 25 0x2004619002 0x201020082000031 :=
  nodePacked 9 2 false
    [(0xfdeefddf799e6504, .force 3 6 (.fork 7 11 52)),
    (0x48, .force 7 52 (.force 20 23 (.force 28 24 (.force 60 44 (.fork 30 18 45))))),
    (0x10000000000880, .force 6 3 (.force 14 13 (.fork 38 50 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200462200c_2022220220000002 : Winning 25 0x200462200c 0x2022220220000002 :=
  nodePacked 57 0 false
    [(0xdddddddd0b90dff1, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 7 52 (.fork 15 11 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004809409_10a1000200822 : Winning 25 0x2004809409 0x10a1000200822 :=
  nodePacked 61 2 false
    [(0xd7f0f00df05d03d4, .force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))),
    (0x2004002006000, .force 9 6 (.force 42 58 (.force 47 32 (.force 63 31 (.force 60 62 (.force 44 28 (.fork 45 30 46))))))),
    (0xc018201020000, .force 42 58 (.force 13 14 (.force 8 4 (.fork 25 49 59))))]
    [27, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000486608100_818002008030801,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000486608100_8818002008030001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000486608100_818082008030001,
     True.intro⟩

public theorem win_2004809409_10a1008200820 : Winning 25 0x2004809409 0x10a1008200820 :=
  nodePacked 59 1 false
    [(0x10000006244, .force 42 58 (.fork 8 4 25)),
    (0xd7fef0cff35f0190, .force 14 13 (.fork 6 2 9)),
    (0x2000000000000000, .force 1 2 (.force 42 58 (.fork 8 4 25)))]
    [1, 42] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_104402448c000_104c0021d0000000,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_104402448c000_100c0021d0001000,
     True.intro⟩

public theorem win_2004809409_10e1000200820 : Winning 25 0x2004809409 0x10e1000200820 :=
  nodePacked 40 1 false
    [(0x244, .force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))),
    (0xd7fef0cff35f0190, .force 14 13 (.fork 2 1 6)),
    (0x2000000000006000, .force 1 2 (.force 8 4 (.force 24 56 (.force 27 25 (.force 19 31 (.fork 51 35 39))))))]
    [1, 27, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2424009409_1444200204030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2424009409_1444240204020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2424009409_4001444200204020,
     True.intro⟩

public theorem win_2004809409_8010a1000200820 : Winning 25 0x2004809409 0x8010a1000200820 :=
  nodePacked 27 1 false
    [(0x801c003000004, .force 42 58 (.force 31 19 (.fork 47 32 63))),
    (0xf7f6f00ff05f63d0, .force 1 2 (.force 25 24 (.fork 51 38 39)))]
    [1, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c809409_8010a1000200822,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c809409_8010e1000200820,
     True.intro⟩

public theorem win_2005681001_1000111010110008 : Winning 25 0x2005681001 0x1000111010110008 :=
  nodePacked 32 1 false
    [(0x6fff6aceea86eee6, .force 4 8 (.fork 42 47 63)),
    (0x8000840000000110, .force 52 7 (.force 5 53 (.fork 15 10 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064000d1_90024800000128 : Winning 25 0x20064000d1 0x90024800000128 :=
  nodePacked 44 1 false
    [(0xff06ec06f0b66e06, .force 24 27 (.force 48 15 (.force 32 16 (.fork 36 12 40)))),
    (0x9000000009000, .force 19 28 (.force 18 30 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x19109010000, .force 13 49 (.force 15 48 (.force 12 14 (.fork 28 19 60))))]
    [19, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806402203_2002124010001024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806402203_2022124000001024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806402203_2202124000001024,
     True.intro⟩

public theorem win_20064000d1_90124000000128 : Winning 25 0x20064000d1 0x90124000000128 :=
  nodePacked 35 1 false
    [(0x10002, .force 13 49 (.force 15 48 (.force 14 12 (.force 2 10 (.force 24 27 (.force 62 42 (.fork 30 18 46))))))),
    (0xdf0fed970002fe04, .force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x20000000f9bc0000, .force 49 13 (.force 48 15 (.force 51 50 (.force 34 17 (.fork 32 16 33)))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064000d1_b0124000000128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064000d1_d0124000000128,
     True.intro⟩

public theorem win_20064000d1_b0024000000128 : Winning 25 0x20064000d1 0xb0024000000128 :=
  nodePacked 54 1 false
    [(0x3b0e699679be3a02, .force 48 15 (.force 32 16 (.force 42 47 (.force 2 62 (.fork 10 14 58))))),
    (0xc40184010000c404, .force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x80010000, .force 27 24 (.force 15 48 (.force 51 39 (.force 60 57 (.fork 30 18 45)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_60242b0008_408d2040101,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_60242b0008_8000408d2040001,
     True.intro⟩

public theorem win_20064000d1_d0024000000128 : Winning 25 0x20064000d1 0xd0024000000128 :=
  nodePacked 53 1 false
    [(0x7b0ee996799e7e06, .force 48 15 (.force 16 32 (.force 21 31 (.fork 63 42 58)))),
    (0x8401040100008000, .force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x80210000, .force 18 30 (.force 48 15 (.force 49 13 (.force 50 51 (.force 2 34 (.force 42 62 (.fork 10 14 58)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_60224d0001_201d4020808,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_60224d0001_1000201d4020008,
     True.intro⟩

public theorem win_200642000b_20211218004 : Winning 25 0x200642000b 0x20211218004 :=
  nodePacked 20 4 false
    [(0x110011000000190, .force 13 49 (.force 9 5 (.force 51 34 (.fork 12 6 38)))),
    (0xfee7fc89e88c6e60, .force 52 7 (.force 4 36 (.force 12 8 (.fork 51 34 38)))),
    (0x1000, .force 7 52 (.force 13 49 (.force 5 9 (.force 6 4 (.force 51 34 (.force 60 40 (.fork 54 38 57))))))),
    (0x8004400000000, .force 13 49 (.force 9 5 (.force 52 7 (.force 4 36 (.fork 12 6 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006480089_11024010010804 : Winning 25 0x2006480089 0x11024010010804 :=
  nodePacked 60 1 false
    [(0xefe6e0930904f772, .force 20 40 (.force 21 23 (.force 17 29 (.fork 51 34 35)))),
    (0x100460020000, .force 35 51 (.force 20 40 (.force 23 21 (.fork 27 24 31)))),
    (0x10000b00000, .force 24 27 (.force 13 49 (.force 30 18 (.force 15 45 (.force 5 10 (.force 12 14 (.fork 6 4 9))))))),
    (0x80c0080000000, .force 30 18 (.force 15 45 (.force 5 10 (.force 21 53 (.fork 20 23 40)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1004003209208_1208003028000060,
     True.intro⟩

end TicTacToe.Qubic
