module
public import TicTacToe.«2D».Misere.Four.Certificate.Rank2

namespace TicTacToe.FourSquare

public theorem safe_1_0 : Misere.Nonloss 4 2 1 0 :=
  node [(1, 2), (2, 1), (3, 1), (4, 1), (5, 1), (6, 1), (7, 1), (8, 1), (9, 1), (10, 1), (11, 1), (12, 1), (13, 1), (14, 1), (15, 1)] (by decide +kernel)
    ⟨safe_5_2, safe_3_4, safe_3_8, safe_3_16, safe_3_32, safe_3_64, safe_3_128, safe_3_256, safe_3_512, safe_3_1024, safe_3_2048, safe_3_4096, safe_3_8192, safe_3_16384, safe_3_32768, True.intro⟩

end TicTacToe.FourSquare
