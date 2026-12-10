module

public import TicTacToe.«2D».Misere.Four.Opening

/-! A corner opening for the first player and reflection for the second player. -/

namespace TicTacToe

open SixCube (add empty)

public theorem misere_four_square_draw : Misere.Draw (@HasLine 4 2) := by
  have hn : 0 < 4 := by decide
  let p := Bitboard.cell hn (d := 2) (0 : Fin 16)
  refine ⟨⟨p, ?_⟩, Misere.even_second_nonloss (by decide) (by decide) (by decide)⟩
  have number : Bitboard.put 0 (0 : Fin 16) = 1 := by decide +kernel
  have opening : Bitboard.marks (n := 4) (d := 2) 1 = add empty p := by
    simpa only [p, number, Bitboard.marks_zero] using
      (Bitboard.marks_put (d := 2) hn 0 (0 : Fin 16))
  have h := FourSquare.corner_nonloss
  unfold Misere.Nonloss at h
  rwa [opening, Bitboard.marks_zero] at h

end TicTacToe
