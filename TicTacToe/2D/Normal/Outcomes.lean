module

public import TicTacToe.«2D».Normal.Four.Strategy
public import TicTacToe.Common.LargerBoards

/-! Draws on ordinary squares of side at least four. -/

namespace TicTacToe

public theorem ordinary_square_draw (hn : 4 ≤ n) : OrdinaryDraw n 2 := by
  by_cases h : n = 4
  · subst n
    exact ordinary_four_square_draw
  · exact large_square_ordinary_draw (by omega)

end TicTacToe
