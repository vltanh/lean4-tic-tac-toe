module

public import TicTacToe.«2D».Misere.Four.Opening

/-! Every opening draws by a replay for the first player and reflection for the second player. -/

namespace TicTacToe

open SixCube (add empty)

public theorem misere_four_square_opening_draw (p : Cell 4 2) :
    Misere.DrawAfter (@HasLine 4 2) p := by
  have hn : 0 < 4 := by decide
  apply Misere.drawAfter_of_survives _ (Misere.even_second_nonloss (by decide) (by decide) (by decide))
  intro k
  simpa only [Bitboard.marks_put hn, Bitboard.marks_zero, Bitboard.cell_index] using
    FourSquare.opening_nonloss (Bitboard.index p) k

public theorem misere_four_square_draw : Misere.Draw (@HasLine 4 2) :=
  ⟨⟨fun _ => 0, (misere_four_square_opening_draw (fun _ => 0)).1⟩,
    Misere.even_second_nonloss (by decide) (by decide) (by decide)⟩

end TicTacToe
