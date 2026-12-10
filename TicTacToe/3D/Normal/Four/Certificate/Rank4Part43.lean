module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200209_8021000000000020 : Winning 29 0x200209 0x8021000000000020 :=
  nodePacked 58 1 false
    [(0x406, .force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 19 (.force 33 32 (.force 42 46 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))))),
    (0x2ada000002000110, .force 2 1 (.force 6 12 (.force 10 14 (.force 42 26 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))),
    (0x4000005040, .force 1 2 (.force 41 61 (.force 57 25 (.force 56 59 (.force 26 11 (.force 60 22 (.force 40 20 (.fork 42 10 43)))))))),
    (0x104fdbffddfa880, .force 1 2 (.force 12 6 (.force 4 8 (.force 41 61 (.force 38 55 (.fork 25 51 57)))))),
    (0x5000020000000000, .force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 26 10 (.force 2 1 (.fork 50 14 18)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8200004000000020 : Winning 29 0x200209 0x8200004000000020 :=
  nodePacked 22 1 false
    [(0x3000020000000006, .force 12 6 (.force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.force 16 32 (.force 18 33 (.fork 26 30 31)))))))),
    (0x4dfffdbfff9ffdd0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200403_400040044 : Winning 29 0x200403 0x400040044 :=
  nodePacked 50 3 false
    [(0x7bfafbda7bda7b08, .force 42 63 (.force 15 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8401040184010090, .force 61 41 (.force 5 15 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0x2000008020, .force 42 63 (.force 41 61 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200403_400040004004 : Winning 29 0x200403 0x400040004004 :=
  nodePacked 62 3 false
    [(0xfffb9ffbfdfbbf8, .force 61 41 (.fork 63 42 60)),
    (0x3000020000000000, .force 15 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x8000040000000000, .force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200403_4000000040044 : Winning 29 0x200403 0x4000000040044 :=
  nodePacked 34 3 false
    [(0x7773bbbbddd9eaa8, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0x888404022021110, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))),
    (0x8000040000000000, .force 41 61 (.force 17 51 (.force 5 15 (.force 37 53 (.fork 33 45 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200403_4000400000044 : Winning 29 0x200403 0x4000400000044 :=
  nodePacked 18 3 false
    [(0x3bbafbda7bda7b08, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xc441040184010090, .force 61 41 (.force 5 15 (.force 13 9 (.force 29 45 (.force 37 53 (.fork 25 17 49)))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 22 30 (.force 20 23 (.fork 40 43 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200403_4000400000004004 : Winning 29 0x200403 0x4000400000004004 :=
  nodePacked 30 3 false
    [(0xfff00ff9fcf2bd8, .force 42 63 (.force 15 5 (.force 60 45 (.force 40 20 (.fork 41 43 61))))),
    (0x200000008020, .force 42 63 (.force 26 58 (.force 22 18 (.force 20 23 (.force 60 40 (.fork 41 3 61)))))),
    (0x9000990020101000, .force 5 15 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x2000020000000000, .force 15 5 (.force 42 63 (.force 60 45 (.force 20 40 (.force 26 58 (.fork 22 18 23))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400288_100030000000900,
     True.intro⟩

public theorem win_200409_1000002022 : Winning 29 0x200409 0x1000002022 :=
  nodePacked 9 2 false
    [(0xffffffefffdfc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 15 37 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_2000000070 : Winning 29 0x200409 0x2000000070 :=
  nodePacked 7 1 false
    [(0x5000200200502206, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0x2fffd8ddff0fd900, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x30000800000, .force 2 1 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 22 62 (.fork 18 30 33))))))),
    (0x8000040000000000, .force 1 2 (.force 11 15 (.force 9 8 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.fork 22 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_20000000b0 : Winning 29 0x200409 0x20000000b0 :=
  nodePacked 6 1 false
    [(0x4006, .force 9 12 (.force 11 8 (.force 42 63 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22))))))),
    (0xffefffdfff9fbb00, .fork 2 1 14)]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200449_20004000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200449_100020000000b0,
     True.intro⟩

public theorem win_200409_2000002022 : Winning 29 0x200409 0x2000002022 :=
  nodePacked 9 2 false
    [(0xfffdffdffddfc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 22 30 (.force 2 62 (.fork 34 50 51)))))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609_2002002022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609_2002000002022,
     True.intro⟩

public theorem win_200409_2000008014 : Winning 29 0x200409 0x2000008014 :=
  nodePacked 22 1 false
    [(0xeffefcdffb0f7be2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 42 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))),
    (0x1000030000000000, .force 63 42 (.fork 23 20 43))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_4002001082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_8004000001082,
     True.intro⟩

public theorem win_200409_2000010022 : Winning 29 0x200409 0x2000010022 :=
  nodePacked 9 2 false
    [(0xffffffdfffdee084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 19 28 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_2000010024 : Winning 29 0x200409 0x2000010024 :=
  nodePacked 22 1 false
    [(0xeffffcdfff0efbd2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 42 63 (.force 26 58 (.force 41 60 (.force 11 56 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_20004000a0 : Winning 29 0x200409 0x20004000a0 :=
  nodePacked 52 1 false
    [(0x20000000006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 60 56 (.force 20 40 (.force 24 28 (.fork 36 4 12)))))))),
    (0xacef0dffb8ff300, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 56 48 (.fork 26 11 58))))))),
    (0x7100090000100800, .force 2 1 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))),
    (0x420000004000000, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 48 56 (.force 32 16 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 12 8 28)))))))))))]
    [4, 6, 42, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280400009_42d0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280400009_4270000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_28040000b_20004250004),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280400009_4258000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_280400009_1000000004250000,
     True.intro⟩

public theorem win_200409_2002002020 : Winning 29 0x200409 0x2002002020 :=
  nodePacked 49 1 false
    [(0x30002a0020d00004, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 51 50 (.force 19 35 (.fork 18 17 33))))))),
    (0xffdd1dfdd0fdbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc000040000000000, .force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 50 48 (.force 41 61 (.force 38 44 (.force 4 55 (.force 8 12 (.force 11 9 (.fork 26 14 56)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200404009_4004004040004,
     True.intro⟩

public theorem win_200409_2040000024 : Winning 29 0x200409 0x2040000024 :=
  nodePacked 12 1 false
    [(0xffffffdfbfdfe002, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_7000000020 : Winning 29 0x200409 0x7000000020 :=
  nodePacked 39 1 false
    [(0x7000010000500006, .force 63 42 (.force 43 23 (.force 47 35 (.force 15 31 (.force 27 51 (.fork 11 7 59)))))),
    (0xffff00fff8ffbd0, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x8000060000000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 15 7 (.force 51 27 (.force 35 19 (.force 34 17 (.force 33 32 (.force 47 43 (.fork 18 48 50))))))))))),
    (0x80000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_b000000020 : Winning 29 0x200409 0xb000000020 :=
  nodePacked 38 1 false
    [(0x6246, .force 4 55 (.force 42 63 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x3fbffb0fff9f9990, .force 2 1 (.force 6 14 (.force 22 54 (.fork 42 62 63)))),
    (0xc040040000400000, .force 2 1 (.force 6 14 (.force 4 55 (.fork 12 8 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_e000000020 : Winning 29 0x200409 0xe000000020 :=
  nodePacked 36 1 false
    [(0x70000a0000d00006, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 12 24 (.force 8 4 (.fork 9 6 11))))))),
    (0xffff10fff0ffbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 4 52 (.force 12 8 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 4 (.force 48 56 (.force 24 12 (.fork 16 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_41000002020 : Winning 29 0x200409 0x41000002020 :=
  nodePacked 12 1 false
    [(0xfffffbefffdfc006, .force 9 6 (.fork 8 4 11)),
    (0x110, .force 1 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xac0, .force 1 2 (.force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_42000000014 : Winning 29 0x200409 0x42000000014 :=
  nodePacked 22 1 false
    [(0xefff78deff0ffbe2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 5 15 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))))),
    (0x1000030000000000, .force 23 20 (.force 43 63 (.force 15 5 (.force 7 11 (.force 39 55 (.force 51 27 (.fork 35 19 47)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_24800000082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_124000000082,
     True.intro⟩

public theorem win_200409_42000000030 : Winning 29 0x200409 0x42000000030 :=
  nodePacked 6 1 false
    [(0xffff7bdeffdfbb80, .fork 2 1 14),
    (0x4000, .force 1 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))]
    [1, 2, 32, 47] (by decide +kernel)
    ⟨moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200649_42000001032),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200449_42000000034,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200449_42100000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200449_842000000030,
     True.intro⟩

public theorem win_200409_42000000820 : Winning 29 0x200409 0x42000000820 :=
  nodePacked 12 1 false
    [(0x6246, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0xffff7bdeffdf8190, .force 2 1 (.fork 6 9 14))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_42100000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_842000000820,
     True.intro⟩

public theorem win_200409_42000002020 : Winning 29 0x200409 0x42000002020 :=
  nodePacked 8 1 false
    [(0xfffd7bdefddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1050, .force 1 2 (.force 41 61 (.force 11 9 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))),
    (0xa00, .force 1 2 (.force 12 4 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))))]
    [25, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_42002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_42100002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_842000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_2042000002020,
     True.intro⟩

public theorem win_200409_42000004020 : Winning 29 0x200409 0x42000004020 :=
  nodePacked 12 1 false
    [(0xffff7bdeffdfa006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_42100000820,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_842000000820,
     True.intro⟩

public theorem win_200409_42000010020 : Winning 29 0x200409 0x42000010020 :=
  nodePacked 12 1 false
    [(0x8cef08ce8ccee006, .force 8 4 (.fork 9 6 11)),
    (0x7310731073100990, .force 2 1 (.fork 6 9 14)),
    (0x40, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x200, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 25 19))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_42100010020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_842000010020,
     True.intro⟩

public theorem win_200409_42000100020 : Winning 29 0x200409 0x42000100020 :=
  nodePacked 12 1 false
    [(0xffff7bdeffcfe006, .force 9 6 (.fork 8 4 11)),
    (0x990, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_42100020020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_842000020020,
     True.intro⟩

public theorem win_200409_42000800020 : Winning 29 0x200409 0x42000800020 :=
  nodePacked 12 1 false
    [(0xffff7bdeff5fe006, .force 8 4 (.fork 9 6 11)),
    (0x990, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_42100800020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_842000800020,
     True.intro⟩

public theorem win_200409_42040000020 : Winning 29 0x200409 0x42040000020 :=
  nodePacked 12 1 false
    [(0xffff7bdebfdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_42108000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_842008000020,
     True.intro⟩

public theorem win_200409_43000000020 : Winning 29 0x200409 0x43000000020 :=
  nodePacked 38 1 false
    [(0x6246, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x80000000001110, .force 2 1 (.force 6 14 (.force 22 54 (.force 20 23 (.fork 60 40 41))))),
    (0xff7f7b8effdf8880, .force 2 1 (.force 6 14 (.force 4 55 (.fork 12 8 9))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202400009_2000c040800,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202400009_10002000c040000,
     True.intro⟩

public theorem win_200409_46000000020 : Winning 29 0x200409 0x46000000020 :=
  nodePacked 41 1 false
    [(0xdfff390affdffbd0, .fork 1 2 61),
    (0x2000000000000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 26 56 (.force 16 31 (.force 22 60 (.force 18 30 (.fork 48 32 33)))))))))]
    [1, 2, 32, 34, 36, 39, 46, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_640000000c0,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004408208_1064000000840),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_64800000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_e4000000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_64400000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_464000000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_74000000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_164000000040,
     True.intro⟩

public theorem win_200409_4a000000020 : Winning 29 0x200409 0x4a000000020 :=
  nodePacked 38 1 false
    [(0x6, .force 4 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x80000000001190, .force 2 1 (.force 6 14 (.force 22 54 (.force 60 41 (.fork 20 23 40))))),
    (0x6240, .force 1 2 (.force 4 55 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0xff7f7b1eff5f8800, .force 2 1 (.force 6 14 (.force 4 55 (.fork 12 8 9)))),
    (0x800000, .force 2 1 (.force 6 14 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202400009_20005040800,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202400009_100020005040000,
     True.intro⟩

public theorem win_200409_202000000022 : Winning 29 0x200409 0x202000000022 :=
  nodePacked 9 2 false
    [(0xffffddddffdfe084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 19 28 35))))))))]
    [33, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609_202200000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609_222000000022,
     True.intro⟩

public theorem win_200409_202000000024 : Winning 29 0x200409 0x202000000024 :=
  nodePacked 41 1 false
    [(0x6fffd1dfbf0f7bd2, .force 22 60 (.force 23 20 (.fork 63 42 43))),
    (0x1000000040d08000, .force 42 63 (.force 26 58 (.force 11 56 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))),
    (0x80000000000, .force 60 22 (.force 40 20 (.force 42 63 (.force 26 58 (.force 16 31 (.force 56 11 (.fork 48 32 52))))))),
    (0x8000000000000000, .force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 56 11 (.fork 48 32 52)))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004408208_1025000000840),
     True.intro⟩

public theorem win_200409_202200000020 : Winning 29 0x200409 0x202200000020 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0xdfffddddffdffbd0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_222000000020 : Winning 29 0x200409 0x222000000020 :=
  nodePacked 33 1 false
    [(0x7bfed9dc7bdafbd6, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32)))),
    (0x1000000050000, .force 1 2 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 11))))))),
    (0x8400040184000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_242000000020 : Winning 29 0x200409 0x242000000020 :=
  nodePacked 41 1 false
    [(0xdfff59deffdffbd0, .fork 1 2 61),
    (0x2000000000000000, .force 2 1 (.force 6 14 (.force 22 60 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))]
    [1, 2, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_250000000c0,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004408208_1025000000840),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_25800000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408208_125000000040,
     True.intro⟩

public theorem win_200409_442000000020 : Winning 29 0x200409 0x442000000020 :=
  nodePacked 38 1 false
    [(0x6, .force 4 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x880000002001110, .force 2 1 (.force 6 14 (.force 22 54 (.force 20 23 (.fork 60 40 41))))),
    (0x6240, .force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0xf77f3b9efddf8880, .force 2 1 (.force 4 55 (.force 12 8 (.fork 6 9 14))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202400009_200020004040800,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202400009_300020004040000,
     True.intro⟩

public theorem win_200409_2002000002002 : Winning 29 0x200409 0x2002000002002 :=
  nodePacked 25 2 false
    [(0x7775fbddfdddc084, .force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 11)))),
    (0x888000200001950, .force 17 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))),
    (0x8000040000000200, .force 5 15 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [5, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_100020000000b0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_10002000100090,
     True.intro⟩

public theorem win_200409_2002000002020 : Winning 29 0x200409 0x2002000002020 :=
  nodePacked 25 1 false
    [(0x7775fbdffddfc004, .force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 11)))),
    (0x888000000001bd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.fork 41 60 61)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_100020000000b0,
     True.intro⟩

public theorem win_200409_2002000008002 : Winning 29 0x200409 0x2002000008002 :=
  nodePacked 25 2 false
    [(0x77747bdd79dd60a4, .force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 11)))),
    (0x888000200001b50, .force 17 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))),
    (0x8000840080000000, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 28 22 (.force 20 24 (.force 60 40 (.fork 12 38 44))))))))]
    [17, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_10002000108010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_10002004008010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_11002000008010,
     True.intro⟩

public theorem win_200409_2002000020002 : Winning 29 0x200409 0x2002000020002 :=
  nodePacked 33 2 false
    [(0x7bfcfbdc79d8dbf4, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32)))),
    (0x401000004050000, .force 15 5 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x180000000, .force 15 5 (.force 11 7 (.force 42 63 (.force 26 58 (.force 41 56 (.force 22 60 (.fork 18 30 48))))))),
    (0x8000000000000000, .force 15 5 (.force 11 7 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 56 (.force 42 58 (.force 40 43 (.fork 60 20 22)))))))))]
    [13, 25, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200200409_2002000022002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200200409_2002002020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200200409_2042000020002,
     True.intro⟩

public theorem win_200409_2002002000002 : Winning 29 0x200409 0x2002002000002 :=
  nodePacked 13 2 false
    [(0xfffdffddfddd0004, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11)))),
    (0x9f0, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 22 30 (.force 34 51 (.fork 2 50 62))))))))),
    (0x5200, .force 15 5 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))]
    [15, 17, 33] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201481_10002000408010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201481_10002000500010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201481_10003000400010,
     True.intro⟩

