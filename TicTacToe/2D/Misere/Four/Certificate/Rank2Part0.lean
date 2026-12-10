module
public import TicTacToe.«2D».Misere.Four.Certificate.Rank3

namespace TicTacToe.FourSquare

public theorem safe_3_4 : Misere.Nonloss 4 2 3 4 :=
  node [(3, 4), (4, 3), (5, 3), (6, 3), (7, 3), (8, 3), (9, 3), (10, 3), (11, 3), (12, 3), (13, 3), (14, 3), (15, 3)] (by decide +kernel)
    ⟨safe_19_12, safe_11_20, safe_11_36, safe_11_68, safe_11_132, safe_11_260, safe_11_516, safe_11_1028, safe_11_2052, safe_11_4100, safe_11_8196, safe_11_16388, safe_11_32772, True.intro⟩

public theorem safe_3_8 : Misere.Nonloss 4 2 3 8 :=
  node [(2, 4), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_19_12, safe_7_24, safe_7_40, safe_7_72, safe_7_136, safe_7_264, safe_7_520, safe_7_1032, safe_7_2056, safe_7_4104, safe_7_8200, safe_7_16392, safe_7_32776, True.intro⟩

public theorem safe_3_16 : Misere.Nonloss 4 2 3 16 :=
  node [(2, 3), (3, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_20, safe_7_24, safe_7_48, safe_7_80, safe_7_144, safe_7_272, safe_7_528, safe_7_1040, safe_7_2064, safe_7_4112, safe_7_8208, safe_7_16400, safe_7_32784, True.intro⟩

public theorem safe_3_32 : Misere.Nonloss 4 2 3 32 :=
  node [(2, 3), (3, 2), (4, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_36, safe_7_40, safe_7_48, safe_7_96, safe_7_160, safe_7_288, safe_7_544, safe_7_1056, safe_7_2080, safe_7_4128, safe_7_8224, safe_7_16416, safe_7_32800, True.intro⟩

public theorem safe_3_64 : Misere.Nonloss 4 2 3 64 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_68, safe_7_72, safe_7_80, safe_7_96, safe_7_192, safe_7_320, safe_7_576, safe_7_1088, safe_7_2112, safe_7_4160, safe_7_8256, safe_7_16448, safe_7_32832, True.intro⟩

public theorem safe_3_128 : Misere.Nonloss 4 2 3 128 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_132, safe_7_136, safe_7_144, safe_7_160, safe_7_192, safe_7_384, safe_7_640, safe_7_1152, safe_7_2176, safe_7_4224, safe_7_8320, safe_7_16512, safe_7_32896, True.intro⟩

public theorem safe_3_256 : Misere.Nonloss 4 2 3 256 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_260, safe_7_264, safe_7_272, safe_7_288, safe_7_320, safe_7_384, safe_7_768, safe_7_1280, safe_7_2304, safe_7_4352, safe_7_8448, safe_7_16640, safe_7_33024, True.intro⟩

public theorem safe_3_512 : Misere.Nonloss 4 2 3 512 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_516, safe_7_520, safe_7_528, safe_7_544, safe_7_576, safe_7_640, safe_7_768, safe_7_1536, safe_7_2560, safe_7_4608, safe_7_8704, safe_7_16896, safe_7_33280, True.intro⟩

public theorem safe_3_1024 : Misere.Nonloss 4 2 3 1024 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (11, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_1028, safe_7_1032, safe_7_1040, safe_7_1056, safe_7_1088, safe_7_1152, safe_7_1280, safe_7_1536, safe_7_3072, safe_7_5120, safe_7_9216, safe_7_17408, safe_7_33792, True.intro⟩

public theorem safe_3_2048 : Misere.Nonloss 4 2 3 2048 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (12, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_2052, safe_7_2056, safe_7_2064, safe_7_2080, safe_7_2112, safe_7_2176, safe_7_2304, safe_7_2560, safe_7_3072, safe_7_6144, safe_7_10240, safe_7_18432, safe_7_34816, True.intro⟩

public theorem safe_3_4096 : Misere.Nonloss 4 2 3 4096 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (13, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_4100, safe_7_4104, safe_7_4112, safe_7_4128, safe_7_4160, safe_7_4224, safe_7_4352, safe_7_4608, safe_7_5120, safe_7_6144, safe_7_12288, safe_7_20480, safe_7_36864, True.intro⟩

public theorem safe_3_8192 : Misere.Nonloss 4 2 3 8192 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (14, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_8196, safe_7_8200, safe_7_8208, safe_7_8224, safe_7_8256, safe_7_8320, safe_7_8448, safe_7_8704, safe_7_9216, safe_7_10240, safe_7_12288, safe_7_24576, safe_7_40960, True.intro⟩

public theorem safe_3_16384 : Misere.Nonloss 4 2 3 16384 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (15, 2)] (by decide +kernel)
    ⟨safe_11_16388, safe_7_16392, safe_7_16400, safe_7_16416, safe_7_16448, safe_7_16512, safe_7_16640, safe_7_16896, safe_7_17408, safe_7_18432, safe_7_20480, safe_7_24576, safe_7_49152, True.intro⟩

public theorem safe_3_32768 : Misere.Nonloss 4 2 3 32768 :=
  node [(2, 3), (3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (14, 2)] (by decide +kernel)
    ⟨safe_11_32772, safe_7_32776, safe_7_32784, safe_7_32800, safe_7_32832, safe_7_32896, safe_7_33024, safe_7_33280, safe_7_33792, safe_7_34816, safe_7_36864, safe_7_40960, safe_7_49152, True.intro⟩

public theorem safe_5_2 : Misere.Nonloss 4 2 5 2 :=
  node [(3, 4), (4, 3), (5, 3), (6, 3), (7, 3), (8, 3), (9, 3), (10, 3), (11, 3), (12, 3), (13, 3), (14, 3), (15, 3)] (by decide +kernel)
    ⟨safe_21_10, safe_13_18, safe_13_34, safe_13_66, safe_13_130, safe_13_258, safe_13_514, safe_13_1026, safe_13_2050, safe_13_4098, safe_13_8194, safe_13_16386, safe_13_32770, True.intro⟩

end TicTacToe.FourSquare
