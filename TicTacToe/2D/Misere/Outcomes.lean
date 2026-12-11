module

public import TicTacToe.«2D».Misere.Four.Strategy
public import TicTacToe.Common.LargerBoards

/-! Every opening draws on misère squares of side at least four. -/

namespace TicTacToe

public theorem misere_square_draw (hn : 4 ≤ n) : Misere.Draw (@HasLine n 2) := by
  by_cases h : n = 4
  · subst n
    exact misere_four_square_draw
  · exact large_square_misere_draw (by omega)

public theorem misere_square_opening_draw (hn : 4 ≤ n) (p : Cell n 2) :
    Misere.DrawAfter (@HasLine n 2) p := by
  by_cases h : n = 4
  · subst n
    exact misere_four_square_opening_draw p
  · exact large_square_misere_opening_draw (by omega) p

end TicTacToe