public theorem win_200409_2002002000020 : Winning 29 0x200409 0x2002002000020 :=
  nodePacked 13 1 false
    [(0x2, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 22 30 (.fork 2 50 62))))))))),
    (0x4, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0xdddf0dffd8fdbd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x72200b0000500000, .force 2 1 (.force 14 6 (.force 12 15 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 42 58 63))))))),
    (0x8000000000000000, .force 2 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201481_10042000400020,
     True.intro⟩

public theorem win_200409_2002200000002 : Winning 29 0x200409 0x2002200000002 :=
  nodePacked 17 2 false
    [(0x77759999ddddeae4, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0x880404020001110, .force 42 63 (.force 26 58 (.force 16 31 (.force 19 18 (.fork 51 34 35))))),
    (0x8008040400000000, .force 15 5 (.force 25 29 (.force 11 7 (.force 9 8 (.force 41 57 (.force 26 56 (.force 16 31 (.force 19 18 (.fork 22 28 60)))))))))]
    [25, 41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220409_2002202000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220409_2022200000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220409_2202200000002,
     True.intro⟩

public theorem win_200409_2042000000002 : Winning 29 0x200409 0x2042000000002 :=
  nodePacked 17 2 false
    [(0xffe53b9add9d4004, .force 15 5 (.force 11 7 (.force 9 8 (.force 25 29 (.force 51 34 (.fork 12 6 38)))))),
    (0x1000000000bbf0, .force 25 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x20400000, .force 51 34 (.force 15 5 (.force 19 35 (.force 16 18 (.force 27 39 (.fork 31 23 26)))))),
    (0x8404400000000, .force 15 5 (.force 11 7 (.force 9 8 (.force 25 29 (.force 41 57 (.force 26 56 (.force 16 31 (.force 18 19 (.fork 22 30 60)))))))))]
    [25, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220409_2042002000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220409_2042100000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220409_2842000000002,
     True.intro⟩

public theorem win_200409_2042000000020 : Winning 29 0x200409 0x2042000000020 :=
  nodePacked 12 1 false
    [(0xfffd7bdefddfc006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [13, 25, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_2042000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_2042002000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_2042100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_2842000000020,
     True.intro⟩

public theorem win_200409_4042000000020 : Winning 29 0x200409 0x4042000000020 :=
  nodePacked 12 1 false
    [(0xfffb7bdeffdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_4042100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_4842000000020,
     True.intro⟩

public theorem win_200409_100020000000a0 : Winning 29 0x200409 0x100020000000a0 :=
  nodePacked 22 1 false
    [(0xc000040000000006, .force 20 23 (.fork 60 40 41)),
    (0x3feffbdfff9ffb00, .force 42 63 (.fork 2 1 62))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_800040000000d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_80004000000070,
     True.intro⟩

public theorem win_200409_10002000400020 : Winning 29 0x200409 0x10002000400020 :=
  nodePacked 7 1 false
    [(0x8002, .force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.force 51 59 (.force 25 12 (.fork 17 29 34))))))),
    (0x804, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 24 27 36)))))))))),
    (0xffefffdfff9f0010, .force 2 1 (.force 6 14 (.force 9 12 (.fork 11 8 15)))),
    (0x7340, .force 1 2 (.force 11 15 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_10042000000020 : Winning 29 0x200409 0x10042000000020 :=
  nodePacked 12 1 false
    [(0x6246, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0xffef7bdeff9f8910, .force 2 1 (.fork 6 9 14))]
    [7, 22, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_2042000002020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_2042002000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_2042100000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_2842000000020,
     True.intro⟩

public theorem win_200409_20002000000022 : Winning 29 0x200409 0x20002000000022 :=
  nodePacked 12 2 false
    [(0xffdfffdfffdfe004, .force 9 6 (.fork 8 4 11)),
    (0x9d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_20002000000070,
     True.intro⟩

public theorem win_200409_20042000000020 : Winning 29 0x200409 0x20042000000020 :=
  nodePacked 12 1 false
    [(0x8ccf08ce8ccfe006, .force 8 4 (.fork 9 6 11)),
    (0x7310731073100990, .force 2 1 (.fork 6 9 14)),
    (0x40, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x200, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 25 19))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_20042100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_20842000000020,
     True.intro⟩

public theorem win_200409_40000000002022 : Winning 29 0x200409 0x40000000002022 :=
  nodePacked 9 2 false
    [(0xffbfffffffdfc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 15 37 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_40040000002020 : Winning 29 0x200409 0x40040000002020 :=
  nodePacked 12 1 false
    [(0x2, .force 9 6 (.fork 8 4 11)),
    (0xffbffbffffdfc004, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_40042000000020 : Winning 29 0x200409 0x40042000000020 :=
  nodePacked 12 1 false
    [(0xffbf7bdeffdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_40042100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_40842000000020,
     True.intro⟩

public theorem win_200409_80042000000020 : Winning 29 0x200409 0x80042000000020 :=
  nodePacked 12 1 false
    [(0xff7f7bdeffdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_80042100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_80842000000020,
     True.intro⟩

public theorem win_200409_200000000002022 : Winning 29 0x200409 0x200000000002022 :=
  nodePacked 9 2 false
    [(0xfdffffffffdfc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 15 37 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_200040000002020 : Winning 29 0x200409 0x200040000002020 :=
  nodePacked 12 1 false
    [(0xfdfffbffffdfc006, .force 9 6 (.fork 8 4 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_200042000000020 : Winning 29 0x200409 0x200042000000020 :=
  nodePacked 12 1 false
    [(0x6246, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0xfdff7bdeffdf8990, .force 2 1 (.fork 6 9 14))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_40042100000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_40842000000020,
     True.intro⟩

public theorem win_200409_800000000002022 : Winning 29 0x200409 0x800000000002022 :=
  nodePacked 9 2 false
    [(0xf7ffffffffdfc004, .force 12 6 (.fork 8 4 11)),
    (0x19d0, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 15 37 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_800040000002020 : Winning 29 0x200409 0x800040000002020 :=
  nodePacked 8 1 false
    [(0xf7fff3fff7dfc086, .force 9 11 (.fork 12 4 6)),
    (0x80000001050, .force 1 2 (.force 11 9 (.force 41 61 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))),
    (0x200, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 4 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))),
    (0x8000800, .force 1 2 (.force 12 4 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_800042000000020 : Winning 29 0x200409 0x800042000000020 :=
  nodePacked 25 1 false
    [(0x1246, .force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0xf7f73b9adddd8990, .force 2 1 (.force 6 14 (.force 17 29 (.force 51 34 (.fork 12 9 38))))),
    (0x8404420026000, .force 1 2 (.force 41 61 (.force 9 57 (.force 12 6 (.fork 8 4 11)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_4000042100000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_4000842000000020,
     True.intro⟩

end TicTacToe.Qubic
