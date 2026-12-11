module
public import TicTacToe.«2D».Misere.Four.Certificate.Edge.Rank2

namespace TicTacToe.FourSquare

public theorem safe_2_0 : Misere.Nonloss 4 2 2 0 :=
  node [(0, 2), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, 0), (10, 0), (11, 0), (12, 0), (13, 0), (14, 0), (15, 0)] (by decide +kernel)
    ⟨safe_6_1, safe_3_4, safe_3_8, safe_3_16, safe_3_32, safe_3_64, safe_3_128, safe_3_256, safe_3_512, safe_3_1024, safe_3_2048, safe_3_4096, safe_3_8192, safe_3_16384, safe_3_32768, True.intro⟩

end TicTacToe.FourSquare
