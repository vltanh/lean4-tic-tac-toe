module

public import TicTacToe.«2D».Misere.Four.Strategy
public import TicTacToe.«2D».Normal.Four.Strategy
public import TicTacToe.«3D».Normal.Three.Strategy
public import TicTacToe.«3D».Normal.Four.Strategy
public import TicTacToe.«3D».Normal.Seven.Strategy
public import TicTacToe.Common.LargerBoards

/-! Perfect play on boards admitting pairing defenses and on the smaller cubes. -/

namespace TicTacToe

private theorem ordinary_no_win_of_defense {α : Type u} {line : SixCube.Marks α → Prop}
    {k : Nat} {a b : SixCube.Marks α} (defense : SixCube.survives line k a b) :
    ¬ Ordinary.Wins line k a b := by
  induction k generalizing a b with
  | zero => exact fun wins => wins
  | succ k ih =>
    intro wins
    obtain ⟨p, vacant, continuation⟩ := wins
    obtain ⟨safe, reply, legal, after⟩ := defense.2 p vacant
    rcases continuation with completed | ⟨⟨q, qVacant⟩, winningAfter⟩
    · exact safe completed
    cases reply with
    | none => exact legal q qVacant
    | some r => exact ih after (winningAfter r legal).2

/-- A drawing defense rules out an ordinary winning strategy in either move order. -/
public theorem OrdinaryDraw.no_win_in_either_order (draw : OrdinaryDraw n d) :
    (∀ k, ¬ Ordinary.Wins (@HasLine n d) k SixCube.empty SixCube.empty) ∧
    (∀ (p : Cell n d) k, ¬ Ordinary.Wins (@HasLine n d) k SixCube.empty
      (SixCube.add SixCube.empty p)) :=
  ⟨fun k => ordinary_no_win_of_defense (draw.1 k),
    fun p k => ordinary_no_win_of_defense (draw.2 p k)⟩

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
