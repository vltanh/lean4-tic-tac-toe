module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100680408_401842004000000 : Winning 27 0x100680408 0x401842004000000 :=
  nodePacked 15 0 false
    [(0x3000020000000027, .force 23 20 (.force 27 31 (.fork 51 35 39))),
    (0x4bde79defb977bd0, .force 0 5 (.force 1 2 (.fork 41 60 61)))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100688408_421842004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100688408_8401842004000000,
     True.intro⟩

public theorem win_100681001_1000111000100010 : Winning 27 0x100681001 0x1000111000100010 :=
  nodePacked 52 1 false
    [(0xfef6aceff87ef6e, .force 42 63 (.fork 37 7 47)),
    (0xe000842000000080, .force 16 48 (.force 25 28 (.fork 17 18 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100688008_1842004000400 : Winning 27 0x100688008 0x1842004000400 :=
  nodePacked 58 0 false
    [(0x73fe73de73077377, .force 23 20 (.force 11 7 (.force 27 31 (.fork 43 59 63)))),
    (0x8800080088900880, .force 25 28 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100688008_401842004000000 : Winning 27 0x100688008 0x401842004000000 :=
  nodePacked 10 0 false
    [(0x3000020000000027, .force 23 20 (.force 27 31 (.fork 51 35 39))),
    (0x4bde79defb977bd0, .force 0 5 (.force 1 2 (.fork 41 60 61)))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100688408_421842004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100688408_8401842004000000,
     True.intro⟩

public theorem win_100c08048_1048842000000000 : Winning 27 0x100c08048 0x1048842000000000 :=
  nodePacked 57 0 false
    [(0x10000000001, .force 7 11 (.force 55 39 (.force 4 5 (.fork 21 20 38)))),
    (0xed377a1eff0f7706, .force 7 11 (.force 21 20 (.force 4 5 (.fork 55 38 39)))),
    (0x4000200890, .force 63 43 (.force 12 9 (.force 14 13 (.force 10 2 (.force 46 29 (.force 30 62 (.force 18 26 (.force 48 33 (.fork 0 5 16))))))))),
    (0x80008000100020, .force 11 7 (.force 43 63 (.force 59 27 (.force 9 12 (.force 10 8 (.force 56 58 (.fork 41 25 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c48008_10004000b0001 : Winning 27 0x100c48008 0x10004000b0001 :=
  nodePacked 51 1 false
    [(0xeff6ddfabb307ff6, .force 60 41 (.fork 30 26 45)),
    (0x1000220044000000, .force 39 27 (.fork 7 11 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c48008_90000000b0001 : Winning 27 0x100c48008 0x90000000b0001 :=
  nodePacked 34 1 false
    [(0xeff2ddfabb307ff2, .force 50 2 (.force 60 41 (.fork 30 26 45))),
    (0x1000220044000004, .force 35 33 (.force 7 11 (.force 39 55 (.fork 43 47 63))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216003002_2000222020200020,
     True.intro⟩

public theorem win_100e08008_8000842000100080 : Winning 27 0x100e08008 0x8000842000100080 :=
  nodePacked 0 1 false
    [(0x3000020000000006, .force 16 48 (.force 31 26 (.force 19 27 (.force 17 18 (.fork 25 28 29))))),
    (0x4fff79deff0f7f70, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_100e08008_8000842000100800 : Winning 27 0x100e08008 0x8000842000100800 :=
  nodePacked 0 1 false
    [(0x3000020000000006, .force 16 48 (.force 26 31 (.force 18 30 (.force 17 19 (.force 51 34 (.force 27 39 (.fork 25 24 29))))))),
    (0x4fff79deff0f77f0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_101280009_1111010001000 : Winning 27 0x101280009 0x1111010001000 :=
  nodePacked 60 1 false
    [(0x2000000000400006, .force 51 35 (.force 17 34 (.force 25 29 (.force 26 27 (.fork 16 18 31))))),
    (0xcffeeceeee97eff0, .force 1 2 (.fork 41 22 61)),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 37 47 (.force 22 62 (.force 7 52 (.force 15 11 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101280009_1001111000001000 : Winning 27 0x101280009 0x1001111000001000 :=
  nodePacked 28 1 false
    [(0xeee6eee2eec0efe6, .force 16 20 (.force 17 18 (.fork 51 34 35))),
    (0x8000c00170010, .force 2 1 (.force 42 63 (.fork 22 25 62)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1102c1001_b000e00000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1102c1001_d000e00000008,
     True.intro⟩

public theorem win_101401088_1001000010110001 : Winning 27 0x101401088 0x1001000010110001 :=
  nodePacked 40 1 false
    [(0xeca6ee0eeeaeed36, .force 6 9 (.force 36 44 (.force 38 54 (.fork 37 39 52)))),
    (0x248104000000240, .force 37 52 (.force 56 8 (.force 42 47 (.force 41 43 (.fork 11 15 26))))),
    (0x10003000000000, .force 56 8 (.force 11 15 (.force 26 41 (.force 25 27 (.force 30 18 (.force 6 9 (.fork 38 51 54))))))),
    (0x100008000000000, .force 52 37 (.force 6 9 (.force 4 5 (.force 44 36 (.force 38 54 (.force 35 41 (.fork 51 19 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101440048_1001000010110001 : Winning 27 0x101440048 0x1001000010110001 :=
  nodePacked 40 1 false
    [(0xeea6debe00aa6db6, .force 12 9 (.force 26 30 (.force 25 27 (.fork 38 51 54)))),
    (0x2000ee009200, .force 44 36 (.force 38 54 (.force 41 35 (.force 42 43 (.force 34 46 (.fork 2 50 62)))))),
    (0x58004000000000, .force 56 8 (.force 26 30 (.force 25 27 (.force 41 11 (.fork 9 12 57)))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_503041200_d0000000b0001,
     True.intro⟩

public theorem win_101600011_1111010001000 : Winning 27 0x101600011 0x1111010001000 :=
  nodePacked 60 1 false
    [(0x6ffee0eeee0fefe6, .force 23 20 (.force 63 42 (.fork 3 41 43))),
    (0xa0000900008, .force 42 63 (.force 37 47 (.force 7 52 (.fork 5 6 53)))),
    (0x8000040000000000, .force 23 20 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101600011_1001111000001000 : Winning 27 0x101600011 0x1001111000001000 :=
  nodePacked 28 1 false
    [(0xeeeeeeeeee0eefee, .fork 20 16 23),
    (0x910000, .force 25 19 (.force 17 29 (.force 51 34 (.force 63 42 (.fork 55 38 59)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1022c0003_b000e00000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1022c0003_d000e00000008,
     True.intro⟩

public theorem win_102083008_9000000070001 : Winning 27 0x102083008 0x9000000070001 :=
  nodePacked 34 1 false
    [(0xedb0fdfaedb0cdb6, .force 9 6 (.force 41 57 (.fork 22 28 60))),
    (0x1240020000000240, .force 15 14 (.force 7 11 (.force 22 28 (.fork 37 49 52)))),
    (0x10400000, .force 9 6 (.force 33 35 (.force 41 57 (.fork 37 45 49)))),
    (0x4000000000000, .force 49 37 (.force 9 6 (.force 41 57 (.fork 22 28 60))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_502083008_b000000070001,
     True.intro⟩

public theorem win_102280003_9000e00000008 : Winning 27 0x102280003 0x9000e00000008 :=
  nodePacked 18 2 false
    [(0xfff0fff0ddd0fff4, .fork 17 16 29),
    (0x20030000, .force 22 28 (.force 20 23 (.force 60 40 (.force 63 42 (.fork 61 41 62)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1022c0003_b000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1022c0003_d000e00000008,
     True.intro⟩

public theorem win_102420009_8842000200020 : Winning 27 0x102420009 0x8842000200020 :=
  nodePacked 53 1 false
    [(0xffd67bdeed90ffd6, .force 19 28 (.fork 16 18 48)),
    (0x10000100d0000, .force 1 2 (.force 49 33 (.force 41 60 (.fork 57 9 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102420009_28842000200000 : Winning 27 0x102420009 0x28842000200000 :=
  nodePacked 5 1 false
    [(0xffd67bdeed90ffd6, .force 19 28 (.fork 16 18 48)),
    (0x10000100d0000, .force 1 2 (.force 9 13 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102620008_1000020018021 : Winning 27 0x102620008 0x1000020018021 :=
  nodePacked 10 1 false
    [(0x1040000000002002, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 8 11 (.force 59 42 (.force 63 55 (.fork 23 20 43)))))))),
    (0xefb6ed96c9944994, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))),
    (0x104810081040, .force 20 23 (.force 41 60 (.force 1 61 (.force 9 57 (.force 8 11 (.force 42 59 (.force 37 47 (.fork 33 45 49)))))))),
    (0x20000000200, .force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.force 14 2 (.force 26 50 (.force 23 20 (.force 24 27 (.force 63 43 (.fork 55 4 59)))))))))),
    (0x8000000000000, .force 23 20 (.force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 2 14 (.force 38 54 (.force 62 42 (.fork 63 43 61)))))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102620408_1000024018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102620408_1002020018021,
     True.intro⟩

public theorem win_102620008_1000020018401 : Winning 27 0x102620008 0x1000020018401 :=
  nodePacked 5 1 false
    [(0xa422200200006002, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))),
    (0x4bdcdddcdd9c0bd4, .force 37 53 (.force 49 13 (.force 1 33 (.fork 41 60 61)))),
    (0x1000020000001000, .force 19 28 (.force 35 51 (.force 33 34 (.force 37 53 (.fork 49 1 13)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102620028_1002020018401,
     True.intro⟩

public theorem win_102620008_1000024018001 : Winning 27 0x102620008 0x1000024018001 :=
  nodePacked 37 1 false
    [(0x2002220200007402, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xcffcdddcd99c0bd4, .force 49 13 (.force 1 33 (.fork 41 60 61))),
    (0x1000000000000000, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600128_28004000021011,
     True.intro⟩

public theorem win_102620008_1002020018001 : Winning 27 0x102620008 0x1002020018001 :=
  nodePacked 26 1 false
    [(0xefb6cd94c9946996, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))),
    (0x48104a10081040, .force 20 23 (.force 41 60 (.force 56 11 (.force 57 9 (.force 59 58 (.force 8 42 (.fork 24 27 40))))))),
    (0x220000000200, .force 19 28 (.force 23 20 (.force 24 27 (.force 51 35 (.force 38 12 (.force 63 43 (.fork 55 4 59))))))),
    (0x1000000000000000, .force 19 28 (.force 24 27 (.force 30 18 (.force 51 35 (.force 12 38 (.force 9 6 (.force 41 57 (.force 56 11 (.force 23 20 (.force 40 8 (.fork 43 42 63)))))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106620008_1002020018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106620008_1002020018401,
     True.intro⟩

public theorem win_10400014c_800842002002000 : Winning 27 0x10400014c 0x800842002002000 :=
  nodePacked 49 0 false
    [(0xf7fd7bdef9ff00b3, .force 10 14 (.fork 9 11 12)),
    (0xde00, .force 1 0 (.force 33 17 (.force 18 48 (.fork 34 35 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400014c_802842002000000 : Winning 27 0x10400014c 0x802842002000000 :=
  nodePacked 13 0 false
    [(0x200021213, .force 14 10 (.force 38 50 (.force 22 54 (.force 41 60 (.force 44 35 (.force 40 36 (.fork 56 11 24))))))),
    (0xf7fd7bdcf9fdcca0, .force 0 1 (.fork 12 4 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400084c_842002004100 : Winning 27 0x10400084c 0x842002004100 :=
  nodePacked 59 0 false
    [(0x200000003, .force 43 27 (.force 63 23 (.force 51 55 (.force 41 56 (.force 22 60 (.force 38 54 (.fork 35 19 44))))))),
    (0xe6fc78dcb8ba96b0, .force 0 1 (.force 48 16 (.force 41 56 (.force 22 60 (.fork 18 30 33))))),
    (0x1101030041450000, .force 43 27 (.force 63 23 (.force 51 55 (.force 7 15 (.force 0 1 (.force 34 17 (.fork 35 19 33)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_20a808300_8401080000040408,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_20a808300_8021080000040408,
     True.intro⟩

public theorem win_10400084c_842002006000 : Winning 27 0x10400084c 0x842002006000 :=
  nodePacked 49 0 false
    [(0x1203, .force 15 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 50 34 51)))))),
    (0xf7e57b9ef9bf0010, .force 0 1 (.force 9 12 (.force 15 7 (.fork 10 5 8)))),
    (0x180040004084a0, .force 12 9 (.force 1 0 (.force 33 17 (.force 34 35 (.fork 18 48 50)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20208401a_86004004210000,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20208401a_86004084200000,
     True.intro⟩

public theorem win_10400084c_2842002004000 : Winning 27 0x10400084c 0x2842002004000 :=
  nodePacked 13 0 false
    [(0x8000000000201223, .force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.fork 33 35 48))))),
    (0x77fd7bdef9df8490, .force 1 0 (.fork 9 5 12))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10400284c_2842002004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10400284c_802842002004000,
     True.intro⟩

public theorem win_10400084c_800842002004000 : Winning 27 0x10400084c 0x800842002004000 :=
  nodePacked 8 0 false
    [(0xf7fd7bdef9ff80b3, .fork 9 10 12),
    (0x1600, .force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.fork 33 35 48)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10400094c_800842002006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10400094c_802842002004000,
     True.intro⟩

public theorem win_104001380_10842000400004 : Winning 27 0x104001380 0x10842000400004 :=
  nodePacked 62 0 false
    [(0xbfef7bdefbbf2033, .force 11 10 (.fork 3 6 15)),
    (0x48, .force 10 11 (.force 0 4 (.force 15 5 (.force 14 13 (.force 38 50 (.force 48 16 (.force 25 51 (.fork 24 27 36)))))))),
    (0xcc00, .force 6 3 (.fork 4 0 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001380_4010842000400000 : Winning 27 0x104001380 0x4010842000400000 :=
  nodePacked 2 0 false
    [(0x100010005b, .force 11 10 (.force 41 56 (.force 25 57 (.force 38 51 (.force 35 44 (.force 34 33 (.fork 50 14 18))))))),
    (0xbfef7bcefbafec20, .force 0 4 (.fork 3 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001409_1842080008000 : Winning 27 0x104001409 0x1842080008000 :=
  nodePacked 63 1 false
    [(0xcee08ce08ef40a6, .force 9 6 (.fork 8 4 11)),
    (0x7310731073102910, .force 6 9 (.fork 2 1 14)),
    (0x200, .force 46 29 (.force 2 1 (.force 14 6 (.force 50 38 (.force 18 34 (.fork 30 22 62)))))),
    (0x40, .force 43 23 (.force 8 4 (.force 11 9 (.force 56 41 (.force 24 40 (.fork 27 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104001409_8001842000008000 : Winning 27 0x104001409 0x8001842000008000 :=
  nodePacked 31 1 false
    [(0x8ce08ce08ef40a6, .force 8 4 (.fork 9 6 11)),
    (0x7310731073102910, .force 2 1 (.fork 6 9 14)),
    (0x40, .force 1 2 (.force 4 8 (.force 21 16 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0x200, .force 4 8 (.force 1 2 (.force 21 16 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 28 22)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184001409_8021842000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184001409_8401842000008000,
     True.intro⟩

public theorem win_104009028_800842000000500 : Winning 27 0x104009028 0x800842000000500 :=
  nodePacked 25 0 false
    [(0xf7ff7bdef9ff0891, .force 9 6 (.fork 13 1 14)),
    (0x6246, .force 11 7 (.force 27 24 (.fork 51 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104009028_800842002000400 : Winning 27 0x104009028 0x800842002000400 :=
  nodePacked 8 0 false
    [(0xf7ff7bdef9ff0891, .force 13 14 (.fork 9 1 6)),
    (0x4246, .force 0 4 (.force 11 7 (.force 48 16 (.force 24 36 (.fork 56 40 41)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10400902c_4000842000400480,
     True.intro⟩

public theorem win_1040090a0_842000400404 : Winning 27 0x1040090a0 0x842000400404 :=
  nodePacked 62 0 false
    [(0xbfff7bdefbbf6103, .force 6 4 (.fork 3 9 11)),
    (0xa58, .force 14 13 (.force 46 30 (.force 38 50 (.force 25 51 (.force 24 27 (.force 48 36 (.force 29 63 (.force 21 17 (.fork 16 0 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040090a0_4000842000000404 : Winning 27 0x1040090a0 0x4000842000000404 :=
  nodePacked 22 0 false
    [(0xbfff7bdefbbf6103, .force 6 4 (.fork 3 9 11)),
    (0xa58, .force 14 13 (.force 18 30 (.force 38 50 (.force 25 51 (.force 19 28 (.force 16 17 (.force 24 27 (.fork 48 0 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404c008_10004000b0001 : Winning 27 0x10404c008 0x10004000b0001 :=
  nodePacked 51 1 false
    [(0xfff2ffbaf9f00ff6, .force 38 50 (.fork 12 13 25)),
    (0x4004002003000, .force 22 30 (.force 11 7 (.fork 41 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404c008_90000000b0001 : Winning 27 0x10404c008 0x90000000b0001 :=
  nodePacked 34 1 false
    [(0xfff2ffbafbf03ff2, .fork 50 2 38),
    (0x4000000004, .force 22 30 (.force 11 7 (.fork 41 56 60)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_20600a402_2000222020200020,
     True.intro⟩

public theorem win_10408c008_9000000070001 : Winning 27 0x10408c008 0x9000000070001 :=
  nodePacked 34 1 false
    [(0xeee0ddd0bbb03776, .force 11 7 (.force 33 35 (.force 41 56 (.force 60 22 (.fork 45 30 37))))),
    (0x1110222a40400880, .force 12 13 (.force 6 9 (.force 10 2 (.force 42 58 (.fork 38 46 50))))),
    (0x2000000000000, .force 50 38 (.force 11 7 (.force 33 35 (.force 41 56 (.force 45 37 (.fork 60 22 30))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_226008402_2000222000202020,
     True.intro⟩

public theorem win_10440000d_8000842000008002 : Winning 27 0x10440000d 0x8000842000008002 :=
  nodePacked 31 4 false
    [(0x7ffe7bde7b9e7ff0, .fork 16 21 48),
    (0x1000000210000, .force 18 30 (.force 34 50 (.force 51 17 (.fork 35 19 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440000d_8000842080000002 : Winning 27 0x10440000d 0x8000842080000002 :=
  nodePacked 15 4 false
    [(0x6eff79de7bbf7770, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 48 16 (.fork 18 30 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_104400049_1842080008000 : Winning 27 0x104400049 0x1842080008000 :=
  nodePacked 63 1 false
    [(0x44004000004406, .force 23 43 (.force 20 21 (.fork 60 40 41))),
    (0x7fba7b9e7bbf3bb0, .force 38 54 (.force 2 1 (.fork 14 10 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104400049_8001842000008000 : Winning 27 0x104400049 0x8001842000008000 :=
  nodePacked 31 1 false
    [(0x6bde78de7b0e7fb6, .force 21 16 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000b10000, .force 2 1 (.force 14 10 (.fork 38 50 54)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400049_8021842000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400049_8401842000008000,
     True.intro⟩

public theorem win_104400068_1842080008000 : Winning 27 0x104400068 0x1842080008000 :=
  nodePacked 63 0 false
    [(0x7f0e739e7b0f7f07, .force 38 54 (.force 4 7 (.force 21 55 (.fork 23 20 43)))),
    (0xf0084000b00090, .force 30 18 (.force 12 9 (.force 46 29 (.force 62 14 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104400068_8001842000008000 : Winning 27 0x104400068 0x8001842000008000 :=
  nodePacked 31 0 false
    [(0x7b1e7b9e7b9e7f07, .force 21 16 (.force 4 7 (.fork 38 54 55))),
    (0xc0004000010090, .force 12 9 (.force 30 18 (.force 28 29 (.fork 60 41 44))))]
    [21, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400068_8001842000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400068_8021842000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400068_8401842000008000,
     True.intro⟩

public theorem win_104400409_842000201020 : Winning 27 0x104400409 0x842000201020 :=
  nodePacked 53 1 false
    [(0xffde7bdcbb9aebd6, .force 18 30 (.fork 48 16 33)),
    (0x1000200010000, .force 2 1 (.force 18 30 (.force 50 34 (.fork 14 6 38)))),
    (0x40040000, .force 41 60 (.force 11 56 (.force 9 8 (.force 25 57 (.force 24 27 (.force 28 19 (.fork 16 20 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104400409_842080018000 : Winning 27 0x104400409 0x842080018000 :=
  nodePacked 63 1 false
    [(0x6fdf70567b0e7bd6, .force 23 43 (.force 20 21 (.fork 60 40 41))),
    (0x10200b0800b00020, .force 2 1 (.force 14 6 (.force 50 38 (.fork 18 30 34)))),
    (0x8000000000, .force 41 60 (.force 1 2 (.force 21 61 (.fork 23 20 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104400409_1042001008004 : Winning 27 0x104400409 0x1042001008004 :=
  nodePacked 12 1 false
    [(0xfffefbdefabf60a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104400409_8000842000018000 : Winning 27 0x104400409 0x8000842000018000 :=
  nodePacked 31 1 false
    [(0x440d400044046, .force 41 60 (.force 11 56 (.force 9 8 (.force 25 57 (.force 19 28 (.fork 27 23 24)))))),
    (0x7ffb3b0a3bba3bb0, .force 2 1 (.force 14 6 (.force 50 38 (.fork 18 30 34)))),
    (0x40000000, .force 2 1 (.force 14 6 (.force 50 38 (.force 34 18 (.force 35 33 (.fork 51 17 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104405020_20842000200001 : Winning 27 0x104405020 0x20842000200001 :=
  nodePacked 63 1 false
    [(0x3fdf3bde9b9bafde, .force 30 18 (.fork 46 29 62)),
    (0x4000400060040000, .force 38 50 (.force 13 15 (.force 9 1 (.fork 6 3 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104405020_8020842000200000 : Winning 27 0x104405020 0x8020842000200000 :=
  nodePacked 0 1 false
    [(0x7bde7bdefb9f0bde, .fork 15 10 13),
    (0x400000000002400, .force 48 16 (.force 24 36 (.force 38 50 (.fork 25 27 51))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104405021_8020842000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104405021_8021842000200000,
     True.intro⟩

public theorem win_10440800c_8000842080000001 : Winning 27 0x10440800c 0x8000842080000001 :=
  nodePacked 21 1 false
    [(0x6eff79de7b9f7772, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 18 30 (.force 34 50 (.fork 33 35 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440c100_800842002002000 : Winning 27 0x10440c100 0x800842002002000 :=
  nodePacked 49 0 false
    [(0x80008000809, .force 30 18 (.force 60 45 (.force 38 50 (.force 54 6 (.force 57 51 (.force 61 53 (.fork 62 46 63))))))),
    (0xb3b9739af1bb0082, .force 38 50 (.force 6 54 (.force 10 2 (.force 9 11 (.force 12 3 (.fork 0 4 5)))))),
    (0x4444004400001674, .force 30 18 (.force 60 45 (.force 41 3 (.force 56 11 (.force 40 24 (.force 0 20 (.fork 48 16 52)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1006180000802_2100028004210000,
     True.intro⟩

public theorem win_104480009_8000e00020002 : Winning 27 0x104480009 0x8000e00020002 :=
  nodePacked 49 2 false
    [(0x7ff4f3f07b04fff4, .force 16 48 (.force 21 31 (.force 23 20 (.fork 63 42 43)))),
    (0x80010c0080b10000, .force 25 28 (.force 37 13 (.force 7 52 (.force 11 15 (.fork 41 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104480009_8000842000200020 : Winning 27 0x104480009 0x8000842000200020 :=
  nodePacked 53 1 false
    [(0x7fde7bde3b907fd6, .force 18 30 (.fork 16 17 48)),
    (0x1000040070000, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2008205003_d004007000000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2008205003_e004007000000,
     True.intro⟩

public theorem win_104480009_8000842000208000 : Winning 27 0x104480009 0x8000842000208000 :=
  nodePacked 31 1 false
    [(0x7fde7bdc3b927fd6, .force 48 16 (.fork 18 30 33)),
    (0x1000240050000, .force 25 28 (.fork 27 23 24))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184480009_8000842000208020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184480009_8020842000208000,
     True.intro⟩

public theorem win_104480009_8000842080200000 : Winning 27 0x104480009 0x8000842080200000 :=
  nodePacked 15 1 false
    [(0x6edf79de7b977756, .force 11 7 (.fork 41 56 60)),
    (0x1120020000000880, .force 5 10 (.force 48 16 (.fork 18 30 33)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104488009_8000842080200020,
     True.intro⟩

public theorem win_104480009_8020842000200000 : Winning 27 0x104480009 0x8020842000200000 :=
  nodePacked 5 1 false
    [(0x7fde7bdc3b927fd6, .force 48 16 (.fork 18 30 33)),
    (0x2c0050000, .force 15 10 (.force 11 7 (.fork 41 56 60)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480029_8020842000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480029_8021842000200000,
     True.intro⟩

public theorem win_104480028_20842000200001 : Winning 27 0x104480028 0x20842000200001 :=
  nodePacked 63 1 false
    [(0x7fd67bd0bb93ffd6, .force 18 30 (.force 33 48 (.fork 35 34 51))),
    (0x9000e40040000, .force 25 28 (.force 27 24 (.fork 23 31 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104480028_8020842000200000 : Winning 27 0x104480028 0x8020842000200000 :=
  nodePacked 0 1 false
    [(0x7fde7bdc3b927fd6, .force 48 16 (.fork 18 30 33)),
    (0x2c0050000, .force 15 10 (.force 11 7 (.fork 41 56 60)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480029_8020842000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104480029_8021842000200000,
     True.intro⟩

public theorem win_104488008_8420d0000000 : Winning 27 0x104488008 0x8420d0000000 :=
  nodePacked 29 0 false
    [(0xeeff79de0bb77777, .force 11 7 (.fork 41 56 60)),
    (0x100000000000880, .force 51 35 (.force 60 41 (.force 54 57 (.force 38 6 (.force 25 12 (.fork 27 24 39)))))),
    (0x1000020000000000, .force 11 7 (.force 51 35 (.force 27 39 (.force 43 59 (.force 25 24 (.force 21 17 (.fork 23 20 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104488008_8000842080000001 : Winning 27 0x104488008 0x8000842080000001 :=
  nodePacked 21 1 false
    [(0x6eff79de7b977776, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 18 30 (.force 17 16 (.fork 25 28 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104488008_8000842080200000 : Winning 27 0x104488008 0x8000842080200000 :=
  nodePacked 0 1 false
    [(0x6edf79de7b977756, .force 11 7 (.fork 41 56 60)),
    (0x1120020000000880, .force 5 10 (.force 48 16 (.fork 18 30 33)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104488009_8000842080200020,
     True.intro⟩

end TicTacToe.Qubic
