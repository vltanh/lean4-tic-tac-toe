module

public import TicTacToe.«3D».Normal.Seven.Strategy
public import TicTacToe.Common.LargerBoards

/-! Draws on ordinary cubes of side at least seven. -/

namespace TicTacToe

public theorem ordinary_cube_draw (hn : 7 ≤ n) : OrdinaryDraw n 3 := by
  by_cases h : n = 7
  · subst n
    exact SevenCube.ordinary_seven_cube_draw
  · exact large_cube_ordinary_draw (by omega)

end TicTacToe
