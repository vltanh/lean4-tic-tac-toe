module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_804000012 : Winning 29 0x1029 0x804000012 :=
  nodePacked 60 2 false
    [(0xccb7edb7e997e584, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x348024002680a40, .force 20 40 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x2000100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 10 15 (.force 8 11 (.fork 42 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_804000042 : Winning 29 0x1029 0x804000042 :=
  nodePacked 60 2 false
    [(0xeefeeee0eaeeee84, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011701110110, .force 41 22 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x100010000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 42 43 (.force 25 59 (.force 57 9 (.fork 51 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2000200440 : Winning 29 0x1029 0x2000200440 :=
  nodePacked 20 1 false
    [(0xee7efe0eeeceaa82, .force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32))))),
    (0x181009101010110, .force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13))))))),
    (0x1000004010004000, .force 2 1 (.force 4 8 (.force 36 52 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x10000000000, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.force 38 51 (.force 50 14 (.fork 2 1 34))))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_2000200700,
     True.intro⟩

public theorem win_1029_2000208040 : Winning 29 0x1029 0x2000208040 :=
  nodePacked 48 1 false
    [(0xefeeeece6ace6e86, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1010111095100110, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2004008080 : Winning 29 0x1029 0x2004008080 :=
  nodePacked 48 1 false
    [(0x2246, .force 4 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xffeeffdffbbf4d10, .force 1 2 (.fork 9 6 13))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1000020000001208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1000020000000248,
     True.intro⟩

public theorem win_1029_2004008800 : Winning 29 0x1029 0x2004008800 :=
  nodePacked 48 1 false
    [(0x2246, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xfefefddffbff4590, .force 1 2 (.fork 9 6 13))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1000220000008008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1000220040000008,
     True.intro⟩

public theorem win_1029_2004208000 : Winning 29 0x1029 0x2004208000 :=
  nodePacked 48 1 false
    [(0x8cee8ccf08ce0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x80000040, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x200, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1000020000100009,
     True.intro⟩

public theorem win_1029_200c008000 : Winning 29 0x1029 0x200c008000 :=
  nodePacked 48 1 false
    [(0x2002246, .force 24 36 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0xfff6ff5ff0ff4d90, .force 1 2 (.fork 9 6 13))]
    [24, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1000120010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1000120800000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_1000124000000008,
     True.intro⟩

public theorem win_1029_4000210010 : Winning 29 0x1029 0x4000210010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))))),
    (0xff7fffbf7bdecd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9, 26, 31] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_226610000_401000090060008)),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000041048,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000040248,
     True.intro⟩

public theorem win_1029_4000240010 : Winning 29 0x1029 0x4000240010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff7bffbbffdbcd80, .force 1 2 (.fork 9 6 13)),
    (0x4000400002000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000080040018,
     True.intro⟩

public theorem win_1029_4002200010 : Winning 29 0x1029 0x4002200010 :=
  nodePacked 55 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbfddddcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 17, 29] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_206610000_1001000081040008),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000080048008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000048088,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000048808,
     True.intro⟩

public theorem win_1029_4004000012 : Winning 29 0x1029 0x4004000012 :=
  nodePacked 21 2 false
    [(0xea0bf89ffb0f2044, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1a0002000008980, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x1050000000800600, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 36 24 (.force 40 44 (.fork 41 43 45)))))))),
    (0x10000500000, .force 15 10 (.force 6 9 (.force 14 13 (.force 53 37 (.force 63 42 (.force 58 48 (.force 46 29 (.force 47 31 (.force 45 44 (.fork 30 60 62)))))))))),
    (0x20000000000, .force 63 42 (.force 10 15 (.force 43 23 (.force 9 6 (.force 11 8 (.force 59 27 (.force 51 55 (.force 34 17 (.force 53 37 (.force 48 58 (.force 33 18 (.fork 35 19 32)))))))))))),
    (0x400000000000000, .force 6 9 (.force 10 15 (.force 14 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 62 30 (.fork 60 41 61)))))))))]
    [14, 42, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_4004004012,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201429_20044004008012)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_4004004000012,
     True.intro⟩

public theorem win_1029_4004000210 : Winning 29 0x1029 0x4004000210 :=
  nodePacked 21 1 false
    [(0x2000000000000002, .force 10 15 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 53 37 (.force 48 58 (.force 32 16 (.fork 36 24 44))))))))),
    (0x4, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 45 33 (.force 61 1 (.fork 29 13 46))))))))),
    (0xffbf8bffb0fadc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd000000000400000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 14 25))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_4004004210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_4004004000210,
     True.intro⟩

