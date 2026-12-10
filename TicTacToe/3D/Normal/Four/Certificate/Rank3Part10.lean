module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_2000004000002 : Winning 30 0x29 0x2000004000002 :=
  nodePacked 12 2 false
    [(0xfffdfffdfbfdec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 17, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000004000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000004020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000204000002,
     True.intro⟩

public theorem win_29_2000004000004 : Winning 30 0x29 0x2000004000004 :=
  nodePacked 12 1 false
    [(0xfffdfffffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000004000044,
     True.intro⟩

public theorem win_29_2000004000010 : Winning 30 0x29 0x2000004000010 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0fff0fbf0ffc0, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000004000040 : Winning 30 0x29 0x2000004000040 :=
  nodePacked 21 1 false
    [(0x5100000200020006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2efdf8fdfb0df790, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000000000000800, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000004000200 : Winning 30 0x29 0x2000004000200 :=
  nodePacked 21 1 false
    [(0x5000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xdddf0fffb8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x220030000500000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))))))),
    (0xa0000c0000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000004000400 : Winning 30 0x29 0x2000004000400 :=
  nodePacked 42 1 false
    [(0x5100030000000806, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))))),
    (0x2efdf8fdfb0df3d0, .force 2 1 (.force 22 62 (.force 21 63 (.force 60 41 (.fork 20 23 40))))),
    (0x200d20000, .force 1 2 (.force 9 13 (.force 21 63 (.force 41 61 (.force 40 43 (.force 25 57 (.force 53 37 (.force 8 59 (.fork 12 4 6))))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_4042000000020,
     True.intro⟩

public theorem win_29_2000004001000 : Winning 30 0x29 0x2000004001000 :=
  nodePacked 21 1 false
    [(0x5100400220020006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2efdb8fddb0de7d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x30000900800, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14))))))),
    (0x8000000000400000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 41 44 45))))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000004008000 : Winning 30 0x29 0x2000004008000 :=
  nodePacked 48 1 false
    [(0xfff0fff0fbf07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000e000e0000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [1, 2, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000002002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000002010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000002100,
     True.intro⟩

public theorem win_29_3000000000010 : Winning 30 0x29 0x3000000000010 :=
  nodePacked 21 1 false
    [(0x4000040000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfe0f0efff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x1000000000d00000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.fork 41 57 61))))))),
    (0x2010081000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x30000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b000000000010,
     True.intro⟩

public theorem win_29_4000000200010 : Winning 30 0x29 0x4000000200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7bffbfffdfcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000000200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84000000200010,
     True.intro⟩

public theorem win_29_4000000200400 : Winning 30 0x29 0x4000000200400 :=
  nodePacked 12 1 false
    [(0xfffbffffffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000000200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000000200600,
     True.intro⟩

public theorem win_29_4000000208000 : Winning 30 0x29 0x4000000208000 :=
  nodePacked 12 1 false
    [(0xfffbffffffdf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000000208200,
     True.intro⟩

public theorem win_29_4000004000002 : Winning 30 0x29 0x4000004000002 :=
  nodePacked 12 2 false
    [(0xfffbffbffbffac04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004004000002,
     True.intro⟩

public theorem win_29_4000004000004 : Winning 30 0x29 0x4000004000004 :=
  nodePacked 42 1 false
    [(0x7f70733373533312, .force 15 10 (.force 63 21 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0x80000000800cc0, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 41 45 (.force 1 61 (.fork 17 49 51))))))))),
    (0xa888888080000, .force 15 10 (.force 7 11 (.force 21 63 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000000000000, .force 15 10 (.force 63 21 (.force 31 47 (.force 7 11 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))]
    [14, 15, 18, 21, 34, 38, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002000002002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002000008002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002200000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2042000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002000020002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002002000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_8002002000000002,
     True.intro⟩

public theorem win_29_4000004000010 : Winning 30 0x29 0x4000004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfffbffbffbff8d80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004004000010,
     True.intro⟩

public theorem win_29_4000004000040 : Winning 30 0x29 0x4000004000040 :=
  nodePacked 22 1 false
    [(0xe400000000000006, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xbbbf8bffb0fbf90, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x1000010000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 62 (.force 37 52 (.fork 21 53 63)))))),
    (0x200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.force 32 47 (.force 41 60 (.force 33 45 (.fork 48 16 18))))))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 42 62 (.force 21 63 (.force 23 20 (.force 37 53 (.fork 7 11 52))))))),
    (0x40040000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 41 60 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000002002020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2002002000020,
     True.intro⟩

public theorem win_29_4000004000200 : Winning 30 0x29 0x4000004000200 :=
  nodePacked 21 1 false
    [(0x7000000400040006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbf0bbfb8bbdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xb0000100000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 1 2 (.force 37 53 (.force 15 10 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000004004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004000200,
     True.intro⟩

public theorem win_29_4000004000400 : Winning 30 0x29 0x4000004000400 :=
  nodePacked 42 1 false
    [(0x20000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0x2ffbf0bf7b0ebbd0, .force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.fork 2 1 62))))),
    (0x5000090080d10000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [14, 21, 38] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002000002020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2042000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002002000020,
     True.intro⟩

public theorem win_29_4000004000800 : Winning 30 0x29 0x4000004000800 :=
  nodePacked 41 1 false
    [(0x6, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xffbf1bbfb0bb7d0, .force 1 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000c0400b40000, .force 10 15 (.force 22 60 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 7 (.fork 12 8 9))))))),
    (0x5000000000400000, .force 10 15 (.force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4004000004010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4004004000010,
     True.intro⟩

public theorem win_29_4000004001000 : Winning 30 0x29 0x4000004001000 :=
  nodePacked 51 1 false
    [(0x3000780270006, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))),
    (0xfff0ffb07bd0afd0, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800000000, .force 2 1 (.force 34 17 (.force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 38 21 (.force 37 36 (.force 22 52 (.fork 42 46 62)))))))))))]
    [14, 19, 38] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_5004000004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1004000004080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1004004004000,
     True.intro⟩

