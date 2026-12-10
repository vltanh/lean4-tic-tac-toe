module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_30600a0480029_100000020e270402 : Winning 22 0x30600a0480029 0x100000020e270402 :=
  nodePacked 24 2 false
    [(0xeff0f9f55090fbd4, .fork 51 35 50),
    (0xc000800000000, .force 43 40 (.force 63 23 (.fork 12 36 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_30600a1400029_100000020e270402 : Winning 22 0x30600a1400029 0x100000020e270402 :=
  nodePacked 19 2 false
    [(0xeff0f9f55090fbd4, .fork 51 35 50),
    (0xc000800000000, .force 43 40 (.force 63 23 (.fork 12 36 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_30600a1400029_100000020e2b0402 : Winning 22 0x30600a1400029 0x100000020e2b0402 :=
  nodePacked 18 2 false
    [(0xe00c000400000004, .force 12 36 (.force 4 8 (.fork 6 7 9))),
    (0xff0f9f95090fbd0, .force 2 62 (.fork 50 34 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_30600a8400029_10000002072b0402 : Winning 22 0x30600a8400029 0x10000002072b0402 :=
  nodePacked 18 2 false
    [(0x424c004400101004, .force 28 30 (.force 43 40 (.force 11 59 (.force 15 7 (.fork 63 23 47))))),
    (0xadb0f9b94080ebd0, .force 50 51 (.fork 2 34 62))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8440029_10000002172b0402,
     True.intro⟩

public theorem win_30600a8400029_1000000217230402 : Winning 22 0x30600a8400029 0x1000000217230402 :=
  nodePacked 20 2 false
    [(0xeff0e9f54004ebd4, .force 19 23 (.fork 51 35 50)),
    (0xc000800800000, .force 43 40 (.force 11 59 (.force 7 15 (.force 4 6 (.fork 52 36 37)))))]
    [12, 19, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8500029_1000000217231402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8500029_10000002172b0402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8500029_1000100217230402,
     True.intro⟩

public theorem win_3084014689000_8088003082842008 : Winning 22 0x3084014689000 0x8088003082842008 :=
  nodePacked 59 0 false
    [(0x6674e50761134777, .force 11 27 (.force 41 56 (.fork 44 35 60))),
    (0x100020008000800, .force 14 50 (.force 6 54 (.force 2 10 (.force 62 42 (.force 30 46 (.fork 60 44 45)))))),
    (0x1000100800000000, .force 54 6 (.force 50 14 (.force 11 27 (.force 56 41 (.fork 58 57 62)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_901401468a100_101200a042111011,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_901401468a100_100200b042111011,
     True.intro⟩

public theorem win_3084014689000_9008003082842008 : Winning 22 0x3084014689000 0x9008003082842008 :=
  nodePacked 42 0 false
    [(0x330f38f69130bb3, .force 54 6 (.force 50 14 (.fork 58 10 62))),
    (0x4000000004044, .force 10 58 (.force 0 5 (.fork 4 8 55))),
    (0xc00000000000400, .force 55 4 (.force 41 40 (.force 61 1 (.force 53 57 (.fork 54 6 52))))),
    (0x2000000000000000, .force 62 2 (.force 50 14 (.fork 54 6 58)))]
    [54, 55, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c4014689000_9048003082842008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c4014689000_9088003082842008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c4014689000_d008003082842008,
     True.intro⟩

public theorem win_30c0000609241_8040022202802128 : Winning 22 0x30c0000609241 0x8040022202802128 :=
  nodePacked 45 1 false
    [(0xdb4d1dc391a4c96, .force 30 60 (.force 26 18 (.fork 16 31 32))),
    (0x1000000140010000, .force 51 50 (.force 34 17 (.force 39 27 (.force 47 35 (.fork 46 38 44))))),
    (0x6208000084040000, .force 32 16 (.force 60 30 (.force 40 20 (.fork 36 24 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_30c0000609241_8040222002802128 : Winning 22 0x30c0000609241 0x8040222002802128 :=
  nodePacked 33 1 false
    [(0x8000400020002, .force 16 32 (.force 26 31 (.force 10 58 (.fork 2 14 62)))),
    (0x5fb0d1d9dd1d4c94, .force 17 1 (.fork 51 34 50)),
    (0x4000000000000, .force 17 1 (.force 32 16 (.fork 34 35 51)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c0200609241_8040222022802128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c0200609241_a040222002802128,
     True.intro⟩

public theorem win_3264010009088_b000002402482840 : Winning 22 0x3264010009088 0xb000002402482840 :=
  nodePacked 62 0 false
    [(0xffcc080e0b74737, .force 36 24 (.force 44 35 (.fork 40 32 43))),
    (0x191b09000000, .force 50 51 (.force 26 14 (.fork 58 10 54))),
    (0x4000000, .force 44 35 (.force 40 43 (.fork 36 24 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3264010009088_d000002402482840 : Winning 22 0x3264010009088 0xd000002402482840 :=
  nodePacked 61 0 false
    [(0xfdcd999cd014715, .force 1 21 (.fork 33 17 18)),
    (0x20000220b60022, .force 36 24 (.force 40 43 (.fork 44 32 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3800024609101_b000042182002410 : Winning 22 0x3800024609101 0xb000042182002410 :=
  nodePacked 62 1 false
    [(0x3307b9e599f0aae, .force 50 51 (.force 54 58 (.fork 38 6 14))),
    (0xcc0004000004040, .force 18 30 (.force 33 3 (.force 51 50 (.fork 17 1 34)))),
    (0xc000000000000, .force 24 36 (.force 18 30 (.force 3 33 (.force 11 7 (.fork 56 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3800024609101_d000042182002410 : Winning 22 0x3800024609101 0xd000042182002410 :=
  nodePacked 61 1 false
    [(0x2, .force 18 30 (.force 3 33 (.force 51 50 (.force 39 27 (.fork 35 19 43))))),
    (0xefc78ce589f40cc, .force 41 1 (.force 56 11 (.fork 24 36 40))),
    (0x100031001000a20, .force 51 50 (.force 18 30 (.force 17 34 (.fork 33 1 3))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3824804405100_804143302002008 : Winning 22 0x3824804405100 0x804143302002008 :=
  nodePacked 40 0 false
    [(0xf6f86884f8bf86f7, .fork 56 11 24),
    (0x100000001000800, .force 0 4 (.force 6 54 (.force 10 2 (.force 15 5 (.force 20 60 (.force 21 23 (.fork 31 16 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3834804405000_4143302002108 : Winning 22 0x3834804405000 0x4143302002108 :=
  nodePacked 59 0 false
    [(0xf6f86004f1bf86f7, .force 43 39 (.fork 11 27 56)),
    (0x100088008000800, .force 30 18 (.force 46 62 (.force 63 29 (.force 55 51 (.force 54 6 (.fork 53 52 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3834804405000_804143302002008 : Winning 22 0x3834804405000 0x804143302002008 :=
  nodePacked 8 0 false
    [(0xf6f86884f8bf86f7, .fork 56 11 24),
    (0x100000001000800, .force 0 4 (.force 6 54 (.force 10 2 (.force 15 5 (.force 20 60 (.force 21 23 (.fork 31 16 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3842802205800_8104525104002000 : Winning 22 0x3842802205800 0x8104525104002000 :=
  nodePacked 40 0 false
    [(0x76f82006f1df86ff, .force 43 39 (.fork 59 8 27)),
    (0x800088008000100, .force 17 29 (.force 33 1 (.force 3 18 (.force 7 15 (.force 5 53 (.fork 6 4 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9240020500851_1080004042a28088 : Winning 22 0x9240020500851 0x1080004042a28088 :=
  nodePacked 39 1 false
    [(0x6f66d32f9c0d6626, .force 12 8 (.fork 36 24 52)),
    (0x10001001001100, .force 2 62 (.force 14 10 (.force 32 16 (.force 37 47 (.force 33 41 (.force 50 49 (.fork 34 18 35)))))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9248020500851_1080084042a28088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9248020500851_9080004042a28088,
     True.intro⟩

public theorem win_9240020500851_108000c042228088 : Winning 22 0x9240020500851 0x108000c042228088 :=
  nodePacked 23 1 false
    [(0xef06db2f9c0d6626, .force 36 52 (.fork 12 8 24)),
    (0x70000001001100, .force 2 62 (.force 14 10 (.force 32 16 (.force 37 47 (.force 33 41 (.force 50 49 (.fork 34 18 35)))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9240020d00851_108000d042228088,
     True.intro⟩

public theorem win_12804004081321_421124020d4 : Winning 22 0x12804004081321 0x421124020d4 :=
  nodePacked 62 1 false
    [(0xbfed7b9ee9b7400a, .fork 10 11 15),
    (0x400, .force 14 50 (.force 46 30 (.force 44 45 (.force 41 35 (.force 56 11 (.force 60 48 (.fork 63 29 61))))))),
    (0x800, .force 14 50 (.force 15 10 (.force 63 31 (.fork 46 29 30)))),
    (0x8000, .force 14 50 (.force 46 30 (.force 11 10 (.force 41 56 (.fork 44 35 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12804004081321_421124024d0 : Winning 22 0x12804004081321 0x421124024d0 :=
  nodePacked 2 1 false
    [(0xffe07b9ae9b1880a, .force 50 14 (.force 34 18 (.fork 51 17 48))),
    (0x4000400064000, .force 3 1 (.force 35 51 (.force 41 44 (.force 56 11 (.force 60 48 (.fork 40 20 24)))))),
    (0x9000000000000, .force 50 14 (.force 18 34 (.force 17 16 (.fork 1 3 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12804004081321_40000421124020d0 : Winning 22 0x12804004081321 0x40000421124020d0 :=
  nodePacked 2 1 false
    [(0xbfed7b9ee9b7400a, .fork 10 11 15),
    (0x8c00, .force 3 1 (.force 51 35 (.fork 50 14 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1280401020060d_421024821a2 : Winning 22 0x1280401020060d 0x421024821a2 :=
  nodePacked 59 4 false
    [(0xf7ed7b9eed978810, .fork 6 12 14),
    (0x40, .force 4 55 (.force 20 36 (.force 16 24 (.force 26 31 (.force 50 14 (.force 48 51 (.fork 60 40 56))))))),
    (0x1000, .force 4 55 (.force 20 36 (.force 14 6 (.force 26 50 (.fork 16 24 31))))),
    (0x4000, .force 4 55 (.force 12 6 (.force 60 44 (.fork 20 36 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18066024018100_1101010502220401 : Winning 22 0x18066024018100 0x1101010502220401 :=
  nodePacked 20 1 false
    [(0xeee6f800d9cc7aee, .fork 36 4 39),
    (0x800000010, .force 33 45 (.fork 39 27 36)),
    (0x200000000, .force 35 44 (.fork 36 4 39)),
    (0x9000000000, .force 44 35 (.force 33 45 (.force 22 7 (.force 30 18 (.fork 28 24 31)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
