module

public import TicTacToe.«2D».Misere.Four.Certificate.Rank1

namespace TicTacToe.FourSquare

/-- The corner opening suffices for the first player to draw or win. -/
public theorem corner_nonloss : Misere.Nonloss 4 2 1 0 :=
  safe_1_0

end TicTacToe.FourSquare
