module
public import TicTacToe.«2D».Misere.Four.Certificate.Edge.Rank3

namespace TicTacToe.FourSquare

public theorem safe_6_1 : Misere.Nonloss 4 2 6 1 :=
  node [(3, 4), (4, 3), (5, 3), (6, 3), (7, 3), (8, 3), (9, 3), (10, 3), (11, 3), (12, 3), (13, 3), (14, 3), (15, 3)] (by decide +kernel)
    ⟨safe_22_9, safe_14_17, safe_14_33, safe_14_65, safe_14_129, safe_14_257, safe_14_513, safe_14_1025, safe_14_2049, safe_14_4097, safe_14_8193, safe_14_16385, safe_14_32769, True.intro⟩

end TicTacToe.FourSquare