public theorem win_29_4000004002000 : Winning 30 0x29 0x4000004002000 :=
  nodePacked 6 1 false
    [(0x8406, .force 4 7 (.fork 12 8 9)),
    (0xfffbffbffbff1b90, .force 2 1 (.fork 10 14 15))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2000002006000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002002004000,
     True.intro⟩

public theorem win_29_4000004004000 : Winning 30 0x29 0x4000004004000 :=
  nodePacked 38 1 false
    [(0x400043002, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 54 (.force 37 52 (.force 36 39 (.force 41 60 (.force 44 35 (.force 32 40 (.force 45 33 (.fork 47 42 46))))))))))),
    (0x400040000000890, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))))),
    (0xfbfbfbbbfbfb0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [2, 6, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_80004000000090,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_80004000000030,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_80004000000410,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_80004000000050,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_80004000001010,
     True.intro⟩

public theorem win_29_4000004008000 : Winning 30 0x29 0x4000004008000 :=
  nodePacked 21 1 false
    [(0x200220060b062206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdfd9dd99f0d91dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20020000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [14, 37, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_400000400c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4002004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004008000,
     True.intro⟩

public theorem win_29_4002000000002 : Winning 30 0x29 0x4002000000002 :=
  nodePacked 12 2 false
    [(0xfffbffdfffffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4002000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4002000000042,
     True.intro⟩

public theorem win_29_4002000000004 : Winning 30 0x29 0x4002000000004 :=
  nodePacked 63 1 false
    [(0x77f0775377733312, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xb8088800840c0, .force 42 21 (.force 10 15 (.force 26 58 (.force 43 23 (.force 41 40 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x800000008008c00, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x80000800000, .force 21 42 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 22 60 (.force 28 19 (.fork 31 30 47))))))))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_2220000000000008,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_222000000000008,
     True.intro⟩

public theorem win_29_4002000000010 : Winning 30 0x29 0x4002000000010 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0xfff0ffd0fff0ffc0, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800080000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002000000040 : Winning 30 0x29 0x4002000000040 :=
  nodePacked 51 1 false
    [(0x3000700070002, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0x4, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))),
    (0xfff0ffd0fff0bb90, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002000000200 : Winning 30 0x29 0x4002000000200 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0xfff0ffd0fff0fdd0, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 42 46 (.fork 22 54 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002000000400 : Winning 30 0x29 0x4002000000400 :=
  nodePacked 60 1 false
    [(0x4, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 25 57 (.force 8 59 (.fork 12 4 6))))))))),
    (0x2ffbd0ddff0ffbd0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x90200900000, .force 1 2 (.force 9 13 (.force 41 22 (.force 21 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6)))))))),
    (0x8000060000600000, .force 1 2 (.force 9 13 (.force 20 40 (.force 6 12 (.force 4 7 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x4000200000000000, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_2040000000000028,
     True.intro⟩

public theorem win_29_4002000001000 : Winning 30 0x29 0x4002000001000 :=
  nodePacked 63 1 false
    [(0x5000070000300006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x2ffbf0dfff0fefd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 42 21 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4002000008000 : Winning 30 0x29 0x4002000008000 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.fork 29 17 46))))))))),
    (0x4ffa50debb0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x90008d0140d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000220000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [1, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4002000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4002004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_5002000008000,
     True.intro⟩

public theorem win_29_4004004000000 : Winning 30 0x29 0x4004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 12 13 (.fork 4 6 8)))),
    (0xfffbffbffbff3b90, .force 2 1 (.fork 10 6 15)),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 12))),
    (0x8000, .force 2 1 (.force 6 10 (.force 4 7 (.fork 12 8 9))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1281_10002000400040,
     True.intro⟩

public theorem win_29_4800000000002 : Winning 30 0x29 0x4800000000002 :=
  nodePacked 21 2 false
    [(0xef0b7cdfff0f7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000800080, .force 42 63 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8f00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1070000000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x32000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800000000004 : Winning 30 0x29 0x4800000000004 :=
  nodePacked 48 1 false
    [(0xeefa59dcbbbb3312, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x8880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x1100062004400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))),
    (0x200340000000, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_800000000004044,
     True.intro⟩

public theorem win_29_4800000000010 : Winning 30 0x29 0x4800000000010 :=
  nodePacked 48 1 false
    [(0xa088f000f0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xfff07770fff0ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800000000040 : Winning 30 0x29 0x4800000000040 :=
  nodePacked 21 1 false
    [(0x8000040000000002, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4ffb7056ff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x30000b8900900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 42 63 (.fork 22 52 62)))))),
    (0x2000400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800000000200 : Winning 30 0x29 0x4800000000200 :=
  nodePacked 48 1 false
    [(0xa088c000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff07770fff0fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x300040000, .force 2 1 (.force 15 10 (.force 37 26 (.force 21 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800000000400 : Winning 30 0x29 0x4800000000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 41 60 (.force 33 45 (.fork 48 18 26))))))))),
    (0x2bbb78ff7f0f7bd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd440050080d08000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800000001000 : Winning 30 0x29 0x4800000001000 :=
  nodePacked 48 1 false
    [(0xa088f000f0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xfff07770fff0efd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800000008000 : Winning 30 0x29 0x4800000008000 :=
  nodePacked 60 1 false
    [(0x100400042206, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0xdd909d95d995dd0, .force 41 22 (.force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x6222662222620000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 8 4 (.force 24 56 (.fork 36 32 48))))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_400b0000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_400e0000000000,
     True.intro⟩

public theorem win_29_5000000000002 : Winning 30 0x29 0x5000000000002 :=
  nodePacked 21 2 false
    [(0x7bc0f0dffb0f7354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 15 10 (.force 63 42 (.force 47 31 (.force 37 53 (.force 43 23 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x400000000008c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0xf0004800000, .force 15 10 (.force 37 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 52 22 (.fork 36 20 39))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000002,
     True.intro⟩

public theorem win_29_5000000000004 : Winning 30 0x29 0x5000000000004 :=
  nodePacked 21 1 false
    [(0x6a00fcdbff0b3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x40000000000ccc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x11f0032000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x8000000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))))]
    [18, 34, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_5000000040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_5000400000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000004,
     True.intro⟩

public theorem win_29_5000000000010 : Winning 30 0x29 0x5000000000010 :=
  nodePacked 21 1 false
    [(0x4000030000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x2b90f8ffff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x9400040000900000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x60000000400000, .force 15 10 (.force 7 11 (.force 63 42 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000010,
     True.intro⟩

public theorem win_29_5000000000040 : Winning 30 0x29 0x5000000000040 :=
  nodePacked 21 1 false
    [(0x7370737773573312, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x4008404, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 41 45 60))))))))))),
    (0x8c808c8888884880, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000040,
     True.intro⟩

public theorem win_29_5000000000200 : Winning 30 0x29 0x5000000000200 :=
  nodePacked 21 1 false
    [(0x3000020000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x4ee0f0ffff0ffdd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x1100d0000900000, .force 1 2 (.force 15 10 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000200,
     True.intro⟩

public theorem win_29_5000000000400 : Winning 30 0x29 0x5000000000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2b90f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x5000050000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x460000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000000000400,
     True.intro⟩

public theorem win_29_5000000001000 : Winning 30 0x29 0x5000000001000 :=
  nodePacked 37 1 false
    [(0x7bc0f0cffa0f6356, .force 15 10 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x84100d0004d08c80, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x200000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60))))))))),
    (0x20020000000000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.fork 63 21 31)))))))]
    [24, 36, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8800400000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8800000020001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8880000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8808000000001000,
     True.intro⟩

public theorem win_29_5000000008000 : Winning 30 0x29 0x5000000008000 :=
  nodePacked 12 1 false
    [(0xfff0ffdffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9, 26, 37, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_7000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000000008000,
     True.intro⟩

public theorem win_29_7000000000000 : Winning 30 0x29 0x7000000000000 :=
  nodePacked 51 1 false
    [(0x1001003356, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63)))))),
    (0x8880, .force 1 2 (.force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0x400, .force 1 2 (.force 35 19 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))),
    (0xfff0ffeffeff4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000082 : Winning 30 0x29 0x8000000000082 :=
  nodePacked 21 2 false
    [(0x7bd67bdefbde7b54, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4000400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x400800100010000, .force 37 53 (.force 15 10 (.force 26 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x21000000000000, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x8000000000000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 41 45 (.force 42 47 (.force 40 43 (.fork 60 20 22)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8002000000082,
     True.intro⟩

public theorem win_29_8000000000084 : Winning 30 0x29 0x8000000000084 :=
  nodePacked 21 1 false
    [(0x7bd67bdefbde3b12, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x40100000400c440, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x8000800100010000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))),
    (0x20002000000000, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000090 : Winning 30 0x29 0x8000000000090 :=
  nodePacked 21 1 false
    [(0x7bd67bdefbde7b46, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80000000000c0 : Winning 30 0x29 0x80000000000c0 :=
  nodePacked 21 1 false
    [(0x5000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2777f8ffff0fff10, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8880040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000102 : Winning 30 0x29 0x8000000000102 :=
  nodePacked 21 2 false
    [(0x7bd67bdefbde70d4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x401800104018e00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000104 : Winning 30 0x29 0x8000000000104 :=
  nodePacked 37 1 false
    [(0x73567bde7bde7ad2, .force 21 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x1000004008000, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8ca0840180210000, .force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000110 : Winning 30 0x29 0x8000000000110 :=
  nodePacked 21 1 false
    [(0x38800b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4777f0ffff8ffec0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000140 : Winning 30 0x29 0x8000000000140 :=
  nodePacked 21 1 false
    [(0x5000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2777f8ffff0ffe90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8880040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000180 : Winning 30 0x29 0x8000000000180 :=
  nodePacked 21 1 false
    [(0x5880030000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x2777f8ffff0ffe50, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000202 : Winning 30 0x29 0x8000000000202 :=
  nodePacked 21 2 false
    [(0x7bd67bdefbde70d4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x401800104018d00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000204 : Winning 30 0x29 0x8000000000204 :=
  nodePacked 21 1 false
    [(0x73567bde7bde79d2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xc01800184018000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x80040000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000210 : Winning 30 0x29 0x8000000000210 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f1ffff0ffdc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000240 : Winning 30 0x29 0x8000000000240 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777f8ffff0ffd90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000280 : Winning 30 0x29 0x8000000000280 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f1ffff0ffd50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000300 : Winning 30 0x29 0x8000000000300 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xff7f0ffff8ff0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x800, .force 10 15 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000700,
     True.intro⟩

end TicTacToe.Qubic
