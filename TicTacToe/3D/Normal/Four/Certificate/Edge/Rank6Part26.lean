module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002600028_20024800088000 : Winning 27 0x2002600028 0x20024800088000 :=
  nodePacked 44 0 false
    [(0xddcded95fd954d05, .force 13 49 (.force 9 1 (.force 6 12 (.fork 7 4 52)))),
    (0x2202000000002202, .force 7 52 (.force 4 6 (.force 23 20 (.force 63 43 (.force 42 0 (.force 59 8 (.fork 55 39 51))))))),
    (0x100002000210d0, .force 13 49 (.force 1 9 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_20124000088000 : Winning 27 0x2002600028 0x20124000088000 :=
  nodePacked 35 0 false
    [(0x7b0e65077d077f47, .force 7 52 (.force 23 20 (.force 43 63 (.fork 39 47 55)))),
    (0x10000000000090, .force 23 20 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 63 42 43))))),
    (0x84c1889080900000, .force 13 49 (.force 9 1 (.force 6 12 (.fork 7 4 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_20220040008080 : Winning 27 0x2002600028 0x20220040008080 :=
  nodePacked 60 0 false
    [(0xe0000c0000900005, .force 28 19 (.force 12 44 (.force 6 9 (.fork 38 51 54)))),
    (0xfdfd1dfbd0f7f52, .force 23 20 (.force 63 43 (.force 42 0 (.fork 62 2 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_120020000008880 : Winning 27 0x2002600028 0x120020000008880 :=
  nodePacked 26 0 false
    [(0xfedffddf60067757, .force 23 20 (.force 19 28 (.fork 27 24 31))),
    (0x99990000, .force 17 29 (.force 49 13 (.force 33 1 (.fork 18 30 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_1020000000100043 : Winning 27 0x2002600028 0x1020000000100043 :=
  nodePacked 40 2 false
    [(0xefd0eed0cc80cf94, .force 49 13 (.force 19 28 (.force 51 35 (.force 48 50 (.force 18 33 (.fork 17 16 29)))))),
    (0xe100d01003000, .force 17 29 (.force 7 52 (.force 15 11 (.force 48 26 (.force 18 33 (.fork 19 16 28)))))),
    (0x2100b0000, .force 7 52 (.force 15 11 (.force 49 13 (.force 48 26 (.force 51 50 (.force 39 27 (.fork 38 12 36))))))),
    (0x1000020040000, .force 13 49 (.force 19 28 (.force 51 35 (.force 12 38 (.force 15 14 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_1020200000008081 : Winning 27 0x2002600028 0x1020200000008081 :=
  nodePacked 30 1 false
    [(0xefdfdedf0d857f56, .force 28 19 (.fork 29 17 31)),
    (0x10020020000, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 18 31)))),
    (0x90080000, .force 17 29 (.force 18 26 (.force 33 48 (.fork 49 1 13))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a601020_2800800002a001,
     True.intro⟩

public theorem win_2002600028_1020200000008084 : Winning 27 0x2002600028 0x1020200000008084 :=
  nodePacked 30 0 false
    [(0xefdfdfdf0d957f53, .force 28 19 (.fork 29 17 31)),
    (0x20020000, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 18 31)))),
    (0x90080000, .force 17 29 (.force 18 26 (.force 33 48 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_1020200000108080 : Winning 27 0x2002600028 0x1020200000108080 :=
  nodePacked 30 0 false
    [(0xefdfdedf0d857f56, .force 28 19 (.fork 29 17 31)),
    (0x300a0000, .force 13 49 (.force 1 9 (.force 0 2 (.force 18 26 (.force 42 63 (.force 48 33 (.fork 32 16 47))))))),
    (0x80000000, .force 17 29 (.force 18 26 (.fork 19 16 28)))]
    [0, 40] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a601020_2800800002a001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a601020_2800840002a000,
     True.intro⟩

public theorem win_2002600028_1020220000008080 : Winning 27 0x2002600028 0x1020220000008080 :=
  nodePacked 30 0 false
    [(0xefdfdddf0d957f57, .force 28 19 (.fork 29 17 31)),
    (0xb00a0000, .force 13 49 (.force 1 9 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_1020240000008080 : Winning 27 0x2002600028 0x1020240000008080 :=
  nodePacked 30 0 false
    [(0xefdfdbdf0d957f57, .force 28 19 (.fork 29 17 31)),
    (0x20020000, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 18 31)))),
    (0x90080000, .force 17 29 (.force 18 26 (.force 33 48 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_400010a022 : Winning 27 0x2002600041 0x400010a022 :=
  nodePacked 9 2 false
    [(0x77effb8ffd8f4404, .force 12 3 (.force 8 4 (.fork 42 59 63))),
    (0x8810041000000998, .force 17 29 (.force 19 28 (.force 16 18 (.force 34 51 (.force 32 48 (.force 33 35 (.fork 41 45 57)))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600241_400010b022,
     True.intro⟩

public theorem win_2002600041_40100080a8 : Winning 27 0x2002600041 0x40100080a8 :=
  nodePacked 11 1 false
    [(0x6777701f65077616, .force 42 63 (.force 59 8 (.force 20 23 (.force 43 27 (.fork 40 41 60))))),
    (0x9800880000800100, .force 17 29 (.force 49 13 (.force 51 34 (.force 48 50 (.force 16 32 (.force 18 19 (.fork 26 30 31))))))),
    (0x88038088180000, .force 42 63 (.force 47 32 (.force 2 62 (.force 10 14 (.fork 8 9 59)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600841_440100080a8,
     True.intro⟩

public theorem win_2002600041_24800108020 : Winning 27 0x2002600041 0x24800108020 :=
  nodePacked 44 1 false
    [(0x677769976d876e86, .force 42 63 (.force 8 59 (.force 28 19 (.fork 12 4 60)))),
    (0x1888000090081118, .force 13 49 (.force 29 17 (.force 42 63 (.force 47 32 (.fork 45 46 61))))),
    (0x8000840000000000, .force 28 19 (.force 52 7 (.force 12 60 (.force 3 9 (.force 1 2 (.force 17 29 (.fork 49 13 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_44000828020 : Winning 27 0x2002600041 0x44000828020 :=
  nodePacked 20 1 false
    [(0xefffa08265006d96, .force 28 19 (.force 60 40 (.force 12 44 (.fork 3 9 41)))),
    (0x8, .force 28 19 (.force 16 24 (.force 48 32 (.force 60 40 (.fork 52 7 56))))),
    (0x21000001200, .force 28 19 (.force 16 24 (.force 48 32 (.force 52 7 (.fork 60 40 56))))),
    (0x1809980d0000, .force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41))))),
    (0x10000000000, .force 13 49 (.force 28 19 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 41 44))))))),
    (0x1000000000000000, .force 28 19 (.force 16 24 (.force 48 32 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.force 18 33 (.fork 26 30 31)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002620201_70020108020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002620201_e0020108020,
     True.intro⟩

public theorem win_2002600041_44004008420 : Winning 27 0x2002600041 0x44004008420 :=
  nodePacked 58 1 false
    [(0x2002200220022006, .force 20 23 (.force 60 40 (.force 28 19 (.force 12 44 (.fork 3 9 41))))),
    (0x1000020000000008, .force 19 28 (.force 49 13 (.force 17 29 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0xcbf99999d99d0b90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 17 29 (.force 34 51 (.force 19 28 (.force 16 18 (.force 32 48 (.force 33 35 (.fork 49 1 13)))))))]
    [14, 34, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_1400c600008_88000e0002800000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_1400c600008_80000e0002800200,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_1400c600008_82000e0002800000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_1400c600008_80000e0002800100,
     True.intro⟩

public theorem win_2002600041_44010008028 : Winning 27 0x2002600041 0x44010008028 :=
  nodePacked 51 1 false
    [(0xfff7bb9bcd9d7716, .fork 17 29 34),
    (0x800, .force 7 52 (.fork 17 29 34)),
    (0x20020000, .force 49 13 (.force 48 50 (.force 20 23 (.force 60 40 (.fork 52 7 56))))),
    (0x400000000000, .force 34 17 (.force 49 13 (.force 48 50 (.force 20 23 (.force 60 40 (.fork 52 7 56))))))]
    [7, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002648001_180400040a0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002648001_18040004020408,
     True.intro⟩

public theorem win_2002600041_44020808020 : Winning 27 0x2002600041 0x44020808020 :=
  nodePacked 51 1 false
    [(0x2000000000000006, .force 19 28 (.force 3 35 (.force 41 60 (.fork 9 12 57)))),
    (0x1000120800000008, .force 19 28 (.force 49 13 (.force 48 50 (.force 16 32 (.fork 17 18 34))))),
    (0xcff7a9930d177f90, .force 19 28 (.force 3 35 (.force 1 2 (.fork 41 60 61)))),
    (0x4000d0080000, .force 34 17 (.force 49 13 (.force 48 50 (.force 52 7 (.force 60 56 (.force 57 54 (.fork 41 3 9)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002648001_28040004820400,
     True.intro⟩

public theorem win_2002600041_44400008420 : Winning 27 0x2002600041 0x44400008420 :=
  nodePacked 46 1 false
    [(0xfbffbb9b00047b9e, .force 28 19 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0xd9990000, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20020000, .force 28 19 (.force 20 23 (.force 60 40 (.force 12 44 (.fork 3 9 41)))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600408_e0002001240,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600408_2000e0000001240,
     True.intro⟩

public theorem win_2002600041_44400018020 : Winning 27 0x2002600041 0x44400018020 :=
  nodePacked 46 1 false
    [(0x7f6fbb0bdd0c6606, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 29 17 63))))),
    (0x8, .force 28 19 (.force 20 23 (.force 60 40 (.force 12 44 (.fork 29 17 63))))),
    (0x8090009000900990, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 13 49 (.force 20 23 (.force 29 17 (.force 45 61 (.force 60 40 (.fork 41 3 33)))))),
    (0x20020000, .force 13 49 (.force 20 23 (.force 60 40 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 3 9 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_44400088020 : Winning 27 0x2002600041 0x44400088020 :=
  nodePacked 46 1 false
    [(0x7f6fbb0b55056606, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 29 17 63))))),
    (0x8, .force 13 49 (.force 20 23 (.force 29 17 (.force 63 12 (.force 61 45 (.fork 60 40 62)))))),
    (0x8090009088900990, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20021000, .force 20 23 (.force 60 40 (.force 52 7 (.force 48 56 (.force 16 32 (.force 24 28 (.fork 26 27 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_44400808020 : Winning 27 0x2002600041 0x44400808020 :=
  nodePacked 46 1 false
    [(0x6000200040002006, .force 28 19 (.force 29 17 (.force 12 63 (.force 60 44 (.fork 3 9 41))))),
    (0x20000000008, .force 13 49 (.force 28 19 (.force 29 17 (.force 45 61 (.force 44 47 (.fork 12 60 63)))))),
    (0xfff199b1d1d4d90, .force 29 17 (.force 12 63 (.force 3 9 (.force 41 60 (.fork 1 2 61))))),
    (0x8000800080000200, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 13 49 (.force 7 52 (.force 28 19 (.force 29 17 (.force 61 45 (.force 1 41 (.force 2 3 (.force 14 10 (.fork 30 31 62))))))))),
    (0x1000000000000000, .force 13 49 (.force 7 52 (.force 29 17 (.force 12 63 (.force 3 9 (.force 1 2 (.fork 61 41 45)))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600408_e0040801040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600408_e0040101040,
     True.intro⟩

public theorem win_2002600041_44410008020 : Winning 27 0x2002600041 0x44410008020 :=
  nodePacked 46 1 false
    [(0x7f6fbb0bcd0d6606, .force 52 7 (.force 20 23 (.force 4 36 (.force 12 8 (.fork 29 17 63))))),
    (0x8, .force 13 49 (.force 20 23 (.force 60 40 (.force 29 17 (.force 61 45 (.fork 63 12 62)))))),
    (0x8090009000900990, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 13 49 (.force 20 23 (.force 29 17 (.force 61 45 (.force 60 40 (.fork 41 1 3)))))),
    (0x20020000, .force 13 49 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_44480008020 : Winning 27 0x2002600041 0x44480008020 :=
  nodePacked 46 1 false
    [(0x7f6f3b0b55056606, .force 20 23 (.force 29 17 (.force 52 7 (.force 4 36 (.fork 12 8 63))))),
    (0x8, .force 13 49 (.force 7 52 (.force 20 23 (.force 29 17 (.force 60 40 (.force 61 45 (.fork 63 12 62))))))),
    (0x90009008980990, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20021000, .force 20 23 (.force 52 7 (.force 36 4 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 28 19 24)))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600408_1e0010001040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600408_10000e0010001040,
     True.intro⟩

public theorem win_2002600041_104800108020 : Winning 27 0x2002600041 0x104800108020 :=
  nodePacked 41 1 false
    [(0xedffed97fd8f6d96, .force 9 57 (.fork 3 12 60)),
    (0x1200000000001208, .force 1 61 (.force 17 29 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_4040000080a8 : Winning 27 0x2002600041 0x4040000080a8 :=
  nodePacked 11 1 false
    [(0xfff3bb1b40003716, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29))))),
    (0x8000000004000, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x400849d1f0000, .force 42 63 (.force 47 32 (.force 2 62 (.force 8 59 (.fork 10 9 14))))),
    (0x800000, .force 19 28 (.force 17 29 (.force 16 18 (.force 48 32 (.force 31 26 (.force 49 13 (.fork 51 34 50))))))),
    (0x20000000, .force 20 23 (.force 28 19 (.force 16 24 (.force 32 48 (.fork 42 47 63)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600841_4440000080a8,
     True.intro⟩

public theorem win_2002600041_444000008028 : Winning 27 0x2002600041 0x444000008028 :=
  nodePacked 34 1 false
    [(0xfff7bb9bdd9d7716, .fork 17 29 51),
    (0x800, .force 7 52 (.fork 17 29 51)),
    (0x20000, .force 20 23 (.force 60 40 (.force 28 19 (.force 16 24 (.force 48 32 (.fork 52 7 56)))))),
    (0x20000000, .force 17 51 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x8000000000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640401_4080400040a0008,
     True.intro⟩

public theorem win_2002600041_444000008420 : Winning 27 0x2002600041 0x444000008420 :=
  nodePacked 34 1 false
    [(0xfbf7bb9bd99d7b9e, .fork 17 29 51),
    (0x8000020020000, .force 20 23 (.force 28 19 (.force 60 40 (.force 12 44 (.fork 3 9 41)))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640401_408044404020000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640401_408440404020000,
     True.intro⟩

public theorem win_2002600041_444000018020 : Winning 27 0x2002600041 0x444000018020 :=
  nodePacked 34 1 false
    [(0xfff7bb9bdd9c7f9e, .fork 17 29 51),
    (0x8000020020000, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_444000088020 : Winning 27 0x2002600041 0x444000088020 :=
  nodePacked 34 1 false
    [(0xfff7bb9bdd957f9e, .fork 17 29 51),
    (0x8000020020000, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_444000808020 : Winning 27 0x2002600041 0x444000808020 :=
  nodePacked 34 1 false
    [(0xfff7bb9bdd1d7f9e, .fork 17 29 51),
    (0x20000000, .force 17 51 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x8000000000000, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640401_408040004820020,
     True.intro⟩

public theorem win_2002600041_444010008020 : Winning 27 0x2002600041 0x444010008020 :=
  nodePacked 34 1 false
    [(0xfff7bb9bcd9d7f9e, .fork 17 29 51),
    (0x8000020020000, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_444080008020 : Winning 27 0x2002600041 0x444080008020 :=
  nodePacked 34 1 false
    [(0x7ff73b9b5d9d7f9e, .fork 17 29 51),
    (0x8000020020000, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640401_c88040004020000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002640401_8488040004020000,
     True.intro⟩

public theorem win_2002600041_844080008020 : Winning 27 0x2002600041 0x844080008020 :=
  nodePacked 63 1 false
    [(0x700003000808000a, .force 7 52 (.force 23 20 (.force 55 39 (.force 51 59 (.fork 17 29 34))))),
    (0xfff309b75077f94, .force 20 23 (.force 60 40 (.force 61 62 (.fork 41 1 3)))),
    (0x80000900000, .force 13 49 (.force 29 17 (.force 61 45 (.force 60 62 (.fork 41 1 3)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1026000208040_144410021,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1026000208040_104450021,
     True.intro⟩

public theorem win_2002600041_1004000050028 : Winning 27 0x2002600041 0x1004000050028 :=
  nodePacked 33 1 false
    [(0x2000020022002, .force 19 28 (.force 20 23 (.force 40 60 (.force 41 45 (.fork 42 43 63))))),
    (0xfffcff9ddd98df94, .force 17 29 (.fork 49 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_1004200010028 : Winning 27 0x2002600041 0x1004200010028 :=
  nodePacked 18 1 false
    [(0xa0008b00a0002, .force 26 30 (.force 42 63 (.force 2 62 (.fork 10 14 58)))),
    (0xfff4ff950990ff94, .force 28 19 (.force 29 17 (.fork 30 26 31))),
    (0x44000000, .force 17 29 (.force 42 63 (.force 2 62 (.fork 34 50 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_800400000b020 : Winning 27 0x2002600041 0x800400000b020 :=
  nodePacked 14 1 false
    [(0xc000040000000404, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x3ff7fb1ff59f0998, .force 2 10 (.fork 42 62 63))]
    [1, 9, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a01_10000200000080b8,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a01_10000200000080e8,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a01_10000200400080a8,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600a01_10002200000080a8,
     True.intro⟩

public theorem win_2002600041_8004000081018 : Winning 27 0x2002600041 0x8004000081018 :=
  nodePacked 35 1 false
    [(0x77673306dd07ef26, .force 7 52 (.force 42 63 (.force 47 32 (.force 39 43 (.fork 23 20 55))))),
    (0x8890cc9100900080, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_8004008009020 : Winning 27 0x2002600041 0x8004008009020 :=
  nodePacked 39 1 false
    [(0xff60ff1ff50f4f1e, .force 13 49 (.force 7 52 (.fork 23 20 55))),
    (0x97000000900080, .force 42 63 (.force 59 8 (.force 2 62 (.force 3 1 (.force 47 32 (.force 43 35 (.fork 41 40 60)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a640001_b008004028000,
     True.intro⟩

public theorem win_2002600041_800c000009020 : Winning 27 0x2002600041 0x800c000009020 :=
  nodePacked 27 1 false
    [(0xfff7ff1f65070f9e, .force 23 20 (.fork 19 28 31)),
    (0x80004000, .force 13 49 (.force 20 23 (.force 28 19 (.fork 24 16 26)))),
    (0x10980000, .force 26 24 (.force 42 63 (.force 10 58 (.fork 2 14 62))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600041_800c00000b020,
     True.intro⟩

public theorem win_2002600041_28004020080008 : Winning 27 0x2002600041 0x28004020080008 :=
  nodePacked 35 1 false
    [(0x7707bb97dd97ee06, .force 7 52 (.force 4 5 (.force 8 12 (.fork 42 59 63)))),
    (0x500000000001b0, .force 42 63 (.force 47 32 (.force 43 39 (.force 40 41 (.fork 20 23 60))))),
    (0x800440000001000, .force 49 13 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 26 15 31))))))),
    (0x80000000000000, .force 49 13 (.force 42 63 (.force 59 8 (.force 2 62 (.force 10 14 (.force 15 5 (.fork 26 48 58))))))),
    (0x8000000000000000, .force 7 52 (.force 5 4 (.force 10 15 (.force 2 14 (.force 42 62 (.force 13 49 (.force 9 1 (.fork 8 11 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_400044000008420 : Winning 27 0x2002600041 0x400044000008420 :=
  nodePacked 26 1 false
    [(0xfbffbb9b60067b9e, .force 23 20 (.force 19 28 (.fork 27 24 31))),
    (0x99990000, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006600041_400044400008420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006600041_400444000008420,
     True.intro⟩

public theorem win_2002600041_1000004040028020 : Winning 27 0x2002600041 0x1000004040028020 :=
  nodePacked 45 1 false
    [(0x2000020200000002, .force 20 23 (.force 28 19 (.force 16 24 (.force 32 48 (.fork 42 47 63))))),
    (0xcffddd9d0d9d5f9c, .force 13 49 (.force 61 29 (.fork 41 1 33))),
    (0x20000b0002000, .force 41 33 (.force 1 61 (.force 3 2 (.fork 9 12 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_1000004040108020 : Winning 27 0x2002600041 0x1000004040108020 :=
  nodePacked 45 1 false
    [(0xcffddf9f9d8d5f9e, .force 13 49 (.fork 29 17 61)),
    (0x2002000020022000, .force 41 33 (.force 9 57 (.force 12 3 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_1000204000028020 : Winning 27 0x2002600041 0x1000204000028020 :=
  nodePacked 30 1 false
    [(0xefffdf9f20007f9e, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 18 31)))),
    (0x9d9d0000, .force 13 49 (.force 42 63 (.force 47 32 (.force 8 59 (.force 12 4 (.force 3 9 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_1000204000108020 : Winning 27 0x2002600041 0x1000204000108020 :=
  nodePacked 30 1 false
    [(0xefffdf9f0d857f9e, .force 28 19 (.fork 29 17 31)),
    (0xb00a0000, .force 26 18 (.force 42 63 (.force 47 32 (.force 10 58 (.fork 2 14 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_8000004000128020 : Winning 27 0x2002600041 0x8000004000128020 :=
  nodePacked 3 1 false
    [(0x2000000000000006, .force 9 12 (.fork 41 57 60)),
    (0x4fff7d9f7d8d7f90, .force 1 2 (.fork 41 60 61)),
    (0x1000020000000000, .force 12 9 (.force 8 4 (.force 42 59 (.fork 2 1 62))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600049_8000004080128020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600049_8000804000128020,
     True.intro⟩

public theorem win_2002600041_8000004020108020 : Winning 27 0x2002600041 0x8000004020108020 :=
  nodePacked 12 1 false
    [(0x6fff6d974d876d96, .force 28 19 (.force 60 44 (.fork 3 9 41))),
    (0x8, .force 8 4 (.force 42 59 (.force 2 62 (.force 10 14 (.force 11 9 (.force 26 58 (.force 24 27 (.fork 56 40 41)))))))),
    (0x200, .force 8 4 (.force 28 19 (.force 42 59 (.force 2 62 (.force 60 44 (.fork 3 1 41)))))),
    (0x1000120810080000, .force 8 4 (.force 3 9 (.force 42 59 (.fork 2 1 62))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600209_8000020080828020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600209_8000820000828020,
     True.intro⟩

public theorem win_2002600041_8000004080108020 : Winning 27 0x2002600041 0x8000004080108020 :=
  nodePacked 47 1 false
    [(0x7bde3b9a0d807f9e, .force 32 42 (.force 19 28 (.force 16 48 (.fork 17 18 29)))),
    (0x4214004700f0000, .force 42 32 (.force 2 62 (.force 3 1 (.force 8 59 (.fork 12 4 9))))),
    (0x40100000000, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_8000044080008020 : Winning 27 0x2002600041 0x8000044080008020 :=
  nodePacked 47 1 false
    [(0x1000000000003002, .force 7 52 (.force 19 28 (.force 23 20 (.force 39 55 (.force 35 43 (.force 51 3 (.fork 17 29 34))))))),
    (0x2002200270024004, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 3 9 (.fork 60 40 41)))))),
    (0x4ffd19990d9d0f90, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20000000000, .force 17 29 (.force 34 51 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.fork 19 16 28)))))))]
    [3, 34, 46] (by decide +kernel)
    ⟨moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20806221020_8006020080209),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20806201020_8007000080208,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20806201020_800e000080208,
     True.intro⟩

public theorem win_2002600041_8000804000108020 : Winning 27 0x2002600041 0x8000804000108020 :=
  nodePacked 31 1 false
    [(0x7fff7f9f0d857f9e, .force 28 19 (.fork 29 17 30)),
    (0x60020000, .force 19 28 (.force 27 23 (.fork 26 16 24))),
    (0x10080000, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600041_8040000004800018 : Winning 27 0x2002600041 0x8040000004800018 :=
  nodePacked 43 1 false
    [(0x120020200000a22, .force 19 28 (.force 49 13 (.force 17 29 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0x5e9dd5ddd91dd584, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x2002200000002000, .force 19 28 (.force 5 53 (.force 15 10 (.force 17 29 (.force 51 34 (.force 39 27 (.fork 38 12 36))))))),
    (0x20020000, .force 5 53 (.force 10 15 (.force 2 14 (.force 13 49 (.force 1 9 (.force 42 62 (.fork 41 40 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600042_400000088d : Winning 27 0x2002600042 0x400000088d :=
  nodePacked 15 4 false
    [(0xffddff9ffd9f5510, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600042_400000808d : Winning 27 0x2002600042 0x400000808d :=
  nodePacked 11 4 false
    [(0xffddff9ffd9f5510, .force 5 53 (.fork 13 9 49)),
    (0x22000000002200, .force 19 28 (.force 23 20 (.force 27 31 (.force 41 61 (.fork 26 24 56)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600842_40000080ad,
     True.intro⟩

public theorem win_2002600044_400000088b : Winning 27 0x2002600044 0x400000088b :=
  nodePacked 15 4 false
    [(0xfffdff9ffd9f0030, .force 14 10 (.fork 13 12 49)),
    (0x2000000007700, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600044_400000808b : Winning 27 0x2002600044 0x400000808b :=
  nodePacked 11 4 false
    [(0xb7fffb9ffd9f3010, .force 42 62 (.force 8 59 (.fork 10 9 14))),
    (0x20, .force 10 14 (.force 42 62 (.fork 8 9 59))),
    (0x4800040000004700, .force 5 53 (.force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600048_800400080b000 : Winning 27 0x2002600048 0x800400080b000 :=
  nodePacked 14 0 false
    [(0xffc7ff1ff51f0f07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 41 60 (.force 1 61 (.fork 2 0 10)))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002601a00_1000020060008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002601a00_1000220020008088,
     True.intro⟩

public theorem win_2002600048_8004008809000 : Winning 27 0x2002600048 0x8004008809000 :=
  nodePacked 39 0 false
    [(0xffc7ff1f75170f07, .force 5 53 (.fork 7 4 52)),
    (0x300000000040b0, .force 13 49 (.force 29 17 (.force 61 45 (.fork 41 1 60)))),
    (0x80000000, .force 19 28 (.force 5 53 (.fork 7 4 52)))]
    [13, 19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a640008_b008004808000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a640008_9008004808080,
     True.intro⟩

public theorem win_2002600048_800c000809000 : Winning 27 0x2002600048 0x800c000809000 :=
  nodePacked 27 0 false
    [(0xffc7ff1ff51f0f07, .force 7 52 (.fork 5 4 53)),
    (0x30000000004030, .force 13 49 (.force 29 17 (.force 61 45 (.fork 41 1 60))))]
    [7, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600048_800c000809080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600048_800c00080b000,
     True.intro⟩

public theorem win_2002600050_8004000021101 : Winning 27 0x2002600050 0x8004000021101 :=
  nodePacked 34 1 false
    [(0xffd7ff9bfd9dee0e, .fork 5 7 53),
    (0x20000000000020, .force 20 23 (.fork 52 7 36)),
    (0x80, .force 5 53 (.force 20 23 (.force 13 49 (.force 1 9 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.fork 61 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600060_2000400000001b : Winning 27 0x2002600060 0x2000400000001b :=
  nodePacked 2 7 false
    [(0xefcffe8f4000ee80, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x988d0000, .force 7 52 (.force 13 49 (.force 14 10 (.force 12 15 (.force 62 42 (.force 46 30 (.fork 29 17 63))))))),
    (0x20020000, .force 7 52 (.force 10 14 (.force 19 28 (.force 42 62 (.force 26 58 (.force 27 24 (.fork 23 20 31))))))),
    (0x1010011005100000, .force 14 10 (.force 28 19 (.force 29 17 (.force 30 31 (.fork 62 42 46)))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600064_2000400000011b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600064_2000400000101b,
     True.intro⟩

public theorem win_2002600060_2000400000001d : Winning 27 0x2002600060 0x2000400000001d :=
  nodePacked 1 7 false
    [(0xffddff9ffd9fcc80, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600062_2000400000011d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600062_2000400000101d,
     True.intro⟩

public theorem win_2002600060_20004000000119 : Winning 27 0x2002600060 0x20004000000119 :=
  nodePacked 12 1 false
    [(0xdfd5dd99dd9dcc80, .force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))),
    (0x200a220600002200, .force 19 28 (.force 23 20 (.force 31 27 (.force 17 29 (.fork 16 18 26))))),
    (0x20020000, .force 28 19 (.force 52 7 (.force 60 44 (.force 48 56 (.force 24 36 (.fork 20 16 23))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600228_20020000001017,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600228_20020000001107,
     True.intro⟩

public theorem win_2002600060_20004000001019 : Winning 27 0x2002600060 0x20004000001019 :=
  nodePacked 8 1 false
    [(0xddddcd97dd9dcc80, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x2202220800002200, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29))))),
    (0x100020020000, .force 13 49 (.force 42 59 (.force 2 62 (.force 10 14 (.fork 9 1 11)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600160_2000400000101b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600160_2000400000101d,
     True.intro⟩

public theorem win_2002600060_2000400400008a : Winning 27 0x2002600060 0x2000400400008a :=
  nodePacked 15 0 false
    [(0x2202000200023004, .force 0 10 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 63 42 47))))),
    (0xddd9ff9df99d0b10, .force 13 49 (.force 14 12 (.fork 10 0 2))),
    (0x400, .force 28 19 (.force 29 17 (.force 30 31 (.force 45 60 (.fork 13 49 61)))))]
    [0, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608060_2000400400008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608060_2000400400408a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608060_2400400400008a,
     True.intro⟩

end TicTacToe.Qubic