public theorem win_1029_4004004002 : Winning 29 0x1029 0x4004004002 :=
  nodePacked 50 2 false
    [(0xfffbffbffbffac04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 10 15 (.force 8 4 (.fork 9 6 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1000021040008,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216280000_1000020450008),
     True.intro⟩

public theorem win_1029_4004004010 : Winning 29 0x1029 0x4004004010 :=
  nodePacked 50 1 false
    [(0x2240, .force 2 1 (.force 15 10 (.force 11 7 (.force 34 18 (.force 51 17 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))),
    (0xff7bffbffbdf8980, .force 1 2 (.fork 9 6 13))]
    [1, 2, 10, 21, 55] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1000021040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1000001060008,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216220000_10000210c0008),
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1000001041008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1001001040008,
     True.intro⟩

public theorem win_1029_4004004100 : Winning 29 0x1029 0x4004004100 :=
  nodePacked 50 1 false
    [(0x2006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xfffbffbffbff8890, .force 1 2 (.fork 9 6 13)),
    (0x240, .force 2 1 (.force 15 10 (.force 11 7 (.force 34 18 (.force 51 17 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))),
    (0x400, .force 2 1 (.force 18 34 (.force 48 33 (.force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 7 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4004008040 : Winning 29 0x1029 0x4004008040 :=
  nodePacked 22 1 false
    [(0xe000840080800006, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))),
    (0xffa789f7b0f2f90, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x1000000000100000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63)))))))),
    (0x200000, .force 1 2 (.force 4 8 (.force 13 9 (.force 60 41 (.force 20 40 (.force 52 36 (.force 37 7 (.force 25 49 (.fork 28 19 44))))))))),
    (0x30000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 37 53 (.fork 52 7 36)))))))]
    [14, 37, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_2002003020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_6002001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8002002001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_2002002001020,
     True.intro⟩

public theorem win_1029_4004008200 : Winning 29 0x1029 0x4004008200 :=
  nodePacked 48 1 false
    [(0x8000f000e0006, .force 4 8 (.force 36 24 (.force 52 20 (.force 7 6 (.force 22 37 (.fork 60 41 56)))))),
    (0xfff2ffb0fbf02dd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1002220000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1002020040008000,
     True.intro⟩

public theorem win_1029_400400c000 : Winning 29 0x1029 0x400400c000 :=
  nodePacked 50 1 false
    [(0xfffaff9ffbff2c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13)),
    (0x240, .force 2 1 (.force 18 34 (.force 4 8 (.force 48 33 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1001000000440008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1020000440008,
     True.intro⟩

public theorem win_1029_4004200010 : Winning 29 0x1029 0x4004200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))))),
    (0xff7bffbf7bde8d80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 2 1 (.fork 10 14 15)))]
    [9, 14, 16, 31, 50] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_226e10000_8001000090160008))),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000001041008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000041048,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000041208,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1001000041008,
     True.intro⟩

public theorem win_1029_4008200010 : Winning 29 0x1029 0x4008200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 63 43 (.force 59 51 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))))))),
    (0xff7fffbff7dfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 2 1 (.fork 10 14 15)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000080042008,
     True.intro⟩

public theorem win_1029_4010200010 : Winning 29 0x1029 0x4010200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff7fffbfefdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000080040408,
     True.intro⟩

public theorem win_1029_4020200010 : Winning 29 0x1029 0x4020200010 :=
  nodePacked 55 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbfddddcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 17, 25] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_206610000_11000081040008),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000080040808,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000040888,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000048808,
     True.intro⟩

public theorem win_1029_4080200010 : Winning 29 0x1029 0x4080200010 :=
  nodePacked 55 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbf7bdecd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 2 1 (.fork 10 14 15)))]
    [1, 9, 16, 26] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000840208,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000080040208,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000040248,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1000000041208,
     True.intro⟩

public theorem win_1029_4100200010 : Winning 29 0x1029 0x4100200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff7fffbeffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_41000080040008,
     True.intro⟩

public theorem win_1029_4200200010 : Winning 29 0x1029 0x4200200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff7fffbdffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_81000080040008,
     True.intro⟩

