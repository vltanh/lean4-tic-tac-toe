module

public import TicTacToe.Common.PairingExtension
public import TicTacToe.Common.PairingSmallDimensions
public import TicTacToe.«2D».PairingTables
public import TicTacToe.«3D».PairingTables

/-! Draws on squares and cubes admitting disjoint pairs from the empty board. -/

namespace TicTacToe

open SixCube (empty)

public abbrev HasPairing (n d : Nat) : Prop :=
  ∃ P : Pairing (Cell n d), P.Covers HasLine empty

private theorem square_base {n : Nat} (hn : 2 ≤ n) (square : HasPairing n 2) :
    ∀ d, d ≤ 2 → HasPairing n d := by
  intro d hd
  have order : d = 0 ∨ d = 1 ∨ d = 2 := by omega
  rcases order with rfl | rfl | rfl
  · exact zero_dimensional_pairing
  · exact one_dimensional_pairing hn
  · exact square

private theorem cube_base {n : Nat} (hn : 2 ≤ n) (square : HasPairing n 2)
    (cube : HasPairing n 3) : ∀ d, d ≤ 3 → HasPairing n d := by
  intro d hd
  by_cases atThree : d = 3
  · simpa [atThree] using cube
  · exact square_base hn square d (by omega)

private theorem parity_extension {n k d : Nat} (hk : k ≤ n) (parity : k % 2 = n % 2)
    (base : ∀ m, m ≤ d → HasPairing k m) : HasPairing n d := by
  have size : n = k + 2 * ((n - k) / 2) := by omega
  rw [size]
  exact extend_pairing base

/-- The pairing constructions for squares of side at least five. -/
public theorem large_square_pairing (hn : 5 ≤ n) : HasPairing n 2 := by
  by_cases even : n % 2 = 0
  · exact parity_extension (k := 6) (by omega) (by omega) (square_base (by decide) pairing6Dim2)
  · exact parity_extension (k := 5) hn (by omega) (square_base (by decide) pairing5Dim2)

/-- The pairing constructions for cubes of side at least eight. -/
public theorem large_cube_pairing (hn : 8 ≤ n) : HasPairing n 3 := by
  by_cases even : n % 2 = 0
  · exact parity_extension (k := 8) hn (by omega)
      (cube_base (by decide) pairing8Dim2 pairing8Dim3)
  · exact parity_extension (k := 9) (by omega) (by omega)
      (cube_base (by decide) pairing9Dim2 pairing9Dim3)

public theorem ordinary_draw_of_pairing (h : HasPairing n d) : OrdinaryDraw n d := by
  obtain ⟨P, cover⟩ := h
  exact P.ordinary_draw cover

public theorem misere_draw_of_pairing (hn : 0 < n) (h : HasPairing n d) :
    Misere.Draw (@HasLine n d) := by
  obtain ⟨P, cover⟩ := h
  letI : Nonempty (Cell n d) := ⟨fun _ => ⟨0, hn⟩⟩
  exact P.misere_draw_of_cover (cells n d) mem_cells cover

public theorem large_square_ordinary_draw (hn : 5 ≤ n) : OrdinaryDraw n 2 :=
  ordinary_draw_of_pairing (large_square_pairing hn)

public theorem large_square_misere_draw (hn : 5 ≤ n) : Misere.Draw (@HasLine n 2) :=
  misere_draw_of_pairing (by omega) (large_square_pairing hn)

public theorem large_cube_ordinary_draw (hn : 8 ≤ n) : OrdinaryDraw n 3 :=
  ordinary_draw_of_pairing (large_cube_pairing hn)

public theorem large_cube_misere_draw (hn : 8 ≤ n) : Misere.Draw (@HasLine n 3) :=
  misere_draw_of_pairing (by omega) (large_cube_pairing hn)

end TicTacToe
