module

public import TicTacToe.Common.PairingExtension
public import TicTacToe.Common.PairingSmallDimensions
public import TicTacToe.Common.OmittingPairings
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

private abbrev HasPairingOmitting (n d : Nat) : Prop :=
  ∀ p : Cell n d, ∃ P : Pairing (Cell n d), P.Covers HasLine empty ∧ P.mate p = p

private theorem zero_dimensional_omitting : HasPairingOmitting n 0 := by
  intro p
  obtain ⟨P, cover⟩ := zero_dimensional_pairing (n := n)
  exact ⟨P, cover, funext fun i => i.elim0⟩

private theorem square_base_omitting (one : HasPairingOmitting n 1) (two : HasPairingOmitting n 2)
    (d : Nat) (hd : d ≤ 2) : HasPairingOmitting n d := by
  have order : d = 0 ∨ d = 1 ∨ d = 2 := by omega
  rcases order with rfl | rfl | rfl
  · exact zero_dimensional_omitting
  · exact one
  · exact two

private theorem parity_extension_omitting {n k d : Nat} (hk : 0 < k) (size : k ≤ n)
    (parity : k % 2 = n % 2) (base : ∀ m, m ≤ d → HasPairingOmitting k m) :
    HasPairingOmitting n d := by
  have eq : n = k + 2 * ((n - k) / 2) := by omega
  rw [eq]
  exact extend_pairing_omitting hk base

private theorem misere_draw_after_of_pairings {n d : Nat} (hn : 0 < n) (hd : 0 < d)
    (evenPairing : n % 2 = 0 → HasPairing n d)
    (oddPairing : n % 2 = 1 → HasPairingOmitting n d)
    (p : Cell n d) : Misere.DrawAfter (@HasLine n d) p := by
  let board := (List.finRange (n ^ d)).map (Bitboard.cell hn)
  have unique : board.Nodup := (List.nodup_finRange _).map _ (fun x y ne eq =>
    ne (by simpa only [Bitboard.index_cell] using congrArg Bitboard.index eq))
  have full (x : Cell n d) : x ∈ board :=
    List.mem_map.mpr ⟨Bitboard.index x, List.mem_finRange _, Bitboard.cell_index hn x⟩
  have len : board.length = n ^ d := by simp [board]
  by_cases even : n % 2 = 0
  · obtain ⟨P, cover⟩ := evenPairing even
    have parity : board.length % 2 = 0 := by
      cases d with
      | zero => omega
      | succ d => rw [len, Nat.pow_succ, Nat.mul_mod, even, Nat.mul_zero, Nat.zero_mod]
    exact P.misere_draw_after_even board unique full parity cover p
  · have odd : n % 2 = 1 := by omega
    obtain ⟨P, cover, fixed⟩ := oddPairing odd p
    have power (m : Nat) : n ^ m % 2 = 1 := by
      induction m with
      | zero => rfl
      | succ m ih => rw [Nat.pow_succ, Nat.mul_mod, ih, odd]
    exact P.misere_draw_after_odd board unique full (len ▸ power d) cover p fixed

/-- Every opening of a misère square of side at least five is a draw. -/
public theorem large_square_misere_opening_draw (hn : 5 ≤ n) (p : Cell n 2) :
    Misere.DrawAfter (@HasLine n 2) p :=
  misere_draw_after_of_pairings (by omega) (by decide) (fun _ => large_square_pairing hn)
    (fun odd => parity_extension_omitting (by decide) hn (by omega)
      (square_base_omitting pairing5Dim1_omitting pairing5Dim2_omitting)) p

/-- Every opening of a misère cube of side at least eight is a draw. -/
public theorem large_cube_misere_opening_draw (hn : 8 ≤ n) (p : Cell n 3) :
    Misere.DrawAfter (@HasLine n 3) p := by
  refine misere_draw_after_of_pairings (by omega) (by decide) (fun _ => large_cube_pairing hn)
    (fun odd => parity_extension_omitting (k := 9) (by decide) (by omega) (by omega) ?_) p
  intro d hd
  by_cases three : d = 3
  · subst d
    exact pairing9Dim3_omitting
  · exact square_base_omitting pairing9Dim1_omitting pairing9Dim2_omitting d (by omega)

end TicTacToe
