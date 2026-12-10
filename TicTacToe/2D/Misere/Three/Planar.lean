module
public import TicTacToe.«2D».Misere.Three.Planar.Level8
@[expose] public section
namespace Plane
theorem ordinary_can_draw (i : Fin 9) : opening false false i = true := by
  match i with
  | 0 => exact congrArg Bool.not pos0_1_0_1
  | 1 => exact congrArg Bool.not pos0_1_0_2
  | 2 => exact congrArg Bool.not pos0_1_0_4
  | 3 => exact congrArg Bool.not pos0_1_0_8
  | 4 => exact congrArg Bool.not pos0_1_0_16
  | 5 => exact congrArg Bool.not pos0_1_0_32
  | 6 => exact congrArg Bool.not pos0_1_0_64
  | 7 => exact congrArg Bool.not pos0_1_0_128
  | 8 => exact congrArg Bool.not pos0_1_0_256

theorem ordinary_cannot_win (i : Fin 9) : opening false true i = false := by
  match i with
  | 0 => exact congrArg Bool.not pos0_0_0_1
  | 1 => exact congrArg Bool.not pos0_0_0_2
  | 2 => exact congrArg Bool.not pos0_0_0_4
  | 3 => exact congrArg Bool.not pos0_0_0_8
  | 4 => exact congrArg Bool.not pos0_0_0_16
  | 5 => exact congrArg Bool.not pos0_0_0_32
  | 6 => exact congrArg Bool.not pos0_0_0_64
  | 7 => exact congrArg Bool.not pos0_0_0_128
  | 8 => exact congrArg Bool.not pos0_0_0_256

theorem misere_can_draw (i : Fin 9) : opening true false i = (i.val == 4) := by
  match i with
  | 0 => exact congrArg Bool.not pos1_1_0_1
  | 1 => exact congrArg Bool.not pos1_1_0_2
  | 2 => exact congrArg Bool.not pos1_1_0_4
  | 3 => exact congrArg Bool.not pos1_1_0_8
  | 4 => exact congrArg Bool.not pos1_1_0_16
  | 5 => exact congrArg Bool.not pos1_1_0_32
  | 6 => exact congrArg Bool.not pos1_1_0_64
  | 7 => exact congrArg Bool.not pos1_1_0_128
  | 8 => exact congrArg Bool.not pos1_1_0_256

theorem misere_cannot_win (i : Fin 9) : opening true true i = false := by
  match i with
  | 0 => exact congrArg Bool.not pos1_0_0_1
  | 1 => exact congrArg Bool.not pos1_0_0_2
  | 2 => exact congrArg Bool.not pos1_0_0_4
  | 3 => exact congrArg Bool.not pos1_0_0_8
  | 4 => exact congrArg Bool.not pos1_0_0_16
  | 5 => exact congrArg Bool.not pos1_0_0_32
  | 6 => exact congrArg Bool.not pos1_0_0_64
  | 7 => exact congrArg Bool.not pos1_0_0_128
  | 8 => exact congrArg Bool.not pos1_0_0_256
end Plane
