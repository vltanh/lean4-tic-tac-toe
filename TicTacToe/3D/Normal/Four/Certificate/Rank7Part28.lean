module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2804608004_d040000080088 : Winning 26 0x2804608004 0xd040000080088 :=
  nodePacked 49 0 false
    [(0xcd90f9d5d9915d01, .force 53 5 (.force 25 13 (.force 17 29 (.force 61 57 (.fork 1 33 41))))),
    (0x2240000022022252, .force 5 53 (.force 0 10 (.force 20 23 (.force 60 40 (.fork 30 18 45))))),
    (0x20000000000020, .force 23 20 (.force 31 16 (.force 63 47 (.force 13 25 (.force 12 14 (.force 29 46 (.fork 30 18 28))))))),
    (0x1000020200000000, .force 18 30 (.force 5 53 (.force 10 0 (.force 14 6 (.fork 13 12 25)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6104488002_100000205008d,
     True.intro⟩

public theorem win_2804608004_400d000000080088 : Winning 26 0x2804608004 0x400d000000080088 :=
  nodePacked 49 0 false
    [(0x8020c40080014401, .force 25 13 (.force 17 29 (.force 30 18 (.force 33 1 (.fork 45 41 60))))),
    (0x3b903bd73b923b52, .force 18 30 (.force 5 53 (.force 0 10 (.force 63 42 (.fork 31 16 47))))),
    (0x40000020, .force 23 20 (.force 31 16 (.force 47 63 (.force 32 42 (.force 33 34 (.force 41 45 (.fork 1 17 61)))))))]
    [18, 54, 58] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6104488002_100001005008d,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6104488002_100001011008d,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6104488002_100001101008d,
     True.intro⟩

public theorem win_2806200018_2124000400041 : Winning 26 0x2806200018 0x2124000400041 :=
  nodePacked 54 1 false
    [(0xffb5ed970990ffa6, .force 17 29 (.force 16 31 (.fork 19 18 51))),
    (0x80000f00f0000, .force 53 5 (.force 52 55 (.force 36 20 (.force 24 27 (.fork 48 12 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806200018_42124000400001 : Winning 26 0x2806200018 0x42124000400001 :=
  nodePacked 6 1 false
    [(0xff9ded97f99fff06, .fork 5 7 53),
    (0x200000000000a0, .force 27 24 (.force 51 19 (.fork 15 39 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400088_11124000080800 : Winning 26 0x2806400088 0x11124000080800 :=
  nodePacked 12 0 false
    [(0x6a0e0183d900e007, .force 6 9 (.force 5 4 (.force 21 53 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))),
    (0x84e0081020b00030, .force 6 9 (.force 13 49 (.force 14 15 (.force 30 18 (.force 62 46 (.fork 2 10 42)))))),
    (0xa40400000740, .force 13 49 (.force 14 15 (.force 30 18 (.force 46 62 (.force 29 63 (.force 31 28 (.fork 21 16 17))))))),
    (0x400000070000, .force 6 9 (.force 4 5 (.force 13 49 (.force 14 15 (.force 10 2 (.force 42 58 (.fork 8 0 59)))))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806401088_111124000080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806401088_1011124000080800,
     True.intro⟩

public theorem win_2806400088_111124000000800 : Winning 26 0x2806400088 0x111124000000800 :=
  nodePacked 60 0 false
    [(0xeee6ed97e9b7f777, .fork 19 28 51),
    (0x80000, .force 13 49 (.force 30 18 (.force 45 15 (.force 29 61 (.force 31 28 (.fork 21 16 17)))))),
    (0x10000000, .force 27 24 (.force 19 51 (.force 31 23 (.force 18 30 (.fork 16 17 21))))),
    (0x8000000000000, .force 27 24 (.force 19 28 (.force 31 23 (.force 18 30 (.fork 16 17 21)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400088_1011124000000800 : Winning 26 0x2806400088 0x1011124000000800 :=
  nodePacked 56 0 false
    [(0xeee6ed97e9b7e777, .fork 19 28 51),
    (0x8000000001000, .force 28 19 (.force 24 27 (.force 30 18 (.force 31 29 (.fork 16 20 21)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812405000_c104004082008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812405000_e104004080008,
     True.intro⟩

public theorem win_2806403000_3124000014000 : Winning 26 0x2806403000 0x3124000014000 :=
  nodePacked 0 1 false
    [(0xeee0ed97e9b68006, .force 4 8 (.force 7 52 (.force 6 5 (.force 3 9 (.fork 19 28 51))))),
    (0x10080008, .force 8 4 (.force 42 59 (.force 10 58 (.force 5 15 (.fork 9 1 11))))),
    (0x110, .force 19 28 (.force 51 3 (.force 17 34 (.force 21 29 (.force 5 53 (.force 10 15 (.fork 42 58 63))))))),
    (0x1110000000000ee0, .force 8 4 (.force 19 28 (.force 42 59 (.force 2 62 (.fork 3 1 51)))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806403001_7124000014000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806403001_b124000014000,
     True.intro⟩

public theorem win_2806403000_3124000084000 : Winning 26 0x2806403000 0x3124000084000 :=
  nodePacked 3 0 false
    [(0x59d0a095d9058991, .force 9 6 (.force 5 1 (.force 21 53 (.force 23 20 (.force 63 43 (.fork 29 17 46)))))),
    (0x2200450220320666, .force 27 24 (.force 7 52 (.force 11 15 (.force 43 59 (.force 23 63 (.fork 39 47 55)))))),
    (0x8420080000800000, .force 9 6 (.force 1 5 (.force 2 0 (.force 42 62 (.force 32 47 (.force 34 33 (.fork 18 30 50)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806403008_7124000084000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806403008_b124000084000,
     True.intro⟩

public theorem win_2806403000_3124010004000 : Winning 26 0x2806403000 0x3124010004000 :=
  nodePacked 51 0 false
    [(0xbff4ad9500108ff5, .force 19 3 (.force 18 30 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x40004002e02e000a, .force 7 52 (.force 27 24 (.force 39 15 (.force 47 43 (.force 42 32 (.force 59 8 (.fork 55 23 63))))))),
    (0x9810000, .force 3 19 (.force 7 52 (.force 6 9 (.force 5 4 (.force 15 11 (.force 21 53 (.force 17 29 (.fork 0 10 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403000_7124000004000 : Winning 26 0x2806403000 0x7124000004000 :=
  nodePacked 51 0 false
    [(0xfff0ed97e9b78ff7, .fork 19 3 28),
    (0x10080008, .force 7 52 (.force 27 24 (.force 39 15 (.force 43 47 (.force 55 23 (.fork 59 11 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806403000_b124000004000 : Winning 26 0x2806403000 0xb124000004000 :=
  nodePacked 50 0 false
    [(0xfff0ed1500020ff7, .force 24 27 (.force 30 18 (.force 28 19 (.force 16 20 (.fork 31 21 29))))),
    (0x200048008, .force 7 52 (.force 27 24 (.force 19 28 (.force 23 31 (.force 39 55 (.force 47 43 (.force 42 32 (.force 62 2 (.fork 58 10 54))))))))),
    (0x80b9b90000, .force 18 30 (.force 34 2 (.force 32 33 (.force 7 52 (.force 42 47 (.force 10 58 (.force 8 59 (.force 4 0 (.force 6 5 (.fork 9 3 11))))))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042180600800_8100820004118000,
     True.intro⟩

public theorem win_2806600004_88c040000080008 : Winning 26 0x2806600004 0x88c040000080008 :=
  nodePacked 63 0 false
    [(0x77707bd779907ff3, .force 31 16 (.fork 15 47 48)),
    (0x1000000008000, .force 49 13 (.force 17 29 (.force 53 5 (.force 61 57 (.fork 1 33 41))))),
    (0x2800080070000, .force 48 15 (.fork 53 5 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806600004_4008004000081048 : Winning 26 0x2806600004 0x4008004000081048 :=
  nodePacked 9 0 false
    [(0xbfd5ff97f997cd91, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 18 30 (.force 41 57 (.force 33 45 (.fork 34 32 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806600004_4008004000081208 : Winning 26 0x2806600004 0x4008004000081208 :=
  nodePacked 6 0 false
    [(0xbfc7ff97f997ed03, .force 5 53 (.fork 7 4 52)),
    (0x30000000000090, .force 10 14 (.force 15 48 (.force 0 5 (.fork 42 58 63)))),
    (0x20, .force 10 14 (.force 15 48 (.force 31 16 (.force 42 58 (.fork 47 32 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806600004_808c040000080008 : Winning 26 0x2806600004 0x808c040000080008 :=
  nodePacked 59 0 false
    [(0x11d1d7d917d5d1, .force 49 13 (.force 53 5 (.force 57 61 (.force 56 58 (.fork 41 9 11))))),
    (0x7760220020002222, .force 27 24 (.force 43 11 (.force 39 47 (.force 31 16 (.force 20 23 (.force 36 38 (.fork 52 4 7))))))),
    (0x80000000800, .force 23 20 (.force 27 24 (.force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57))))))),
    (0x2000000000000, .force 48 15 (.force 27 24 (.force 23 20 (.force 18 30 (.force 11 43 (.force 52 7 (.fork 56 41 60)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_22806200014_410000130b,
     True.intro⟩

public theorem win_2812000209_1000124000401040 : Winning 26 0x2812000209 0x1000124000401040 :=
  nodePacked 54 1 false
    [(0x2000000002006, .force 51 19 (.force 17 34 (.force 21 29 (.force 53 5 (.force 55 52 (.fork 63 42 59)))))),
    (0xefbded97edbfcd90, .force 13 49 (.fork 1 2 5)),
    (0x20, .force 49 13 (.force 51 19 (.force 17 34 (.fork 1 2 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812000209_1040124000401000 : Winning 26 0x2812000209 0x1040124000401000 :=
  nodePacked 6 1 false
    [(0x200000000000026, .force 51 19 (.force 34 17 (.force 32 33 (.force 49 13 (.fork 48 16 50))))),
    (0xedb5ed97edbfcd90, .force 13 49 (.fork 1 2 5)),
    (0x2000000002000, .force 2 1 (.force 10 14 (.force 15 5 (.fork 11 7 8))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812000249_1048124000401000,
     True.intro⟩

public theorem win_2812008201_1000124000403000 : Winning 26 0x2812008201 0x1000124000403000 :=
  nodePacked 3 1 false
    [(0xefbfed97edbf4016, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 51 19 (.force 27 39 (.fork 26 24 48)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812008209_1000124000403040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812008209_1040124000403000,
     True.intro⟩

public theorem win_2812620000_800002009000b : Winning 26 0x2812620000 0x800002009000b :=
  nodePacked 2 4 false
    [(0xf0008000900090, .force 13 49 (.force 42 62 (.force 32 47 (.force 33 34 (.force 41 45 (.force 44 38 (.fork 40 36 43))))))),
    (0x4000001260, .force 7 52 (.force 23 20 (.force 39 55 (.force 42 62 (.fork 47 32 43))))),
    (0xff06ff16cd04ed00, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [32, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812620004_800012009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812620004_900002009000b,
     True.intro⟩

public theorem win_2812620000_800002009000d : Winning 26 0x2812620000 0x800002009000d :=
  nodePacked 1 4 false
    [(0xfff4ffd4cd94dff0, .fork 49 13 33),
    (0x2000200002000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [32, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812620002_800012009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812620002_900002009000d,
     True.intro⟩

public theorem win_2812620000_8000120090009 : Winning 26 0x2812620000 0x8000120090009 :=
  nodePacked 48 1 false
    [(0xddd4ddd4cd94dfd0, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x2222220200002020, .force 52 7 (.force 60 56 (.force 12 44 (.force 36 24 (.fork 20 4 23)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2812e08000_8088800080180008,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2812e08000_8808800080180008,
     True.intro⟩

public theorem win_2812620000_9000020090009 : Winning 26 0x2812620000 0x9000020090009 :=
  nodePacked 32 1 false
    [(0xfff0ffd0cd94dff0, .force 33 34 (.fork 49 1 13)),
    (0x400002000, .force 23 20 (.force 47 42 (.force 39 43 (.fork 7 52 55)))),
    (0x4000000000000, .force 49 13 (.fork 33 1 34))]
    [1, 2, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620000_900002009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620000_900002009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620000_9000220090009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620000_b000020090009,
     True.intro⟩

public theorem win_2812620000_28000020090009 : Winning 26 0x2812620000 0x28000020090009 :=
  nodePacked 32 1 false
    [(0xffd5ffd0cd94dff0, .force 33 34 (.fork 49 1 13)),
    (0x2000600002000, .force 7 52 (.force 47 42 (.force 39 43 (.fork 23 20 55))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620000_2800002009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620000_2800002009000d,
     True.intro⟩

public theorem win_2816400002_2000124000280010 : Winning 26 0x2816400002 0x2000124000280010 :=
  nodePacked 55 0 false
    [(0x1118059509910fe5, .force 49 13 (.force 48 15 (.force 33 17 (.fork 18 3 30)))),
    (0xce66e802e0067008, .force 7 52 (.force 15 48 (.force 39 23 (.fork 27 51 24)))),
    (0x1000000000000, .force 7 52 (.force 39 23 (.force 43 47 (.force 27 24 (.force 51 15 (.fork 59 11 63)))))),
    (0x8000, .force 49 13 (.force 33 17 (.force 34 32 (.force 18 30 (.force 3 48 (.fork 2 50 0))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816400002_2080124000280000 : Winning 26 0x2816400002 0x2080124000280000 :=
  nodePacked 4 0 false
    [(0xdf6fed076006ff6d, .force 24 27 (.force 52 7 (.fork 20 16 36))),
    (0x10009089910080, .force 18 30 (.force 49 13 (.force 33 17 (.fork 48 3 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816400010_80124000280002 : Winning 26 0x2816400010 0x80124000280002 :=
  nodePacked 61 0 false
    [(0x2e406e006ff6d, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0xdf7d099109910080, .force 13 49 (.force 29 45 (.fork 30 31 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816400010_2080124000280000 : Winning 26 0x2816400010 0x2080124000280000 :=
  nodePacked 1 0 false
    [(0xdf6fed076006ff6d, .force 24 27 (.force 52 7 (.fork 20 16 36))),
    (0x10009089910080, .force 18 30 (.force 49 13 (.force 33 17 (.fork 48 3 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401000_1124000280002 : Winning 26 0x2816401000 0x1124000280002 :=
  nodePacked 61 0 false
    [(0xdf7ccd950110cfe5, .force 30 18 (.force 29 31 (.fork 13 45 49))),
    (0x8810008, .force 13 49 (.force 29 45 (.force 46 63 (.force 14 15 (.fork 30 18 31))))),
    (0x2000000002000, .force 30 18 (.force 29 31 (.force 63 46 (.force 62 60 (.force 42 2 (.force 59 8 (.force 47 32 (.force 43 39 (.fork 27 11 24))))))))),
    (0x40000, .force 13 49 (.force 29 45 (.force 46 63 (.force 14 15 (.fork 30 31 62))))),
    (0x2000e0000000, .force 27 24 (.force 13 49 (.force 15 14 (.force 7 52 (.force 11 3 (.force 43 59 (.fork 39 47 51)))))))]
    [4, 17, 33, 55] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_1046182000002_2100820004211000,
     transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_1046182000002_2000a20004211000,
     moveForcesPacked 49 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_1046182002002_2002820024211000),
     transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_1046182000002_2000820004211800,
     True.intro⟩

public theorem win_2816401000_1124000280010 : Winning 26 0x2816401000 0x1124000280010 :=
  nodePacked 55 0 false
    [(0xce60cd9509900fe5, .force 30 18 (.force 13 49 (.force 15 14 (.force 45 60 (.fork 29 31 61))))),
    (0x20002e0076008, .force 27 24 (.force 7 52 (.force 39 23 (.force 43 47 (.force 59 11 (.fork 51 15 63)))))),
    (0x1000000000008000, .force 30 18 (.force 29 31 (.force 63 46 (.force 59 51 (.force 42 8 (.force 47 32 (.force 43 39 (.fork 27 11 24)))))))),
    (0x11c200000000000, .force 30 18 (.force 29 31 (.force 46 63 (.force 14 62 (.fork 13 15 49)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_1046182000800_2100820004211000,
     transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_1046182000800_100820004211002,
     True.intro⟩

public theorem win_2816401000_1124000284000 : Winning 26 0x2816401000 0x1124000284000 :=
  nodePacked 4 0 false
    [(0xdfeeed876006af6d, .force 24 27 (.force 52 7 (.fork 20 16 36))),
    (0x10001089900080, .force 13 49 (.force 18 30 (.force 8 0 (.force 42 59 (.force 32 47 (.force 34 33 (.fork 2 50 62))))))),
    (0x10000, .force 7 52 (.force 6 5 (.force 3 9 (.force 11 15 (.force 27 24 (.force 59 43 (.fork 8 0 42)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401010_1124000284002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401010_2001124000284000,
     True.intro⟩

public theorem win_2816401000_1124000288000 : Winning 26 0x2816401000 0x1124000288000 :=
  nodePacked 4 0 false
    [(0xdfeeec86e0866765, .force 52 7 (.force 20 36 (.fork 24 16 27))),
    (0x10001009100888, .force 8 0 (.force 18 30 (.force 42 59 (.force 2 62 (.force 34 50 (.fork 32 33 47)))))),
    (0x10000, .force 0 8 (.force 7 52 (.force 5 6 (.force 13 49 (.force 1 9 (.force 2 3 (.force 18 30 (.force 24 27 (.force 42 62 (.force 32 47 (.fork 34 33 50))))))))))),
    (0x10100000000, .force 24 27 (.force 52 7 (.fork 20 16 36)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401010_1124000288002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401010_2001124000288000,
     True.intro⟩

public theorem win_2816401000_81124000280000 : Winning 26 0x2816401000 0x81124000280000 :=
  nodePacked 4 0 false
    [(0xdf6eed076006ef6d, .force 24 27 (.force 52 7 (.fork 20 16 36))),
    (0x10009089910080, .force 0 8 (.force 13 49 (.force 15 14 (.force 10 5 (.force 18 30 (.force 42 58 (.force 32 47 (.force 34 33 (.fork 2 50 62)))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401010_81124000280002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401010_2081124000280000,
     True.intro⟩

public theorem win_2816401000_2001124000280000 : Winning 26 0x2816401000 0x2001124000280000 :=
  nodePacked 1 0 false
    [(0xcc40ed97e9970505, .force 7 52 (.force 13 49 (.force 9 5 (.force 3 6 (.fork 15 11 14))))),
    (0x8, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 0 8 (.fork 15 10 14)))))),
    (0x33400000000cae0, .force 49 13 (.force 33 17 (.force 32 34 (.force 42 47 (.force 2 62 (.force 0 3 (.fork 8 4 59))))))),
    (0x100a000000002000, .force 27 24 (.force 30 18 (.force 29 31 (.force 46 63 (.force 62 14 (.force 42 2 (.force 47 32 (.force 43 39 (.fork 59 8 11)))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401002_2001124000280010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2816401002_2081124000280000,
     True.intro⟩

public theorem win_2822408010_124040201002 : Winning 26 0x2822408010 0x124040201002 :=
  nodePacked 61 0 false
    [(0xcffdcd978d9f4fed, .fork 13 45 49),
    (0x1002200000002000, .force 28 19 (.force 52 7 (.force 20 36 (.force 26 48 (.fork 24 16 27)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1000408401038_1800d000008401,
     True.intro⟩

public theorem win_2822408010_124040201080 : Winning 26 0x2822408010 0x124040201080 :=
  nodePacked 63 0 false
    [(0x4ff66007009f6f6d, .force 47 31 (.force 26 48 (.force 39 43 (.fork 27 24 51)))),
    (0x909900d000000, .force 28 19 (.force 13 49 (.force 61 45 (.force 62 60 (.force 42 2 (.fork 47 31 32)))))),
    (0x40080000000, .force 13 49 (.force 61 45 (.force 19 28 (.force 60 62 (.force 51 3 (.force 27 39 (.fork 26 24 48))))))),
    (0x800000000000, .force 49 13 (.force 48 26 (.force 53 58 (.force 61 57 (.force 19 28 (.force 60 62 (.fork 51 3 50))))))),
    (0x1000000000000000, .force 28 19 (.force 47 31 (.force 26 48 (.force 39 43 (.fork 27 24 51)))))]
    [1, 28, 61] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1000408601018_1800c000048401,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1000408601018_1800d000048001,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1000408601018_1800c000048021,
     True.intro⟩

public theorem win_2822408010_124050201000 : Winning 26 0x2822408010 0x124050201000 :=
  nodePacked 60 0 false
    [(0xceeeed97899f6f6d, .force 52 7 (.fork 48 26 56)),
    (0x10000000000080, .force 13 49 (.force 61 45 (.force 63 62 (.force 47 31 (.force 39 43 (.force 27 51 (.fork 26 24 48))))))),
    (0x101000004000000, .force 13 49 (.force 7 52 (.force 5 6 (.force 0 10 (.force 1 9 (.fork 3 2 11))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1002408401018_1800d000008401,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1002408401018_1800d000008021,
     True.intro⟩

public theorem win_2822408010_10124040201000 : Winning 26 0x2822408010 0x10124040201000 :=
  nodePacked 42 0 false
    [(0xcfe66006809f6fed, .force 47 32 (.force 39 43 (.force 27 51 (.fork 26 24 48)))),
    (0x908800d000000, .force 13 49 (.force 62 2 (.force 61 45 (.force 47 32 (.fork 63 31 60))))),
    (0x1000811100000000, .force 28 19 (.force 2 62 (.force 8 59 (.force 49 13 (.force 48 26 (.force 50 51 (.force 18 34 (.force 3 33 (.force 11 7 (.force 10 9 (.fork 0 1 5)))))))))))]
    [1, 28, 61] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2410c202008_2000842002808100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2410c202008_2000842082808000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2410c202008_2800842002808000,
     True.intro⟩

public theorem win_2822408010_2000124040201000 : Winning 26 0x2822408010 0x2000124040201000 :=
  nodePacked 1 0 false
    [(0xcee7ed9789976765, .force 7 52 (.force 3 11 (.fork 19 28 51))),
    (0x108000004080808, .force 7 52 (.force 13 49 (.fork 5 6 9))),
    (0x1010000000000080, .force 28 19 (.force 48 26 (.force 49 13 (.force 33 17 (.force 18 3 (.force 34 32 (.fork 50 2 51)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2822408012_2000124050201000,
     True.intro⟩

public theorem win_2846401000_1240002c0002 : Winning 26 0x2846401000 0x1240002c0002 :=
  nodePacked 61 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x8000, .force 13 49 (.force 29 45 (.force 24 27 (.force 52 7 (.force 48 36 (.force 60 56 (.fork 63 46 62))))))),
    (0x1009000000, .force 13 49 (.force 45 29 (.fork 15 14 48))),
    (0x1000000000000, .force 13 49 (.force 45 29 (.fork 15 14 60)))]
    [4, 16, 17, 55] (by decide +kernel)
    ⟨transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1042802224000_104124024002000,
     transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1042802224000_2004124024002000,
     transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1042802224000_4324024002000,
     transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1042802224000_4124024002800,
     True.intro⟩

public theorem win_2846401000_1240002c0010 : Winning 26 0x2846401000 0x1240002c0010 :=
  nodePacked 55 0 false
    [(0xdf7ced97b9900fed, .force 13 49 (.fork 15 14 48)),
    (0x2000000006000, .force 48 15 (.fork 24 27 36)),
    (0x1000000008000, .force 7 52 (.force 27 24 (.force 39 23 (.force 47 43 (.force 42 32 (.force 59 8 (.force 63 51 (.force 46 29 (.fork 62 2 14)))))))))]
    [1, 16, 17, 61] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042000704800_104024804800080,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042000704800_184024004800080,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042000704800_10402c004800080,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042000704800_104124004800080,
     True.intro⟩

public theorem win_2846401000_1240002d0000 : Winning 26 0x2846401000 0x1240002d0000 :=
  nodePacked 17 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x8000, .force 24 27 (.force 49 13 (.force 48 36 (.force 51 50 (.force 34 0 (.fork 33 1 32)))))),
    (0x1009000000, .force 13 49 (.fork 15 14 48)),
    (0x1000000000000, .force 7 52 (.force 13 49 (.force 15 14 (.force 27 24 (.force 51 39 (.force 0 34 (.force 4 8 (.fork 5 6 10))))))))]
    [1, 4, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421000_1240002d0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421000_1240002d0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421000_801240002d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421000_20001240002d0000,
     True.intro⟩

public theorem win_2846401000_1240002e0000 : Winning 26 0x2846401000 0x1240002e0000 :=
  nodePacked 16 0 false
    [(0xdf7ced95b9900fed, .force 13 49 (.fork 15 14 48)),
    (0x200020000e000, .force 52 7 (.force 24 27 (.force 20 28 (.fork 36 4 48)))),
    (0x1000000000000, .force 13 49 (.force 14 15 (.force 24 27 (.force 28 20 (.force 46 62 (.fork 29 31 63))))))]
    [1, 4, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411000_1240002e0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411000_1240002e0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411000_801240002e0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411000_20001240002e0000,
     True.intro⟩

public theorem win_2846401000_801240002c0000 : Winning 26 0x2846401000 0x801240002c0000 :=
  nodePacked 4 0 false
    [(0xdf6eed07b000ef6d, .force 52 7 (.force 36 20 (.fork 24 27 48))),
    (0x11009009900080, .force 8 0 (.force 13 49 (.force 14 15 (.force 42 59 (.fork 62 2 46)))))]
    [1, 16, 17, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401010_801240002c0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401010_801240002d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401010_801240002e0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401010_20801240002c0000,
     True.intro⟩

public theorem win_2846401000_20001240002c0000 : Winning 26 0x2846401000 0x20001240002c0000 :=
  nodePacked 1 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x8000, .force 24 27 (.force 13 49 (.force 9 5 (.force 3 6 (.force 0 2 (.force 36 48 (.force 52 7 (.fork 4 8 20)))))))),
    (0x1001009000000, .force 7 52 (.force 13 49 (.force 9 5 (.force 3 6 (.fork 15 11 14)))))]
    [4, 16, 17, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401002_20001240002c0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401002_20001240002d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401002_20001240002e0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401002_20801240002c0000,
     True.intro⟩

public theorem win_2888408010_80124000a00002 : Winning 26 0x2888408010 0x80124000a00002 :=
  nodePacked 61 0 false
    [(0x57776517751f6fed, .force 39 51 (.fork 47 43 63)),
    (0x8808888002001000, .force 7 52 (.force 5 6 (.force 48 26 (.force 0 10 (.force 32 16 (.force 33 34 (.fork 3 11 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2888408010_8012c000200002 : Winning 26 0x2888408010 0x8012c000200002 :=
  nodePacked 61 0 false
    [(0xdf07ed1777177765, .force 7 52 (.force 19 23 (.fork 3 11 51))),
    (0x78000000000888, .force 23 19 (.force 63 47 (.force 60 62 (.force 26 48 (.fork 30 18 45))))),
    (0x880000, .force 7 52 (.force 63 47 (.force 60 62 (.force 26 48 (.fork 30 18 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2888408010_2080124000a00000 : Winning 26 0x2888408010 0x2080124000a00000 :=
  nodePacked 1 0 false
    [(0x57776517751f6fed, .force 39 51 (.fork 47 43 63)),
    (0x8808888002001000, .force 7 52 (.force 5 6 (.force 0 10 (.fork 3 2 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2888408010_208012c000200000 : Winning 26 0x2888408010 0x208012c000200000 :=
  nodePacked 1 0 false
    [(0xdf7eed0760176f6d, .force 26 48 (.force 25 24 (.fork 19 23 28))),
    (0x80, .force 23 19 (.force 26 48 (.force 25 24 (.force 13 49 (.force 5 9 (.force 12 14 (.fork 0 8 10))))))),
    (0x1001017881000, .force 7 52 (.force 5 6 (.force 0 10 (.fork 3 2 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28c2008010_80124020200002 : Winning 26 0x28c2008010 0x80124020200002 :=
  nodePacked 61 0 false
    [(0xf7f0d971ddf7fed, .force 63 47 (.fork 60 45 62)),
    (0xd000e00000000000, .force 26 48 (.force 27 24 (.force 19 23 (.fork 22 18 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28c2008010_2080124020200000 : Winning 26 0x28c2008010 0x2080124020200000 :=
  nodePacked 1 0 false
    [(0x222000000006f21, .force 45 60 (.force 26 48 (.force 22 18 (.force 27 24 (.fork 19 23 28))))),
    (0xdd5ded971ddf00cc, .force 13 49 (.force 5 9 (.force 0 10 (.fork 12 8 14)))),
    (0x1000, .force 13 49 (.force 5 9 (.force 0 10 (.force 3 2 (.fork 7 6 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2982420000_900000009000b : Winning 26 0x2982420000 0x900000009000b :=
  nodePacked 2 4 false
    [(0xbff07bd07db4fff0, .force 33 34 (.fork 42 47 62)),
    (0x4004840400000000, .force 49 13 (.force 7 52 (.force 21 29 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420004_900020009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420004_b00000009000b,
     True.intro⟩

public theorem win_2982420000_900000009000d : Winning 26 0x2982420000 0x900000009000d :=
  nodePacked 1 4 false
    [(0xfff4ffd47db0dff0, .fork 49 13 33),
    (0x42000, .fork 33 34 49)]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420002_900020009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420002_b00000009000d,
     True.intro⟩

public theorem win_2982420000_9000200090009 : Winning 26 0x2982420000 0x9000200090009 :=
  nodePacked 18 1 false
    [(0xfff4ffd40990dff0, .force 49 13 (.force 30 26 (.fork 29 21 28))),
    (0x54002000, .force 7 52 (.force 47 42 (.force 39 43 (.force 23 55 (.fork 21 20 29))))),
    (0x20200000, .force 7 52 (.force 42 47 (.force 2 62 (.force 50 34 (.force 26 30 (.force 10 58 (.fork 14 6 38)))))))]
    [1, 2, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982460000_900020009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982460000_900020009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982460000_b000200090009,
     True.intro⟩

public theorem win_2982420000_b000000090009 : Winning 26 0x2982420000 0xb000000090009 :=
  nodePacked 50 1 false
    [(0xbff07bd07db0fff0, .force 42 47 (.force 2 62 (.fork 34 18 33))),
    (0x4000000000040000, .force 33 34 (.force 41 45 (.force 42 47 (.force 44 38 (.fork 40 36 43))))),
    (0x840400000000, .force 21 29 (.force 53 5 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))]
    [1, 2, 33] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20914220004_b00000009000b,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20914220004_d00000009000b,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20914220004_900020009000b,
     True.intro⟩

public theorem win_2a12000009_1048124000001000 : Winning 26 0x2a12000009 0x1048124000001000 :=
  nodePacked 57 1 false
    [(0xedb6ed90edbaefb6, .force 48 18 (.fork 32 16 34)),
    (0x1000500050040, .force 22 19 (.force 1 2 (.fork 49 13 17)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_500840a011_b002007001000,
     True.intro⟩

public theorem win_2a12000009_1208124000001000 : Winning 26 0x2a12000009 0x1208124000001000 :=
  nodePacked 54 1 false
    [(0xedb6ed90edfaeff6, .force 48 18 (.fork 32 16 34)),
    (0x1000500050000, .force 1 2 (.fork 49 13 17))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c22000009_8000444000201010 : Winning 26 0x2c22000009 0x8000444000201010 :=
  nodePacked 55 1 false
    [(0x7f77bb93ddd5efe6, .fork 51 17 19),
    (0x80000000a0000, .force 33 32 (.force 13 49 (.fork 45 41 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c22000009_8080444000201000 : Winning 26 0x2c22000009 0x8080444000201000 :=
  nodePacked 4 1 false
    [(0x7f77bb93ddd5efe6, .fork 51 17 19),
    (0xa0000, .force 13 49 (.force 33 32 (.fork 45 41 61)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22000019_8088444000201000,
     True.intro⟩

public theorem win_5004202081_12002003480000 : Winning 26 0x5004202081 0x12002003480000 :=
  nodePacked 28 1 false
    [(0x7be0fb8fe8970b5e, .force 14 50 (.force 15 12 (.force 10 5 (.fork 42 58 63)))),
    (0x8400040000008420, .force 16 31 (.force 4 55 (.force 32 48 (.force 44 40 (.fork 12 8 60))))),
    (0xd000000005000, .force 4 55 (.force 5 6 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004202081_12002013400000 : Winning 26 0x5004202081 0x12002013400000 :=
  nodePacked 19 1 false
    [(0xff6dff0f6006df6e, .force 55 4 (.force 23 39 (.fork 31 16 27))),
    (0x80000000100010, .force 16 31 (.force 17 18 (.force 42 63 (.fork 34 46 51)))),
    (0x8088800000, .force 14 50 (.force 12 15 (.fork 4 8 55)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004282081_12002013410000,
     True.intro⟩

public theorem win_5004208028_d00000b001000 : Winning 26 0x5004208028 0xd00000b001000 :=
  nodePacked 49 0 false
    [(0xffd0ff0ff0df6fd7, .fork 37 39 53),
    (0x2000a000000000, .force 4 55 (.fork 7 6 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004282001_2002013400080 : Winning 26 0x5004282001 0x2002013400080 :=
  nodePacked 52 1 false
    [(0xff6dff8fe886df6e, .fork 4 20 55),
    (0x80000000100010, .force 16 31 (.force 17 18 (.force 34 51 (.fork 42 46 63)))),
    (0x10000, .force 20 4 (.force 14 50 (.force 42 63 (.force 10 58 (.fork 15 5 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004282001_2002013410000 : Winning 26 0x5004282001 0x2002013410000 :=
  nodePacked 20 1 false
    [(0xff6dff8fe886df6e, .fork 4 52 55),
    (0x80000000000010, .force 42 63 (.force 10 58 (.force 15 5 (.fork 14 12 50)))),
    (0x80, .force 52 4 (.force 40 60 (.force 44 32 (.force 41 35 (.fork 42 43 63)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004382001_12002013410000,
     True.intro⟩

end TicTacToe.Qubic
