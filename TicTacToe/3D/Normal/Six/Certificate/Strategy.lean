module

public import TicTacToe.«3D».Normal.Six.Certificate.First

/-! The ordinary draw on the six-cube. -/

namespace SixCube.Board

public theorem six_cube_draw :
    (∀ n, survives win n empty empty) ∧
      (∀ (p : Cell) n, survives win n empty (add empty p)) :=
  draw_of_book (Certificate.board_book Certificate.full_defense)

end SixCube.Board

namespace TicTacToe

public theorem ordinary_six_cube_draw : OrdinaryDraw 6 3 :=
  SixCube.Certificate.grid_draw SixCube.Certificate.full_defense

end TicTacToe
