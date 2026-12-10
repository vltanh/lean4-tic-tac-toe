module

public import TicTacToe.«2D».Misere.Four.Strategy
public import TicTacToe.«2D».Normal.Four.Strategy
public import TicTacToe.«3D».Normal.Three.Strategy
public import TicTacToe.«3D».Normal.Four.Strategy
public import TicTacToe.«3D».Normal.Seven.Strategy
public import TicTacToe.Common.LargerBoards

/-! Perfect play on boards admitting pairing defenses and on the smaller cubes. -/

namespace TicTacToe

public theorem ordinary_square_draw (hn : 4 ≤ n) : OrdinaryDraw n 2 := by
  by_cases h : n = 4
  · subst n
    exact ordinary_four_square_draw
  · exact large_square_ordinary_draw (by omega)

public theorem misere_square_draw (hn : 4 ≤ n) : Misere.Draw (@HasLine n 2) := by
  by_cases h : n = 4
  · subst n
    exact misere_four_square_draw
  · exact large_square_misere_draw (by omega)

public theorem ordinary_cube_draw (hn : 7 ≤ n) : OrdinaryDraw n 3 := by
  by_cases h : n = 7
  · subst n
    exact SevenCube.ordinary_seven_cube_draw
  · exact large_cube_ordinary_draw (by omega)

end TicTacToe
