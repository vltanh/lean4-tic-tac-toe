module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2007510a48100_90088024b1011 : Winning 21 0x2007510a48100 0x90088024b1011 :=
  nodePacked 3 1 false
    [(0x7354a002cd106ee6, .force 43 63 (.force 40 44 (.fork 42 41 46))),
    (0x8ca0440020000000, .force 11 7 (.force 40 44 (.force 56 24 (.force 26 41 (.fork 50 2 14))))),
    (0x190000000000, .force 47 42 (.force 31 63 (.force 29 30 (.force 53 5 (.force 61 57 (.force 45 13 (.fork 41 1 33))))))),
    (0x20000000000, .force 43 63 (.force 40 44 (.fork 42 46 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007540a88100_9008204471011 : Winning 21 0x2007540a88100 0x9008204471011 :=
  nodePacked 3 1 false
    [(0xfff43b08bb106ee6, .fork 42 46 47),
    (0xc40000000000, .force 11 7 (.force 27 31 (.fork 43 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201100060941b_11100060010023a4 : Winning 21 0x201100060941b 0x11100060010023a4 :=
  nodePacked 48 6 false
    [(0xeeecee8efe9e4840, .fork 32 16 44),
    (0x100100010000, .fork 33 17 18)]
    [] (by decide +kernel)
    True.intro

public theorem win_20110442a1181_100420b2502014 : Winning 21 0x20110442a1181 0x100420b2502014 :=
  nodePacked 62 1 false
    [(0x9eec5ace0885ce6a, .fork 24 48 56),
    (0x100000001000000, .force 16 18 (.fork 32 44 48)),
    (0x1800000000000, .force 32 44 (.force 33 1 (.fork 34 35 51)))]
    [32, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1280c01030060d_80042102c821a2,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1280c01030060d_8004210ac820a2,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1280c01030060d_80042182c820a2,
     True.intro⟩

public theorem win_20110442a1181_100421b2502010 : Winning 21 0x20110442a1181 0x100421b2502010 :=
  nodePacked 47 1 false
    [(0x9eec5ace0885ce6a, .fork 24 48 56),
    (0x101000001000000, .force 16 18 (.force 51 34 (.force 3 35 (.force 33 1 (.force 9 6 (.fork 11 10 15))))))]
    [2, 45, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2424318808188_800bc2002482804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2424318808188_800bc2022482800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2424318808188_2800bc2002482800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2424318808188_4800bc2002482800,
     True.intro⟩

public theorem win_20110442a1181_102420b2502010 : Winning 21 0x20110442a1181 0x102420b2502010 :=
  nodePacked 61 1 false
    [(0x9eec58cc0885ce6a, .fork 24 48 56),
    (0x101000001000000, .force 16 18 (.fork 1 33 41)),
    (0x200000000, .force 41 1 (.fork 24 48 56)),
    (0x20000000000, .force 33 1 (.fork 24 48 56))]
    [2, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_300849070060c_10480002088aa023,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_300849070060c_10080002488aa023,
     moveForcesPacked 32 44 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_30084d070060c_10082002288aa023),
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_300849070060c_12080002088aa023,
     True.intro⟩

public theorem win_20110442a1181_20100420b2502010 : Winning 21 0x20110442a1181 0x20100420b2502010 :=
  nodePacked 45 1 false
    [(0x9eec5ace0885ce6a, .fork 24 48 56),
    (0x100000001000000, .force 16 18 (.fork 32 44 48)),
    (0x1800000000000, .force 32 44 (.force 33 1 (.fork 34 35 51)))]
    [2, 32, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22110442a1181_20100420b2502014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22110442a1181_20100421b2502010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22110442a1181_60100420b2502010,
     True.intro⟩

public theorem win_20110442a1181_40100420b2502010 : Winning 21 0x20110442a1181 0x40100420b2502010 :=
  nodePacked 2 1 false
    [(0x9eec5ace0885ce6a, .fork 24 48 56),
    (0x1000000, .force 16 18 (.fork 32 44 48)),
    (0x101800000000000, .force 32 44 (.fork 1 3 33))]
    [32, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20110442a1185_40100421b2502010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20110442a1185_40102420b2502010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20110442a1185_60100420b2502010,
     True.intro⟩

public theorem win_20202102181ca_20000020064e2a10 : Winning 21 0x20202102181ca 0x20000020064e2a10 :=
  nodePacked 30 0 false
    [(0x8000040000000005, .force 29 31 (.force 24 20 (.force 56 40 (.force 60 45 (.force 12 44 (.fork 48 36 52)))))),
    (0x4ffd59dc00905420, .force 31 29 (.force 45 60 (.force 63 47 (.fork 0 2 42)))),
    (0x1000800188000000, .force 24 20 (.force 40 56 (.force 0 2 (.fork 42 43 63)))),
    (0x20000000, .force 45 60 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0x200000000000, .force 29 31 (.force 0 2 (.force 24 20 (.force 40 56 (.fork 42 43 63)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202502181ca_20000020074e2a10,
     True.intro⟩

public theorem win_20202102181ca_20000020064e2a20 : Winning 21 0x20202102181ca 0x20000020064e2a20 :=
  nodePacked 30 0 false
    [(0x8000005, .force 24 20 (.force 40 56 (.force 31 29 (.force 45 60 (.force 63 47 (.fork 43 23 42)))))),
    (0x4000a0801010, .force 45 60 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0xcffd0ddd00104400, .force 29 31 (.force 60 45 (.force 12 44 (.fork 0 2 4)))),
    (0x1000b00000000000, .force 29 31 (.force 0 2 (.force 12 4 (.fork 63 42 46))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202502181ca_20000020074e2a20,
     True.intro⟩

public theorem win_20202102181ca_20000020224e2a10 : Winning 21 0x20202102181ca 0x20000020224e2a10 :=
  nodePacked 45 0 false
    [(0xc004040400000005, .force 60 30 (.force 26 31 (.force 12 44 (.force 24 20 (.force 56 40 (.fork 48 36 52)))))),
    (0x40000008c800420, .force 30 60 (.force 0 2 (.force 24 20 (.force 40 56 (.fork 42 43 63))))),
    (0x1bf9d9d941105000, .force 26 31 (.force 0 2 (.force 10 5 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202102181ca_20000020224e2a20 : Winning 21 0x20202102181ca 0x20000020224e2a20 :=
  nodePacked 45 0 false
    [(0x1004100400001011, .force 24 20 (.force 40 56 (.force 43 42 (.force 63 23 (.fork 31 26 47))))),
    (0x4, .force 20 24 (.force 60 30 (.force 26 31 (.force 12 44 (.fork 0 4 40))))),
    (0x8ff9c9d989904400, .force 0 2 (.force 12 4 (.fork 60 30 44))),
    (0x4000000, .force 30 60 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0x40000000, .force 26 31 (.force 20 24 (.force 0 2 (.force 12 4 (.fork 60 40 44))))),
    (0x4000040000000000, .force 20 24 (.force 60 30 (.force 26 31 (.force 12 44 (.fork 0 2 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202102181ca_20002020024e2a10 : Winning 21 0x20202102181ca 0x20002020024e2a10 :=
  nodePacked 29 0 false
    [(0xdffddddd09905425, .fork 31 26 30),
    (0x4000000, .force 30 31 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0x40000000, .force 26 31 (.force 0 2 (.force 10 5 (.fork 42 58 63)))),
    (0x80000000, .force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202102181ca_20002020024e2a20 : Winning 21 0x20202102181ca 0x20002020024e2a20 :=
  nodePacked 29 0 false
    [(0xdffddddd09905415, .fork 31 26 30),
    (0x4000000, .force 30 31 (.force 0 2 (.force 12 4 (.fork 63 42 46)))),
    (0x40000000, .force 26 31 (.force 0 2 (.force 12 4 (.fork 63 42 46)))),
    (0x80000000, .force 0 2 (.force 12 4 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202102281e8_20000020024c2e12 : Winning 21 0x20202102281e8 0x20000020024c2e12 :=
  nodePacked 42 0 false
    [(0x1, .force 43 40 (.force 23 63 (.force 39 55 (.force 35 47 (.force 34 32 (.fork 38 44 46)))))),
    (0x5ffdd0dd89115004, .force 43 40 (.fork 63 0 23)),
    (0x90000800000, .force 0 63 (.force 34 51 (.force 35 32 (.fork 38 44 46)))),
    (0x8000000000000000, .force 40 43 (.force 24 56 (.force 20 16 (.force 60 0 (.force 44 12 (.force 32 36 (.fork 35 34 38)))))))]
    [26, 29, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602102281e8_20000020064c2e12,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602102281e8_20000020224c2e12,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602102281e8_20000020424c2e12,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602102281e8_20002020024c2e12,
     True.intro⟩

public theorem win_20202102481c9_20010020224a2e00 : Winning 21 0x20202102481c9 0x20010020224a2e00 :=
  nodePacked 45 1 false
    [(0x2, .force 5 4 (.force 60 30 (.force 40 20 (.fork 42 43 63)))),
    (0xdffcddddcd914004, .fork 4 5 12),
    (0x1030, .force 1 2 (.force 60 30 (.force 40 20 (.fork 42 43 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202102481c9_20012020024a2e00 : Winning 21 0x20202102481c9 0x20012020024a2e00 :=
  nodePacked 29 1 false
    [(0x2, .force 5 4 (.force 31 30 (.fork 63 42 47))),
    (0xdffcddddcd914004, .fork 4 5 12),
    (0x1030, .force 1 2 (.force 31 30 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202302081ca_20002020024e2a10 : Winning 21 0x20202302081ca 0x20002020024e2a10 :=
  nodePacked 16 0 false
    [(0xdffddddd09905425, .fork 31 26 30),
    (0x4000000, .force 30 31 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0x40000000, .force 26 31 (.force 0 2 (.force 10 5 (.fork 42 58 63)))),
    (0x80000000, .force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202302081ca_20002020024e2a20 : Winning 21 0x20202302081ca 0x20002020024e2a20 :=
  nodePacked 16 0 false
    [(0xdffddddd09905415, .fork 31 26 30),
    (0x4000000, .force 30 31 (.force 0 2 (.force 12 4 (.fork 63 42 46)))),
    (0x40000000, .force 26 31 (.force 0 2 (.force 12 4 (.fork 63 42 46)))),
    (0x80000000, .force 0 2 (.force 12 4 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202302181c8_20002020024e2a20 : Winning 21 0x20202302181c8 0x20002020024e2a20 :=
  nodePacked 1 0 false
    [(0xdffddddd09905415, .fork 31 26 30),
    (0x4000000, .force 30 31 (.force 0 2 (.force 12 4 (.fork 63 42 46)))),
    (0x40000000, .force 26 31 (.force 0 2 (.force 12 4 (.fork 63 42 46)))),
    (0x80000000, .force 0 2 (.force 12 4 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202502081ca_20000020064e2a20 : Winning 21 0x20202502081ca 0x20000020064e2a20 :=
  nodePacked 16 0 false
    [(0x8000005, .force 24 20 (.force 40 56 (.force 31 29 (.force 45 60 (.force 63 47 (.fork 43 23 42)))))),
    (0x4000a0801010, .force 45 60 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0xcffd0ddd00104400, .force 29 31 (.force 60 45 (.force 12 44 (.fork 0 2 4)))),
    (0x1000b00000000000, .force 29 31 (.force 0 2 (.force 12 4 (.fork 63 42 46))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202502181ca_20000020074e2a20,
     True.intro⟩

public theorem win_20202502181c8_20000020064e2a20 : Winning 21 0x20202502181c8 0x20000020064e2a20 :=
  nodePacked 1 0 false
    [(0x8000005, .force 24 20 (.force 40 56 (.force 31 29 (.force 45 60 (.force 63 47 (.fork 43 23 42)))))),
    (0x4000a0801010, .force 45 60 (.force 24 20 (.force 40 56 (.force 42 43 (.fork 0 2 63))))),
    (0xcffd0ddd00104400, .force 29 31 (.force 60 45 (.force 12 44 (.fork 0 2 4)))),
    (0x1000b00000000000, .force 29 31 (.force 0 2 (.force 12 4 (.fork 63 42 46))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202502181ca_20000020074e2a20,
     True.intro⟩

public theorem win_20202502181c8_20000020074c2a01 : Winning 21 0x20202502181c8 0x20000020074c2a01 :=
  nodePacked 27 1 false
    [(0x4000001002, .force 5 4 (.force 31 29 (.force 45 60 (.force 63 47 (.force 23 43 (.fork 39 51 55)))))),
    (0xdf75fd1900104404, .force 29 31 (.force 39 51 (.force 55 23 (.fork 4 5 38)))),
    (0x80000000000030, .force 1 17 (.force 29 31 (.force 51 39 (.force 50 48 (.force 60 45 (.force 12 44 (.force 46 63 (.force 54 57 (.fork 62 14 58))))))))),
    (0x8008400820000, .force 29 31 (.force 60 45 (.force 44 12 (.force 38 35 (.fork 4 5 55))))),
    (0xa0000000, .force 45 60 (.force 39 51 (.force 55 23 (.fork 4 5 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202502181c8_20000020074e2a00 : Winning 21 0x20202502181c8 0x20000020074e2a00 :=
  nodePacked 27 0 false
    [(0x11, .force 31 29 (.force 45 60 (.force 63 47 (.force 23 43 (.fork 39 51 55))))),
    (0x1000500080001002, .force 5 4 (.force 0 10 (.force 48 32 (.fork 51 39 50)))),
    (0xcffd0ddd00904404, .force 29 31 (.force 60 45 (.force 12 44 (.fork 4 0 5)))),
    (0x20000000, .force 45 60 (.force 39 51 (.force 55 23 (.fork 4 5 38)))),
    (0xa00000000000, .force 29 31 (.force 39 51 (.force 55 23 (.fork 4 5 38))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202582181c8_20000020074e2a20,
     True.intro⟩

public theorem win_20202512081c8_200000208e4c2a00 : Winning 21 0x20202512081c8 0x200000208e4c2a00 :=
  nodePacked 23 0 false
    [(0xefdd0dd00105415, .force 43 63 (.fork 40 42 56)),
    (0x2, .force 5 4 (.force 40 56 (.fork 43 42 63))),
    (0x20, .force 1 17 (.force 16 20 (.force 43 63 (.fork 40 42 56)))),
    (0x10000, .force 17 1 (.force 5 4 (.force 0 10 (.fork 63 42 43)))),
    (0xd100050000020000, .force 16 20 (.force 55 39 (.fork 4 5 38))),
    (0x20000000, .force 45 60 (.force 55 39 (.fork 4 5 38)))]
    [43, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020251a081c8_200008208e4c2a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020251a081c8_200020208e4c2a00,
     True.intro⟩

public theorem win_20202512081c8_200008200e4c2a00 : Winning 21 0x20202512081c8 0x200008200e4c2a00 :=
  nodePacked 59 0 false
    [(0x800001, .force 31 29 (.force 45 60 (.force 63 47 (.force 55 51 (.fork 4 5 38))))),
    (0x6, .force 5 4 (.force 0 10 (.force 40 56 (.fork 20 16 60)))),
    (0x20010, .force 16 20 (.force 31 29 (.force 45 60 (.force 63 47 (.force 51 55 (.force 48 50 (.fork 0 32 42))))))),
    (0x20, .force 1 17 (.force 16 20 (.force 0 2 (.force 48 32 (.fork 12 4 36))))),
    (0xd7fdd5dd00004400, .force 16 20 (.force 1 17 (.force 4 5 (.fork 0 2 12)))),
    (0x20101000, .force 45 60 (.force 5 4 (.force 0 10 (.fork 1 2 17)))),
    (0x10000, .force 17 1 (.force 5 4 (.force 40 56 (.force 0 10 (.fork 60 20 45)))))]
    [31, 45] (by decide +kernel)
    ⟨transportedSparse sym90 (by decide +kernel) (by decide +kernel) win_381e000124508_1800150004b071,
     moveForcesPacked 29 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym90 (by decide +kernel) (by decide +kernel) win_381e00012450c_1c00150004b071),
     True.intro⟩

public theorem win_20202512081c8_280000200e4c2a00 : Winning 21 0x20202512081c8 0x280000200e4c2a00 :=
  nodePacked 43 0 false
    [(0xd6fdd0dd00105407, .force 5 4 (.fork 40 42 56)),
    (0x20000010, .force 45 60 (.fork 40 42 56)),
    (0x20, .force 1 17 (.force 16 20 (.fork 40 42 56))),
    (0x10000, .force 17 1 (.force 5 4 (.fork 40 42 56))),
    (0x100050000020000, .force 16 20 (.force 63 23 (.fork 31 29 47))),
    (0x800000, .force 31 29 (.force 45 60 (.fork 40 42 56))),
    (0x80000000, .force 23 63 (.fork 40 42 56)),
    (0x200000000000, .force 29 31 (.force 23 63 (.fork 40 42 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20202582081c8_20000020074e2a00 : Winning 21 0x20202582081c8 0x20000020074e2a00 :=
  nodePacked 16 0 false
    [(0x11, .force 31 29 (.force 45 60 (.force 63 47 (.force 23 43 (.fork 39 51 55))))),
    (0x1000500080001002, .force 5 4 (.force 0 10 (.force 48 32 (.fork 51 39 50)))),
    (0xcffd0ddd00904404, .force 29 31 (.force 60 45 (.force 12 44 (.fork 4 0 5)))),
    (0x20000000, .force 45 60 (.force 39 51 (.force 55 23 (.fork 4 5 38)))),
    (0xa00000000000, .force 29 31 (.force 39 51 (.force 55 23 (.fork 4 5 38))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202582181c8_20000020074e2a20,
     True.intro⟩

public theorem win_20222210088e1_1120100000371a : Winning 21 0x20222210088e1 0x1120100000371a :=
  nodePacked 20 2 false
    [(0x6a0cddcdd0cd4004, .force 21 53 (.force 25 17 (.fork 26 27 56))),
    (0xc000000e220000, .force 28 16 (.force 31 30 (.force 47 63 (.force 42 32 (.fork 40 43 60))))),
    (0x8420000000000000, .force 16 28 (.force 26 56 (.force 60 40 (.force 25 27 (.fork 21 17 31))))),
    (0x100000000000000, .force 60 40 (.force 16 28 (.force 21 53 (.force 25 17 (.fork 26 27 31))))),
    (0x1000000000000000, .force 56 26 (.force 28 16 (.force 31 30 (.force 63 47 (.fork 21 42 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20222210088e1_11201000023718 : Winning 21 0x20222210088e1 0x11201000023718 :=
  nodePacked 20 1 false
    [(0x7000110100000002, .force 56 26 (.force 21 53 (.force 28 16 (.force 31 30 (.fork 63 42 47))))),
    (0xb0cc8ccdecd4004, .force 60 40 (.force 21 53 (.force 61 1 (.fork 63 42 62)))),
    (0x84e0040000200000, .force 26 56 (.force 60 40 (.force 25 27 (.force 28 16 (.force 30 31 (.fork 22 18 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20222211088c1_1120100000371a : Winning 21 0x20222211088c1 0x1120100000371a :=
  nodePacked 5 2 false
    [(0x6a0cddcdd0cd4004, .force 21 53 (.force 25 17 (.fork 26 27 56))),
    (0xc000000e220000, .force 28 16 (.force 31 30 (.force 47 63 (.force 42 32 (.fork 40 43 60))))),
    (0x8420000000000000, .force 16 28 (.force 26 56 (.force 60 40 (.force 25 27 (.fork 21 17 31))))),
    (0x100000000000000, .force 60 40 (.force 16 28 (.force 21 53 (.force 25 17 (.fork 26 27 31))))),
    (0x1000000000000000, .force 56 26 (.force 28 16 (.force 31 30 (.force 63 47 (.fork 21 42 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2022516048018_d0008010b3101 : Winning 21 0x2022516048018 0xd0008010b3101 :=
  nodePacked 36 1 false
    [(0xfff060c2e8f04ee6, .force 40 44 (.fork 42 43 47)),
    (0x9d0000000000, .force 56 11 (.fork 22 30 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024004264928_10c00040800b017 : Winning 21 0x2024004264928 0x10c00040800b017 :=
  nodePacked 39 6 false
    [(0xfef1fd3b73d006c0, .fork 16 19 31),
    (0x80090000, .fork 22 30 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2024004264928_10c00840000b017 : Winning 21 0x2024004264928 0x10c00840000b017 :=
  nodePacked 27 6 false
    [(0xeef1fd3bb39906c0, .fork 22 30 60),
    (0x1000000040400000, .fork 16 19 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_2024101109185_4010053002492010 : Winning 21 0x2024101109185 0x4010053002492010 :=
  nodePacked 28 1 false
    [(0x80a, .fork 44 35 60),
    (0xbfedf88eeca04660, .fork 3 1 11)]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024111109185_40100530024b2010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024111109185_40100530024d2010,
     True.intro⟩

public theorem win_2024101109185_4010053012412010 : Winning 21 0x2024101109185 0x4010053012412010 :=
  nodePacked 19 1 false
    [(0x2, .force 35 44 (.fork 3 11 51)),
    (0x8, .force 10 5 (.force 14 6 (.force 26 50 (.fork 11 9 56)))),
    (0xbfede886eca64660, .force 35 44 (.fork 3 1 11)),
    (0x800, .force 35 44 (.fork 3 1 51)),
    (0x100800000000, .force 10 5 (.force 14 6 (.force 26 50 (.fork 11 3 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2026018168009_d000082e90082 : Winning 21 0x2026018168009 0xd000082e90082 :=
  nodePacked 26 2 false
    [(0xeff0cd0020006f74, .force 39 36 (.force 44 35 (.force 45 33 (.fork 60 12 30)))),
    (0x1000301f01001000, .force 10 5 (.force 42 58 (.force 43 40 (.fork 11 56 59)))),
    (0x40000000, .force 39 36 (.force 44 35 (.force 45 33 (.fork 60 12 40))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202601c168009_d008082e90082,
     True.intro⟩

public theorem win_2026018168009_d008082e80082 : Winning 21 0x2026018168009 0xd008082e80082 :=
  nodePacked 55 2 false
    [(0xef70dc1d21007f74, .force 45 33 (.fork 60 30 40)),
    (0x10004000000, .force 16 24 (.force 45 33 (.force 44 35 (.fork 60 12 30)))),
    (0x200240000000, .force 60 40 (.fork 44 12 35))]
    [16, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14046081861009_b001014790014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14046081861009_800b001014710014,
     True.intro⟩

public theorem win_202850264c010_d0070040b1001 : Winning 21 0x202850264c010 0xd0070040b1001 :=
  nodePacked 24 1 false
    [(0x222000000000020a, .force 35 33 (.force 23 20 (.force 7 55 (.force 6 5 (.force 43 47 (.force 2 10 (.fork 42 40 62))))))),
    (0xddd0fd02f8902da4, .force 57 9 (.fork 61 1 53)),
    (0x800000040, .force 3 60 (.force 57 9 (.fork 61 1 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202850360c010_d0070040b1001 : Winning 21 0x202850360c010 0xd0070040b1001 :=
  nodePacked 18 1 false
    [(0x222000000000020a, .force 35 33 (.force 23 20 (.force 7 55 (.force 6 5 (.force 43 47 (.force 2 10 (.fork 42 40 62))))))),
    (0xddd0fd02f8902da4, .force 57 9 (.fork 61 1 53)),
    (0x800000040, .force 3 60 (.force 57 9 (.fork 61 1 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040204e09241_8040222022102128 : Winning 21 0x2040204e09241 0x8040222022102128 :=
  nodePacked 61 1 false
    [(0x1bb9d9ddd90f0892, .force 2 62 (.fork 10 14 58)),
    (0x4404000000004404, .force 17 1 (.force 18 30 (.fork 16 19 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040204e09241_a040222002102128 : Winning 21 0x2040204e09241 0xa040222002102128 :=
  nodePacked 29 1 false
    [(0xfbdd9dd090a4c96, .force 30 18 (.fork 31 16 28)),
    (0xd0050000, .force 10 58 (.fork 2 14 62)),
    (0x1000000000000000, .force 62 2 (.force 31 16 (.fork 30 18 28)))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040224e09241_e040222002102128,
     True.intro⟩

public theorem win_2040801c59021_800208e2a2408 : Winning 21 0x2040801c59021 0x800208e2a2408 :=
  nodePacked 29 1 false
    [(0xfff4fbc650104bd6, .fork 48 32 36),
    (0x1001100000000, .force 20 28 (.force 40 60 (.fork 8 4 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040801c59021_80020ae282408 : Winning 21 0x2040801c59021 0x80020ae282408 :=
  nodePacked 17 1 false
    [(0xdff4dbc600104bd6, .fork 48 32 36),
    (0x1001140000000, .force 28 20 (.force 4 8 (.force 6 7 (.force 38 54 (.fork 44 41 60)))))]
    [28, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040801c79021_80020be282408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040801c79021_82020ae282408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040801c79021_20080020ae282408,
     True.intro⟩

public theorem win_2043098425001_d004027310010 : Winning 21 0x2043098425001 0xd004027310010 :=
  nodePacked 55 1 false
    [(0xef706a8e408cafee, .force 32 47 (.fork 44 40 60)),
    (0x1000910100000000, .force 1 33 (.fork 2 3 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_204844300c049_d007004441084 : Winning 21 0x204844300c049 0xd007004441084 :=
  nodePacked 52 1 false
    [(0xfe00909b89b2f32, .force 60 45 (.force 62 46 (.fork 63 21 61))),
    (0x200000, .force 8 59 (.force 60 45 (.fork 40 20 56))),
    (0x20200000000, .force 62 46 (.force 63 21 (.fork 60 45 61))),
    (0xe000d00000000000, .force 60 45 (.force 40 20 (.fork 8 56 59))),
    (0x1000200000000000, .force 8 59 (.force 40 56 (.force 63 21 (.fork 43 23 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c88410108a_200d02000ae88000 : Winning 21 0x204c88410108a 0x200d02000ae88000 :=
  nodePacked 28 0 false
    [(0x4df0993301076d75, .force 29 30 (.fork 46 34 63)),
    (0x9000600460000000, .force 17 33 (.force 37 36 (.fork 47 32 43))),
    (0x200000000000000, .force 9 6 (.force 60 44 (.fork 0 2 40)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c89410108a_200d02000ae88200,
     True.intro⟩

public theorem win_204c88410108a_200d020018e88000 : Winning 21 0x204c88410108a 0x200d020018e88000 :=
  nodePacked 25 0 false
    [(0xdff0f90761074f75, .fork 37 13 36),
    (0x3000002000, .force 34 46 (.fork 33 17 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c886101088_d020018e88002 : Winning 21 0x204c886101088 0xd020018e88002 :=
  nodePacked 61 0 false
    [(0xdff0f90761074f75, .fork 37 13 36),
    (0x3000002000, .force 9 6 (.force 8 59 (.fork 10 11 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c886101088_200d020018e88000 : Winning 21 0x204c886101088 0x200d020018e88000 :=
  nodePacked 1 0 false
    [(0xdff0f90761074f75, .fork 37 13 36),
    (0x3000002000, .force 34 46 (.fork 33 17 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c894101088_d02000ae88002 : Winning 21 0x204c894101088 0xd02000ae88002 :=
  nodePacked 61 0 false
    [(0x4df0993301076d75, .force 29 30 (.fork 46 34 63)),
    (0x200, .force 57 53 (.force 37 36 (.fork 47 32 43))),
    (0x9200600440000000, .force 9 6 (.force 37 36 (.fork 47 32 43)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_92c0021500c18_9100432214001101,
     True.intro⟩

public theorem win_204c894101088_d02000ae88200 : Winning 21 0x204c894101088 0xd02000ae88200 :=
  nodePacked 57 0 false
    [(0x4df0993301076d75, .force 29 30 (.fork 46 34 63)),
    (0x2, .force 61 53 (.force 37 36 (.fork 47 32 43))),
    (0x9000600440000000, .force 37 36 (.fork 47 32 43))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_1c0610240ca002_110300e202220028,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_1c0610240ca002_110300e202220018,
     True.intro⟩

public theorem win_204c894101088_d02002ae88000 : Winning 21 0x204c894101088 0xd02002ae88000 :=
  nodePacked 17 0 false
    [(0xddf0b93041056d75, .force 34 46 (.fork 33 1 32)),
    (0x2000000100000000, .force 1 33 (.force 60 44 (.fork 0 2 40))),
    (0x200400600000000, .force 9 6 (.force 37 36 (.fork 47 32 43)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c894121088_d02002ae88002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c894121088_d02002ae88200,
     True.intro⟩

public theorem win_204c894101088_200d02000ae88000 : Winning 21 0x204c894101088 0x200d02000ae88000 :=
  nodePacked 1 0 false
    [(0x4df0993301076d75, .force 29 30 (.fork 46 34 63)),
    (0x9000600460000000, .force 17 33 (.force 37 36 (.fork 47 32 43))),
    (0x200000000000000, .force 9 6 (.force 60 44 (.fork 0 2 40)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c89410108a_200d02000ae88200,
     True.intro⟩

public theorem win_20600102085e8_6002483a13 : Winning 21 0x20600102085e8 0x6002483a13 :=
  nodePacked 51 2 false
    [(0x7775f01fe0174004, .force 39 27 (.force 23 55 (.fork 43 40 63))),
    (0x90008800000, .force 14 2 (.force 26 58 (.force 31 16 (.force 47 63 (.force 30 29 (.force 46 62 (.fork 45 44 60))))))),
    (0x800000005000000, .force 43 40 (.force 23 63 (.fork 39 27 55))),
    (0x8080000000000000, .force 26 58 (.force 16 31 (.force 24 20 (.fork 40 43 56))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_38200006017c1_4210700a83a,
     True.intro⟩

public theorem win_20600102085e8_8002002483a13 : Winning 21 0x20600102085e8 0x8002002483a13 :=
  nodePacked 38 2 false
    [(0x404000004024004, .force 34 46 (.force 35 44 (.force 43 40 (.force 47 39 (.fork 63 23 31))))),
    (0xfbf1f99be9950000, .force 14 2 (.fork 26 50 58))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640102085e8_8002402483a13,
     True.intro⟩

public theorem win_20602182084c8_2800082022482b00 : Winning 21 0x20602182084c8 0x2800082022482b00 :=
  nodePacked 45 0 false
    [(0x31, .force 1 17 (.force 51 39 (.fork 48 18 50))),
    (0xd7fdd1ddc5975006, .fork 5 0 4)]
    [] (by decide +kernel)
    True.intro

public theorem win_20602182084c8_2800282002482b00 : Winning 21 0x20602182084c8 0x2800282002482b00 :=
  nodePacked 29 0 false
    [(0x31, .force 1 17 (.force 31 30 (.fork 26 16 58))),
    (0xd7fdd1ddc5975006, .fork 5 0 4)]
    [] (by decide +kernel)
    True.intro

public theorem win_20602302084c8_2800282002482b00 : Winning 21 0x20602302084c8 0x2800282002482b00 :=
  nodePacked 27 0 false
    [(0x31, .force 1 17 (.force 31 30 (.fork 26 16 58))),
    (0xd7fdd1ddc5975006, .fork 5 0 4)]
    [] (by decide +kernel)
    True.intro

public theorem win_2060420509428_1048012002222281 : Winning 21 0x2060420509428 0x1048012002222281 :=
  nodePacked 57 1 false
    [(0x6db5b89bdd8d4956, .fork 46 38 63),
    (0x8000404000000000, .force 26 58 (.force 18 30 (.fork 2 50 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060420509428_1208012002222281 : Winning 21 0x2060420509428 0x1208012002222281 :=
  nodePacked 54 1 false
    [(0xedb5b89bdd8d4916, .fork 38 6 46),
    (0x404000000040, .force 62 2 (.fork 58 26 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_2064000529428_1000212022206281 : Winning 21 0x2064000529428 0x1000212022206281 :=
  nodePacked 61 1 false
    [(0x8bb9d89fd98d0912, .force 54 6 (.force 62 2 (.fork 58 26 50))),
    (0x4444000004000044, .force 33 1 (.force 35 44 (.fork 34 32 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2064000529428_3000012022206281 : Winning 21 0x2064000529428 0x3000012022206281 :=
  nodePacked 45 1 false
    [(0xffd0893dd8d0956, .force 46 34 (.fork 44 35 47)),
    (0x8000d00c00000000, .force 62 2 (.force 54 6 (.fork 58 26 50)))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20c0224609241_e000222002806128,
     True.intro⟩

public theorem win_2064014e01840_814000208210e088 : Winning 21 0x2064014e01840 0x814000208210e088 :=
  nodePacked 47 0 false
    [(0x6ebd6997690f0737, .fork 44 35 60),
    (0x1000100800000000, .force 4 55 (.force 10 58 (.fork 8 0 9)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