public theorem win_1029_4400200010 : Winning 29 0x1029 0x4400200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff7bbbbbffdbcd80, .force 1 2 (.fork 9 6 13)),
    (0x4000000042000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_11000080040008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1011000000040008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_111000000040008,
     True.intro⟩

public theorem win_1029_6004008000 : Winning 29 0x1029 0x6004008000 :=
  nodePacked 48 1 false
    [(0x8000002246, .force 36 24 (.force 4 8 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xfffaff0ffbff0d90, .force 1 2 (.fork 9 6 13))]
    [14, 36, 50] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1000220000008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1000020000008088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1000020040008008,
     True.intro⟩

public theorem win_1029_8000200300 : Winning 29 0x1029 0x8000200300 :=
  nodePacked 48 1 false
    [(0x200c000d000b0006, .force 36 24 (.force 15 10 (.force 11 7 (.force 26 37 (.force 18 33 (.force 22 30 (.fork 41 56 60))))))),
    (0xdff2fd70ffd0e0d0, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x20200040800, .force 10 15 (.force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.force 6 7 (.fork 2 1 14))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000820002001,
     True.intro⟩

public theorem win_1029_8000200440 : Winning 29 0x1029 0x8000200440 :=
  nodePacked 48 1 false
    [(0x200c020e000e0002, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xdff2fd70ffd0eb90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 40 60 (.force 32 44 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000020002801,
     True.intro⟩

public theorem win_1029_8000200600 : Winning 29 0x1029 0x8000200600 :=
  nodePacked 48 1 false
    [(0xee7eee0eeecee8c6, .force 8 4 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x1180117011100010, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000820002001,
     True.intro⟩

public theorem win_1029_8000208040 : Winning 29 0x1029 0x8000208040 :=
  nodePacked 51 1 false
    [(0x6, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xfff07771ffd02b90, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x6000600064400, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13)))))),
    (0x1880800090000, .force 17 34 (.force 1 2 (.force 13 9 (.force 25 38 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000208200 : Winning 29 0x1029 0x8000208200 :=
  nodePacked 51 1 false
    [(0x7002604050006, .force 38 25 (.force 4 8 (.force 6 7 (.force 22 54 (.force 35 19 (.fork 41 44 60)))))),
    (0xfff0ff51fbd06dd0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x20000, .force 25 38 (.force 19 35 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))),
    (0x800080000, .force 4 8 (.force 6 7 (.force 38 25 (.force 22 54 (.force 2 1 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000012 : Winning 29 0x1029 0x8004000012 :=
  nodePacked 60 2 false
    [(0xedb7ed37a9bbed84, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x248104852040240, .force 20 40 (.force 15 10 (.force 14 13 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 7 11 52))))))),
    (0x20000400000, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000042 : Winning 29 0x1029 0x8004000042 :=
  nodePacked 60 2 false
    [(0xeeeeee6feaeeee84, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x11011011110110, .force 15 10 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 63 21 61))))))),
    (0x100100000000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 10 15 (.force 9 11 (.force 25 57 (.fork 42 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000044 : Winning 29 0x1029 0x8004000044 :=
  nodePacked 42 1 false
    [(0x7777fb3bd9ddaa82, .force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x888004400000110, .force 15 10 (.force 14 13 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x2004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 1 13 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000000020220000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2008000222,
     True.intro⟩

public theorem win_1029_8004000210 : Winning 29 0x1029 0x8004000210 :=
  nodePacked 51 1 false
    [(0x1000b000d0006, .force 25 38 (.force 17 34 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))),
    (0xfff2ff70fbf0edc0, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x4000400020000, .force 2 1 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 10 14 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000300 : Winning 29 0x1029 0x8004000300 :=
  nodePacked 42 1 false
    [(0x4601002000008006, .force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25))))))),
    (0x9dc01545bda40d0, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 33 45 (.fork 48 16 18))))))),
    (0x420000000800, .force 10 15 (.force 21 63 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.fork 22 52 62))))))),
    (0xb022b80ba0252000, .force 2 1 (.force 10 15 (.force 6 14 (.force 22 62 (.force 38 54 (.force 51 25 (.fork 34 17 46)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_2008000070,
     True.intro⟩

public theorem win_1029_8008208000 : Winning 29 0x1029 0x8008208000 :=
  nodePacked 51 1 false
    [(0xfff7ff7ff7df6c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800c008000 : Winning 29 0x1029 0x800c008000 :=
  nodePacked 51 1 false
    [(0x1002246, .force 25 38 (.force 17 34 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0xfff6ff5ff0ff4d90, .force 1 2 (.fork 9 6 13))]
    [25, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_d004000004000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_c004000005000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_c004002004000,
     True.intro⟩

public theorem win_1029_20800200002 : Winning 29 0x1029 0x20800200002 :=
  nodePacked 61 2 false
    [(0xdfffedb7ffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 38, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_401000000840008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_401000080040008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_8401000000040008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_421000000040008,
     True.intro⟩

public theorem win_1029_40000000092 : Winning 29 0x1029 0x40000000092 :=
  nodePacked 60 2 false
    [(0x4218104812080244, .force 15 10 (.force 22 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0xade7e997edb7ed00, .force 44 28 (.force 9 6 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x22000400000, .force 9 6 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000c2 : Winning 29 0x1029 0x400000000c2 :=
  nodePacked 48 2 false
    [(0xefeeeaeeeeeeee04, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x10000000010110, .force 18 33 (.force 15 10 (.force 14 13 (.force 26 37 (.force 22 30 (.force 50 38 (.force 34 2 (.fork 51 17 49)))))))),
    (0x1000111011100000, .force 4 8 (.force 15 10 (.force 14 13 (.force 26 37 (.force 38 50 (.force 21 55 (.fork 16 31 32))))))),
    (0x100000000, .force 18 33 (.force 15 10 (.force 14 13 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 17 19 (.force 34 51 (.force 50 2 (.fork 26 37 38))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000000282 : Winning 29 0x1029 0x40000000282 :=
  nodePacked 60 2 false
    [(0x2bff0bff0bff0844, .force 28 44 (.force 8 4 (.force 15 10 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))),
    (0x4000100010000010, .force 15 10 (.force 22 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x8400e000e400e500, .force 41 22 (.force 44 28 (.force 40 20 (.force 32 36 (.force 35 38 (.force 34 33 (.fork 51 17 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000000482 : Winning 29 0x1029 0x40000000482 :=
  nodePacked 60 2 false
    [(0xeaeeeaeeeaefea44, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x101011101100110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 20 40 (.force 4 8 (.force 38 51 (.force 21 55 (.force 37 53 (.fork 36 39 52))))))))),
    (0x10000000000000, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8088001000000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8880001000000020,
     True.intro⟩

public theorem win_1029_40000000882 : Winning 29 0x1029 0x40000000882 :=
  nodePacked 60 2 false
    [(0xefeee0eeeeeee644, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x1111111110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 15 10 (.force 45 30 (.force 37 33 (.fork 13 14 49))))))),
    (0x100a0000000000, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000008082 : Winning 29 0x1029 0x40000008082 :=
  nodePacked 60 2 false
    [(0xeefe6aceeeee6e44, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101811101110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x102010000000, .force 4 8 (.force 22 41 (.force 6 9 (.force 38 54 (.force 21 55 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000040012 : Winning 29 0x1029 0x40000040012 :=
  nodePacked 51 2 false
    [(0xed77a9b3ed93ed84, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x1280520810680240, .force 38 25 (.force 17 34 (.force 15 10 (.force 39 27 (.force 37 36 (.force 14 13 (.fork 26 48 50))))))),
    (0x4402000000, .force 6 9 (.force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000040210 : Winning 29 0x1029 0x40000040210 :=
  nodePacked 51 1 false
    [(0x73f7737773730046, .force 19 35 (.force 15 10 (.force 14 13 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0xc0088808c80ed80, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 41 60 (.force 21 61 (.fork 17 29 34))))))),
    (0x8000000800080000, .force 25 38 (.force 15 10 (.force 11 7 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000048040 : Winning 29 0x1029 0x40000048040 :=
  nodePacked 60 1 false
    [(0xeeeeeaeeeeeb6e86, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111011101100110, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13)))))),
    (0x10000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.force 44 32 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13)))))))))),
    (0x100000000000, .force 1 2 (.force 13 9 (.force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 37 7 (.force 21 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000048200 : Winning 29 0x1029 0x40000048200 :=
  nodePacked 60 1 false
    [(0xeeeeeaeeeeeb6cc6, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x10, .force 41 22 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 56 8 (.force 38 35 (.force 25 51 (.fork 26 11 27))))))))),
    (0x100, .force 41 22 (.force 44 28 (.force 40 20 (.force 32 36 (.force 35 38 (.force 34 33 (.fork 51 17 19))))))),
    (0x11011100100000, .force 41 22 (.force 4 8 (.force 44 28 (.force 38 35 (.force 21 55 (.fork 1 2 61)))))),
    (0x100100011000000, .force 4 8 (.force 7 6 (.force 22 41 (.force 52 37 (.fork 20 36 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000200440 : Winning 29 0x1029 0x40000200440 :=
  nodePacked 14 1 false
    [(0xfbfffbfffbdf0990, .force 13 15 (.fork 1 2 9))]
    [1, 2, 9, 13, 15, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40000200160,
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_2004004442),
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_2004000642),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40000200860,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40000208060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_42000200060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_20040000200060,
     True.intro⟩

public theorem win_1029_40000600004 : Winning 29 0x1029 0x40000600004 :=
  nodePacked 62 1 false
    [(0xbffffbffff0fec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x240, .force 15 10 (.force 14 13 (.force 46 30 (.force 63 29 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_214600000_1011000000040008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_214600000_1101000000040008,
     True.intro⟩

public theorem win_1029_40000800012 : Winning 29 0x1029 0x40000800012 :=
  nodePacked 60 2 false
    [(0xcdb7e0b7ed17ed84, .force 28 44 (.force 22 41 (.force 6 9 (.force 38 54 (.fork 25 19 51))))),
    (0x100010080240, .force 41 22 (.force 20 40 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56))))))),
    (0x22480b4802600000, .force 9 6 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000800042 : Winning 29 0x1029 0x40000800042 :=
  nodePacked 48 2 false
    [(0xefeeeaeeee6eee84, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x10111011110110, .force 18 33 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 15 10 (.force 56 60 (.force 11 7 (.fork 26 37 41))))))),
    (0x1000000000000000, .force 33 18 (.force 24 36 (.force 15 10 (.force 14 13 (.force 26 37 (.force 25 27 (.fork 38 50 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40004020400 : Winning 29 0x1029 0x40004020400 :=
  nodePacked 58 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xfbfffbfffbfd8990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_2001000020090001),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_81000020090001),
     True.intro⟩

public theorem win_1029_40004200400 : Winning 29 0x1029 0x40004200400 :=
  nodePacked 58 1 false
    [(0x88ef88ef08cee006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182600000_8001000000090001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_8001000000090001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_8021000000010001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_8401000000010001,
     True.intro⟩

public theorem win_1029_40008000012 : Winning 29 0x1029 0x40008000012 :=
  nodePacked 51 2 false
    [(0xe5b7e9b7f0b7ec84, .force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44))))),
    (0x800080240, .force 38 25 (.force 15 10 (.force 11 7 (.force 14 13 (.force 26 50 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))))))),
    (0x1a40124007400100, .force 6 9 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40008000042 : Winning 29 0x1029 0x40008000042 :=
  nodePacked 48 2 false
    [(0xeeeefaeee6eeee84, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x1110010011110110, .force 15 10 (.force 18 33 (.force 14 13 (.force 26 37 (.force 50 38 (.force 34 2 (.fork 51 17 49))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 56 60 (.force 15 10 (.force 11 7 (.fork 26 37 41))))))),
    (0x1000000000, .force 15 10 (.force 11 7 (.force 18 33 (.force 14 13 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40084000400 : Winning 29 0x1029 0x40084000400 :=
  nodePacked 58 1 false
    [(0x88ef88ef08ce8990, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [9, 6, 16, 21] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_401000020090001),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_401000020090001),
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_421000000010001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_8401000000010001,
     True.intro⟩

public theorem win_1029_40800000012 : Winning 29 0x1029 0x40800000012 :=
  nodePacked 60 2 false
    [(0xcdb7e0b7ed97ed84, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x2248194012280240, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))),
    (0x20000400000, .force 9 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40800000042 : Winning 29 0x1029 0x40800000042 :=
  nodePacked 37 2 false
    [(0xfbf0fb07f1ff0b94, .force 15 10 (.force 14 13 (.force 26 48 (.force 38 50 (.force 39 36 (.fork 51 25 27)))))),
    (0x40000000400c400, .force 4 8 (.force 21 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))),
    (0xf00d00a002000, .force 15 10 (.force 7 11 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40800008040 : Winning 29 0x1029 0x40800008040 :=
  nodePacked 25 1 false
    [(0x2002000002206, .force 4 8 (.force 38 51 (.force 21 55 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0xbff45990f9bd0990, .force 1 2 (.force 13 9 (.force 49 37 (.force 17 33 (.fork 51 34 38))))),
    (0x4000a20704424400, .force 4 8 (.force 38 51 (.force 21 55 (.force 37 53 (.force 13 49 (.fork 1 2 9)))))),
    (0x9004000000000, .force 1 2 (.force 13 9 (.force 37 49 (.force 21 53 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40800008200 : Winning 29 0x1029 0x40800008200 :=
  nodePacked 22 1 false
    [(0xe7ee7806f9af6006, .force 4 8 (.force 7 6 (.force 52 37 (.force 20 36 (.fork 60 40 41))))),
    (0x90, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 37 53 (.force 63 43 (.force 29 46 (.force 17 25 (.fork 33 45 49))))))))),
    (0x40, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 8 38)))))))),
    (0x100, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x800004002000c00, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 8)))))))),
    (0x1181b104100000, .force 41 60 (.force 1 2 (.force 4 8 (.force 6 7 (.force 21 61 (.fork 38 54 55)))))),
    (0x1000020000000000, .force 4 8 (.force 7 6 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
