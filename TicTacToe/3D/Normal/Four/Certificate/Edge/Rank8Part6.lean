module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200022c209_2000207002022 : Winning 25 0x200022c209 0x2000207002022 :=
  nodePacked 27 2 false
    [(0xfff5ff59f0dd1dd4, .fork 51 34 39),
    (0x8008400000000, .force 11 7 (.force 8 10 (.fork 12 4 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200022c209_200020e002022 : Winning 25 0x200022c209 0x200020e002022 :=
  nodePacked 24 2 false
    [(0x7ffc7bccf0dc0d94, .force 42 63 (.force 32 47 (.force 48 16 (.fork 12 6 36)))),
    (0x8001841100011040, .force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000249841_444023a0 : Winning 25 0x2000249841 0x444023a0 :=
  nodePacked 1 2 false
    [(0x2000000000c, .force 42 63 (.force 32 47 (.force 16 48 (.force 17 19 (.force 51 34 (.fork 25 29 38)))))),
    (0x9ffed9ddbb9b4410, .force 3 2 (.force 33 48 (.fork 41 45 61))),
    (0x6001240200000000, .force 2 3 (.force 34 50 (.force 51 17 (.force 39 27 (.fork 38 25 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000249841_100000445000b0 : Winning 25 0x2000249841 0x100000445000b0 :=
  nodePacked 36 1 false
    [(0x100020100220a, .force 38 39 (.force 25 51 (.force 29 17 (.fork 63 42 46)))),
    (0xffeeffcdba8b4504, .force 3 9 (.fork 48 24 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000249841_100010444000b0 : Winning 25 0x2000249841 0x100010444000b0 :=
  nodePacked 20 1 false
    [(0x7fee7bccbb8a6506, .force 42 63 (.force 32 47 (.force 48 16 (.fork 3 9 33)))),
    (0x8001840300010208, .force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401a19_200022801e0 : Winning 25 0x2000401a19 0x200022801e0 :=
  nodePacked 42 1 false
    [(0x4000000000000004, .force 32 47 (.force 48 16 (.force 18 33 (.fork 26 15 30)))),
    (0x9ffff9dfdd95e400, .fork 2 1 62),
    (0x2000000000000000, .force 1 2 (.force 32 47 (.force 48 16 (.force 18 33 (.fork 26 15 30)))))]
    [1, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2002409c11_8440040041e0,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2002409c11_c440040001e0,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2002409c11_8444040001e0,
     True.intro⟩

public theorem win_2000601889_1002400400c042 : Winning 25 0x2000601889 0x1002400400c042 :=
  nodePacked 50 2 false
    [(0x81000900010, .force 42 63 (.force 2 62 (.force 18 34 (.force 48 33 (.fork 32 16 47))))),
    (0x7febe187fb0f2320, .force 23 20 (.fork 63 42 43)),
    (0x8000040000000000, .force 20 23 (.force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32))))))]
    [2, 10, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000802684009_c024014040006,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000802684009_c024414040002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000802684009_c024014040802,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000802684009_10c024014040002,
     True.intro⟩

public theorem win_2000601889_10024804008042 : Winning 25 0x2000601889 0x10024804008042 :=
  nodePacked 44 2 false
    [(0xefebec97eb0f2734, .force 20 23 (.fork 60 28 40)),
    (0x900000, .force 42 63 (.force 28 60 (.force 25 19 (.fork 8 4 59)))),
    (0x1000010010000000, .force 23 20 (.fork 63 42 43))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802207009_2124004008a10,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802207009_102124004008210,
     True.intro⟩

public theorem win_2000601889_10124004008042 : Winning 25 0x2000601889 0x10124004008042 :=
  nodePacked 35 2 false
    [(0x7febe187fb0f2724, .force 23 20 (.fork 63 42 43)),
    (0x81000900010, .force 19 51 (.force 25 28 (.force 29 17 (.fork 63 42 46)))),
    (0x8000040000000000, .force 5 53 (.force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2800601889_1012400400c042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2800601889_14124004008042,
     True.intro⟩

public theorem win_2000601889_14024004008042 : Winning 25 0x2000601889 0x14024004008042 :=
  nodePacked 14 2 false
    [(0xeeeacc86aa0e2624, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))),
    (0x1050100110, .force 53 5 (.force 63 42 (.force 43 23 (.force 58 48 (.force 59 27 (.force 51 55 (.force 57 56 (.force 60 54 (.fork 61 49 62))))))))),
    (0x1101210101810000, .force 8 4 (.force 10 9 (.force 42 63 (.force 25 59 (.force 17 29 (.force 19 28 (.fork 51 34 35)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000605889_14024804008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000605889_14124004008042,
     True.intro⟩

public theorem win_2000602854_172b : Winning 25 0x2000602854 0x172b :=
  nodePacked 15 7 false
    [(0xff3fff9fff9f4080, .fork 38 54 55),
    (0xc0004000000000, .force 52 7 (.fork 20 23 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000603224_102002000210000b : Winning 25 0x2000603224 0x102002000210000b :=
  nodePacked 40 4 false
    [(0x102000000004d0, .force 42 62 (.force 32 47 (.force 15 14 (.force 48 26 (.fork 36 24 44))))),
    (0xefcfdcdfbd8f0100, .force 14 15 (.force 6 10 (.fork 7 4 52))),
    (0x4000c800, .force 42 62 (.force 32 47 (.force 7 52 (.force 4 6 (.force 36 44 (.fork 38 39 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000603228_20024002008043 : Winning 25 0x2000603228 0x20024002008043 :=
  nodePacked 60 2 false
    [(0xfdf8097dd0f4d94, .force 23 20 (.force 63 43 (.force 61 62 (.fork 29 45 46)))),
    (0x800000, .force 52 7 (.force 48 56 (.force 24 36 (.force 18 33 (.force 26 30 (.force 16 31 (.fork 28 20 44))))))),
    (0xe0006d0820000000, .force 44 28 (.force 20 23 (.force 52 7 (.force 36 4 (.fork 48 24 56)))))]
    [20, 44] (by decide +kernel)
    ⟨transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_100020622800a_a022028440001,
     transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_100020622800a_a022020440081,
     True.intro⟩

public theorem win_2000603228_20024002108042 : Winning 25 0x2000603228 0x20024002108042 :=
  nodePacked 48 0 false
    [(0x6ece4086bc8e4c04, .force 24 36 (.force 52 7 (.force 56 60 (.force 8 40 (.force 0 4 (.force 32 16 (.fork 42 47 63))))))),
    (0x110091001000190, .force 18 33 (.force 26 30 (.force 16 31 (.force 0 32 (.force 17 19 (.force 34 51 (.force 2 50 (.fork 42 62 63)))))))),
    (0x10000, .force 24 36 (.force 52 7 (.force 56 60 (.force 8 40 (.force 0 4 (.force 10 11 (.force 42 63 (.force 26 58 (.fork 18 30 33))))))))),
    (0x240000000000, .force 52 7 (.force 18 33 (.force 26 30 (.force 60 56 (.force 16 31 (.force 32 0 (.force 36 24 (.fork 44 28 40)))))))),
    (0x800000000000, .force 52 7 (.force 24 36 (.force 56 60 (.force 8 40 (.force 0 4 (.force 32 16 (.force 33 18 (.force 11 10 (.force 63 42 (.force 43 23 (.force 46 29 (.force 35 34 (.force 59 27 (.fork 51 19 55))))))))))))))]
    [0, 30, 32, 35, 44, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_20024002108043,
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_10020022e3008_a028224410020),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_20024102108042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_20024802108042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_20124002108042,
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_10020022e3008_a020224418020),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_8020024002108042,
     True.intro⟩

public theorem win_2000603228_20024002808042 : Winning 25 0x2000603228 0x20024002808042 :=
  nodePacked 48 0 false
    [(0x100000011, .force 18 33 (.force 24 36 (.force 52 7 (.force 26 30 (.force 60 56 (.force 16 31 (.fork 28 20 44))))))),
    (0xee4eec06e00f4504, .force 36 24 (.force 52 7 (.force 20 4 (.force 60 56 (.force 40 0 (.fork 44 28 32)))))),
    (0x190019001100080, .force 18 33 (.force 26 30 (.force 16 31 (.force 0 32 (.force 8 4 (.force 10 11 (.fork 42 58 63))))))),
    (0x1000000000000800, .force 36 24 (.force 52 7 (.force 4 20 (.force 0 8 (.force 42 63 (.fork 32 16 47)))))),
    (0x1c000000, .force 24 36 (.force 52 7 (.force 56 60 (.force 8 40 (.force 0 4 (.force 32 16 (.fork 42 47 63)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_20024802808042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_20124002808042,
     True.intro⟩

public theorem win_2000603228_20024802008042 : Winning 25 0x2000603228 0x20024802008042 :=
  nodePacked 44 0 false
    [(0xee4eed07ec0f4d05, .force 52 7 (.force 20 23 (.force 36 4 (.force 60 28 (.fork 48 24 56))))),
    (0x191001011000090, .force 23 20 (.force 63 43 (.force 46 29 (.force 42 0 (.fork 47 32 45))))),
    (0x8000800000, .force 52 7 (.force 60 28 (.force 48 56 (.force 36 24 (.force 40 32 (.fork 20 0 4)))))),
    (0x1000000000000000, .force 20 23 (.force 52 7 (.force 36 4 (.force 32 40 (.force 42 47 (.force 48 24 (.fork 0 16 63)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28022010e8_20124000428210,
     True.intro⟩

public theorem win_2000603228_20124002008042 : Winning 25 0x2000603228 0x20124002008042 :=
  nodePacked 35 0 false
    [(0x7b0e65077d0f4d05, .force 7 52 (.force 23 20 (.force 43 63 (.fork 39 47 55)))),
    (0x4d1009080000090, .force 23 20 (.force 63 43 (.force 29 46 (.force 42 0 (.force 62 2 (.fork 61 45 60)))))),
    (0x8000880000000000, .force 19 51 (.force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 17 31))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2800603228_20124002108042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2800603228_20124002808042,
     True.intro⟩

public theorem win_2000603228_1020024002008042 : Winning 25 0x2000603228 0x1020024002008042 :=
  nodePacked 48 0 false
    [(0xef4ecd07bc0f4d05, .force 20 23 (.force 52 7 (.fork 36 4 24))),
    (0x10001001000090, .force 18 33 (.force 23 20 (.force 63 43 (.force 29 46 (.force 26 30 (.force 45 61 (.force 16 31 (.fork 0 32 42)))))))),
    (0x80008000800000, .force 52 7 (.force 36 24 (.force 4 20 (.force 0 8 (.force 42 63 (.fork 32 16 47))))))]
    [20, 30, 35, 44, 45] (by decide +kernel)
    ⟨moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_10020022e3008_a020224418020),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_1020024042008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_1020024802008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_1020124002008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002000603228_1020224002008042,
     True.intro⟩

public theorem win_200060b201_100002000200440e : Winning 25 0x200060b201 0x100002000200440e :=
  nodePacked 6 4 false
    [(0x200000000001b0, .force 38 54 (.force 36 39 (.fork 48 24 26))),
    (0xefdffddffd9f0800, .force 5 53 (.fork 4 7 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_200060b204_100002000210400b : Winning 25 0x200060b204 0x100002000210400b :=
  nodePacked 40 4 false
    [(0xffe0886b88f0df0, .force 42 62 (.force 32 47 (.force 36 44 (.fork 48 24 26)))),
    (0x8000804001000000, .force 26 48 (.force 18 30 (.force 52 7 (.force 53 5 (.force 50 34 (.force 54 55 (.fork 62 42 58))))))),
    (0x1000004000000, .force 52 7 (.force 53 5 (.force 54 55 (.force 42 62 (.force 32 47 (.force 36 44 (.fork 38 6 39))))))),
    (0x2000701840000000, .force 48 26 (.force 53 5 (.force 63 58 (.force 47 31 (.fork 42 32 62))))),
    (0x100000000, .force 42 62 (.force 48 26 (.force 53 5 (.force 63 58 (.force 46 29 (.force 38 34 (.fork 36 24 39))))))),
    (0x4000000000000000, .force 48 26 (.force 53 5 (.force 63 58 (.force 46 29 (.force 47 31 (.force 44 45 (.fork 32 36 42)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24022081c8_8044000421811,
     True.intro⟩

public theorem win_200060d801_441040024c0 : Winning 25 0x200060d801 0x441040024c0 :=
  nodePacked 58 1 false
    [(0xeb5f8008bb0f0316, .force 5 53 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x10803a8240000008, .force 53 5 (.force 4 8 (.force 48 63 (.force 36 24 (.fork 20 23 52))))),
    (0x20000000000020, .force 4 8 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x11000900000, .force 4 8 (.force 53 5 (.force 63 48 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1026018001101_404150007000010,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1026018001101_4150007000410,
     True.intro⟩

public theorem win_200060d801_445040020c0 : Winning 25 0x200060d801 0x445040020c0 :=
  nodePacked 46 1 false
    [(0xfbdfbb90fb9f031e, .fork 5 10 53),
    (0x20000000000020, .force 4 8 (.force 30 62 (.force 20 23 (.fork 60 40 45)))),
    (0x400000000000000, .force 10 5 (.force 4 8 (.force 30 62 (.force 60 45 (.fork 20 23 40)))))]
    [10, 33, 35] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_600024810d_400c4400452,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_600024810d_400e4400052,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_600024810d_400d4400052,
     True.intro⟩

public theorem win_200060d801_450040024c0 : Winning 25 0x200060d801 0x450040024c0 :=
  nodePacked 58 1 false
    [(0xeb5f8008bb0f0316, .force 5 53 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x80000900008, .force 53 5 (.force 4 8 (.force 63 48 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))),
    (0x20000000000020, .force 4 8 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x1080338340000000, .force 4 8 (.force 53 5 (.force 63 48 (.force 31 47 (.force 23 20 (.force 27 19 (.fork 43 3 59)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1026018001101_400150407000010,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1026018001101_150407000410,
     True.intro⟩

public theorem win_200060d801_454040020c0 : Winning 25 0x200060d801 0x454040020c0 :=
  nodePacked 46 1 false
    [(0xfbdfbb8bfb9f031e, .fork 5 10 53),
    (0x20000000000020, .force 4 8 (.force 30 62 (.force 20 23 (.fork 60 40 45)))),
    (0x400000000000000, .force 10 5 (.force 4 8 (.force 30 62 (.force 20 23 (.fork 60 40 45)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_600024810d_40044c00452,
     True.intro⟩

public theorem win_200060d801_4441040020c0 : Winning 25 0x200060d801 0x4441040020c0 :=
  nodePacked 34 1 false
    [(0xfbdfbb9afb9f031e, .fork 5 10 53),
    (0x20000000000020, .force 4 8 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x400000000000000, .force 10 5 (.force 4 8 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240060d801_4441040024c0,
     True.intro⟩

public theorem win_200060d801_4450040020c0 : Winning 25 0x200060d801 0x4450040020c0 :=
  nodePacked 34 1 false
    [(0xfbdfbb8bfb9f031e, .fork 5 10 53),
    (0x20000000000020, .force 4 8 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x400000000000000, .force 10 5 (.force 4 8 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240060d801_4450040024c0,
     True.intro⟩

public theorem win_2000619408_8021840100000201 : Winning 25 0x2000619408 0x8021840100000201 :=
  nodePacked 58 1 false
    [(0x7bce7bdeff9e6176, .fork 7 11 52),
    (0x10000000000880, .force 20 23 (.force 28 24 (.fork 60 41 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000622824_2000002200808b : Winning 25 0x2000622824 0x2000002200808b :=
  nodePacked 38 4 false
    [(0xbf0bbb9bd0991310, .force 6 54 (.force 14 10 (.force 50 26 (.force 42 62 (.fork 34 18 46))))),
    (0xd4000004044440, .force 20 23 (.force 39 36 (.force 42 62 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 35 41 43))))))),
    (0x440409000000, .force 6 54 (.force 14 10 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x4000000000000000, .force 6 54 (.force 14 10 (.force 36 39 (.force 50 26 (.force 34 18 (.force 42 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000622824_2200002000808b : Winning 25 0x2000622824 0x2200002000808b :=
  nodePacked 38 4 false
    [(0x1998fb9b9b990510, .force 54 6 (.force 62 42 (.force 50 58 (.force 26 14 (.fork 18 30 34))))),
    (0x445000044044040, .force 36 39 (.force 42 62 (.force 32 47 (.force 44 40 (.force 35 41 (.fork 34 33 46)))))),
    (0x8000040400001200, .force 6 54 (.force 14 10 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x4000000000000000, .force 6 54 (.force 14 10 (.force 36 39 (.force 50 26 (.force 34 18 (.force 42 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))))))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000622824_22200002000808b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000622824_202200002000808b,
     True.intro⟩

public theorem win_2000622824_22000002000808b : Winning 25 0x2000622824 0x22000002000808b :=
  nodePacked 38 4 false
    [(0x8901df9f0b901310, .force 6 54 (.force 14 10 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x4dc0000940c4440, .force 20 23 (.force 39 36 (.force 42 62 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 35 41 43))))))),
    (0x3000200000010000, .force 49 25 (.force 4 55 (.force 54 6 (.force 62 42 (.force 50 58 (.force 18 34 (.fork 26 14 30))))))),
    (0x4000000040000000, .force 6 54 (.force 14 10 (.force 20 23 (.force 50 26 (.force 18 34 (.force 19 16 (.fork 25 28 49)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000622824_22200002000808b,
     True.intro⟩

public theorem win_2000622824_202000002000808b : Winning 25 0x2000622824 0x202000002000808b :=
  nodePacked 38 4 false
    [(0x8909df9f0b901310, .force 6 54 (.force 14 10 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x4d40000940c4440, .force 20 23 (.force 39 36 (.force 42 62 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 35 41 43))))))),
    (0x1200200000010000, .force 49 25 (.force 4 55 (.force 54 6 (.force 62 42 (.force 50 58 (.force 18 34 (.fork 26 14 30))))))),
    (0x4000000040000000, .force 6 54 (.force 14 10 (.force 20 23 (.force 50 26 (.force 18 34 (.force 19 16 (.fork 25 28 49)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000622824_202200002000808b,
     True.intro⟩

public theorem win_200062900a_8020402002281 : Winning 25 0x200062900a 0x8020402002281 :=
  nodePacked 57 2 false
    [(0xddd5fdd9fd9d4d04, .force 53 5 (.fork 49 33 61)),
    (0x2022000200000070, .force 23 20 (.force 63 43 (.force 31 47 (.fork 26 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200062a044_2000123b : Winning 25 0x200062a044 0x2000123b :=
  nodePacked 8 7 false
    [(0x37fdbbdfdd9d4c80, .force 25 49 (.fork 42 59 62)),
    (0x4802040002000000, .force 14 10 (.force 38 54 (.fork 26 48 50)))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a144_40002000123b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a144_800000002000123b,
     True.intro⟩

public theorem win_200062a044_2000132b : Winning 25 0x200062a044 0x2000132b :=
  nodePacked 4 7 false
    [(0x7f3fbf9fdf9d4080, .fork 38 54 55),
    (0xc0004000000800, .force 10 14 (.force 20 23 (.fork 52 7 36)))]
    [10, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a054_2000172b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a054_40002000132b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a054_800000002000132b,
     True.intro⟩

public theorem win_200062a044_40002000122b : Winning 25 0x200062a044 0x40002000122b :=
  nodePacked 63 4 false
    [(0x3fff3bde0f9d4c80, .force 47 31 (.fork 42 32 62)),
    (0x40008401d0000000, .force 38 54 (.force 14 10 (.fork 26 48 50)))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1080c408109_8000e0012080a00,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1080c408109_a000e0012080800,
     True.intro⟩

public theorem win_200062a044_800000002000122b : Winning 25 0x200062a044 0x800000002000122b :=
  nodePacked 46 4 false
    [(0x3fffb3df9f1d0880, .force 62 42 (.fork 14 10 30)),
    (0x40000c0040004400, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 54))))]
    [4, 8, 23] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1081c008109_8000e0002480a00,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1081c008109_a000e0002480800,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1081c008109_8000e0002480804,
     True.intro⟩

public theorem win_2000648281_10000040101078 : Winning 25 0x2000648281 0x10000040101078 :=
  nodePacked 36 1 false
    [(0x7fee7bcf3b8a6d06, .force 63 42 (.force 31 47 (.fork 26 16 48))),
    (0x1800084010000, .force 39 38 (.force 51 27 (.force 63 42 (.fork 55 23 59)))),
    (0x8000040000000000, .force 48 26 (.force 16 32 (.force 17 19 (.force 51 34 (.fork 39 27 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20006a1044_804440000001b : Winning 25 0x20006a1044 0x804440000001b :=
  nodePacked 46 5 false
    [(0x7ff7bb9bdd95efa0, .fork 29 25 63),
    (0x8000000022000000, .force 14 10 (.force 30 62 (.fork 18 16 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a08149_8004c4000000b0 : Winning 25 0x2000a08149 0x8004c4000000b0 :=
  nodePacked 46 1 false
    [(0x8000080020003202, .force 22 20 (.force 41 60 (.force 33 45 (.fork 48 18 26)))),
    (0x7f7fb31bdf5f4c04, .force 12 9 (.fork 63 29 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a08149_8044c0000000b0 : Winning 25 0x2000a08149 0x8044c0000000b0 :=
  nodePacked 34 1 false
    [(0x7f7e331b7b5e7e06, .force 26 48 (.force 31 16 (.fork 63 43 47))),
    (0x8001880084010000, .force 1 2 (.force 41 61 (.fork 22 20 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001438011_ae280020 : Winning 25 0x2001438011 0xae280020 :=
  nodePacked 23 1 false
    [(0xfffeffce00146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001140001100, .force 28 20 (.force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c38011_be280020,
     True.intro⟩

public theorem win_2001438011_be200020 : Winning 25 0x2001438011 0xbe200020 :=
  nodePacked 30 1 false
    [(0xfffeffce00146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100801100, .force 19 18 (.force 7 52 (.force 3 11 (.fork 60 41 45))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a158003_d4e80020,
     True.intro⟩

public theorem win_2001489009_800d00e004000 : Winning 25 0x2001489009 0x800d00e004000 :=
  nodePacked 50 1 false
    [(0xffe3ff0ff0b72776, .fork 7 11 52),
    (0x10000000000880, .force 5 10 (.force 21 53 (.force 2 1 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001498011_8ea20020 : Winning 25 0x2001498011 0x8ea20020 :=
  nodePacked 29 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 3 11 (.force 20 28 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c18011_8e2a0020 : Winning 25 0x2001c18011 0x8e2a0020 :=
  nodePacked 29 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 3 11 (.force 20 28 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c18011_ae280020 : Winning 25 0x2001c18011 0xae280020 :=
  nodePacked 17 1 false
    [(0xfffeffce00146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001140001100, .force 28 20 (.force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c38011_be280020,
     True.intro⟩

public theorem win_2001c3a000_be280000 : Winning 25 0x2001c3a000 0xbe280000 :=
  nodePacked 30 0 false
    [(0xefefdddf00145777, .force 7 52 (.force 60 45 (.fork 3 11 41))),
    (0x1000220000000808, .force 12 14 (.force 7 52 (.force 39 55 (.fork 36 38 48)))),
    (0x10000000000080, .force 14 12 (.force 60 45 (.force 62 46 (.force 63 61 (.fork 3 41 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c89008_800d00e004000 : Winning 25 0x2001c89008 0x800d00e004000 :=
  nodePacked 50 0 false
    [(0xffe3ff0ff0372777, .fork 7 11 52),
    (0x10000000000880, .force 20 21 (.force 16 28 (.force 41 60 (.force 33 45 (.fork 18 17 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002081c09_108070004000220 : Winning 25 0x2002081c09 0x108070004000220 :=
  nodePacked 43 1 false
    [(0xfef0f0dff8f70056, .force 13 49 (.fork 15 7 14)),
    (0x700000000e080, .force 1 2 (.force 23 63 (.fork 27 31 59))),
    (0x1000000, .force 8 4 (.force 22 28 (.fork 7 15 52)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2100429203_2001020022202060,
     True.intro⟩

public theorem win_2002081c09_1080e0004000220 : Winning 25 0x2002081c09 0x1080e0004000220 :=
  nodePacked 40 1 false
    [(0xfef0f0dff9f70156, .force 13 49 (.fork 15 7 14)),
    (0x700000000e080, .force 1 2 (.force 60 20 (.fork 28 22 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002198003_8ce40020 : Winning 25 0x2002198003 0x8ce40020 :=
  nodePacked 30 2 false
    [(0xefffdedf31027fdc, .fork 60 40 45),
    (0x1000210000000000, .force 13 49 (.force 12 14 (.force 24 28 (.fork 48 32 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002281e00_8000020084008121 : Winning 25 0x2002281e00 0x8000020084008121 :=
  nodePacked 47 1 false
    [(0x7ff77d9779d76006, .force 3 6 (.fork 51 35 38)),
    (0x48, .force 13 49 (.force 29 17 (.force 45 61 (.force 44 46 (.fork 28 22 60))))),
    (0x8004800000090, .force 42 32 (.force 22 28 (.force 6 3 (.fork 2 14 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002281e00_8000820004008121 : Winning 25 0x2002281e00 0x8000820004008121 :=
  nodePacked 31 1 false
    [(0x7fff7ddf610760de, .force 22 28 (.fork 23 20 27)),
    (0x18d00000, .force 3 6 (.fork 51 35 38))]
    [] (by decide +kernel)
    True.intro

public theorem win_200241208a_120200a4200800 : Winning 25 0x200241208a 0x120200a4200800 :=
  nodePacked 56 0 false
    [(0xfe61ed9709968505, .force 9 5 (.force 12 6 (.force 51 38 (.fork 19 28 35)))),
    (0x8c104840005270, .force 28 19 (.force 2 0 (.force 42 62 (.force 8 59 (.fork 24 20 40))))),
    (0x80000, .force 9 5 (.force 0 2 (.force 48 32 (.force 12 6 (.force 36 24 (.fork 38 39 51))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1002240101228_1000210001048141,
     True.intro⟩

public theorem win_200241208a_120200b4200000 : Winning 25 0x200241208a 0x120200b4200000 :=
  nodePacked 30 0 false
    [(0xfeedfddf099e0515, .force 9 5 (.force 12 6 (.fork 15 11 14))),
    (0x220, .force 0 2 (.force 32 48 (.force 42 47 (.force 8 59 (.force 12 4 (.fork 15 11 14)))))),
    (0x5040, .force 0 2 (.force 5 9 (.fork 15 10 11))),
    (0x8000, .force 5 9 (.force 2 0 (.force 6 4 (.force 14 10 (.fork 62 42 46))))),
    (0x100000000000000, .force 11 15 (.force 0 2 (.force 9 5 (.force 8 10 (.fork 12 4 6)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a413090_12004084a84000,
     True.intro⟩

public theorem win_2002600a11_10000200400080e8 : Winning 25 0x2002600a11 0x10000200400080e8 :=
  nodePacked 45 1 false
    [(0xefffdddfbd9f6006, .fork 8 10 12),
    (0x1500, .force 13 49 (.fork 29 17 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a11_10002200000080e8 : Winning 25 0x2002600a11 0x10002200000080e8 :=
  nodePacked 30 1 false
    [(0xefffdddfbd9f6006, .fork 8 10 12),
    (0x1500, .force 29 17 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a41_10000200400080b8 : Winning 25 0x2002600a41 0x10000200400080b8 :=
  nodePacked 45 1 false
    [(0xcffddddf9d9d5506, .force 13 49 (.fork 29 17 61)),
    (0x2002000020022000, .force 8 10 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a41_10002200000080b8 : Winning 25 0x2002600a41 0x10002200000080b8 :=
  nodePacked 30 1 false
    [(0x67ffd9dfbd9f7006, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 29 17 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601841_401000a0aa : Winning 25 0x2002601841 0x401000a0aa :=
  nodePacked 9 2 false
    [(0xffffff9fed9f4004, .fork 8 4 10),
    (0x510, .force 63 42 (.fork 29 17 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601841_401000a2a8 : Winning 25 0x2002601841 0x401000a2a8 :=
  nodePacked 1 2 false
    [(0x77fffb9fed9f4404, .force 8 4 (.fork 42 59 63)),
    (0x8800040000000110, .force 17 29 (.force 33 49 (.fork 41 45 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601c40_401000a08d : Winning 25 0x2002601c40 0x401000a08d :=
  nodePacked 1 4 false
    [(0xddfffd9fed9f4030, .force 9 8 (.fork 41 57 61)),
    (0x200000000000300, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x2000020000000000, .force 8 9 (.force 20 23 (.force 29 17 (.force 42 59 (.force 53 5 (.force 58 26 (.fork 63 46 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608064_2000400400408b : Winning 25 0x2002608064 0x2000400400408b :=
  nodePacked 50 4 false
    [(0xffdbbb9bc9903f10, .force 19 28 (.force 18 34 (.fork 17 16 29))),
    (0x10000, .force 19 28 (.force 42 62 (.force 49 13 (.force 47 32 (.force 48 51 (.force 31 63 (.fork 23 20 27))))))),
    (0x4300e0000, .force 23 20 (.force 42 62 (.force 47 32 (.force 59 8 (.force 63 31 (.force 51 55 (.fork 49 13 48))))))),
    (0x440000000000, .force 19 28 (.force 17 29 (.fork 18 16 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002609280_10d0004000000070 : Winning 25 0x2002609280 0x10d0004000000070 :=
  nodePacked 53 0 false
    [(0xec04ff9ffd0f0d0f, .force 20 23 (.fork 13 14 49)),
    (0x102000000002000, .force 48 26 (.force 29 17 (.fork 63 46 58))),
    (0x8000000804000, .force 57 41 (.fork 49 13 61))]
    [20, 48, 57] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_5004e11001_db188000,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_5004e11001_800000009b188000,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_5004e11001_809b188000,
     True.intro⟩

end TicTacToe.Qubic
