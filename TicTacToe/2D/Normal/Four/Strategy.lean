module

public import TicTacToe.Common.Bitboard
public import TicTacToe.Common.PairingTable

/-! The opening pairings from Figure 2 of Cain, Raymond and Källersjö. -/

namespace TicTacToe

open SixCube (Marks empty add legal Book)

private theorem width_pos : 0 < 4 := by decide

private def squareCell : Fin 16 → Cell 4 2 := Bitboard.cell width_pos (d := 2)

private def plans : Array (Fin 16 × Array Nat) :=
  #[
    (10, #[0, 2, 1, 12, 8, 6, 5, 11, 4, 13, 10, 7, 3, 9, 15, 14]),
    (10, #[2, 1, 0, 12, 8, 9, 7, 6, 4, 5, 10, 15, 3, 14, 13, 11]),
    (9, #[15, 3, 2, 1, 5, 4, 10, 11, 12, 9, 6, 7, 8, 14, 13, 0]),
    (9, #[15, 2, 1, 3, 8, 6, 5, 11, 4, 9, 14, 7, 13, 12, 10, 0]),
    (10, #[8, 2, 1, 12, 4, 6, 5, 11, 0, 13, 10, 7, 3, 9, 15, 14]),
    (10, #[8, 2, 1, 12, 6, 5, 4, 11, 0, 13, 10, 7, 3, 9, 15, 14]),
    (9, #[15, 2, 1, 11, 8, 7, 6, 5, 4, 9, 14, 3, 13, 12, 10, 0]),
    (9, #[15, 2, 1, 11, 8, 6, 5, 7, 4, 9, 14, 3, 13, 12, 10, 0]),
    (6, #[15, 5, 3, 2, 12, 1, 6, 11, 8, 10, 9, 7, 4, 14, 13, 0]),
    (6, #[15, 5, 3, 2, 12, 1, 6, 11, 10, 9, 8, 7, 4, 14, 13, 0]),
    (5, #[1, 0, 6, 12, 8, 5, 2, 15, 4, 11, 10, 9, 3, 14, 13, 7]),
    (5, #[1, 0, 6, 12, 8, 5, 2, 15, 4, 10, 9, 11, 3, 14, 13, 7]),
    (6, #[15, 5, 3, 2, 8, 1, 6, 11, 4, 10, 9, 7, 12, 14, 13, 0]),
    (6, #[15, 2, 1, 7, 8, 9, 6, 3, 4, 5, 11, 10, 14, 13, 12, 0]),
    (5, #[4, 2, 1, 12, 0, 5, 10, 11, 9, 8, 6, 7, 3, 15, 14, 13]),
    (5, #[1, 0, 6, 12, 8, 5, 2, 11, 4, 10, 9, 7, 3, 14, 13, 15])
  ]

private def response (p : Fin 16) : Fin 16 := plans[p.val]!.1

private def pairs (p : Fin 16) : Array Nat := plans[p.val]!.2

private def checkOpening (p : Fin 16) : Bool :=
  !(response p == p) &&
  cellEq (tableMate width_pos (pairs p) (squareCell p)) (squareCell p) &&
  tableInvolution width_pos (pairs p) 2 &&
  tableCover width_pos (pairs p) 2 [squareCell (response p)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem all_checked (p : Fin 16) : checkOpening p = true := by
  apply List.all_eq_true.mp _ p (List.mem_finRange p)
  decide +kernel

private theorem four_book : Book (@HasLine 4 2) empty empty := by
  let next (p : Cell 4 2) := squareCell (response (Bitboard.index p))
  have ready (p : Cell 4 2) :
      ∃ P : Pairing (Cell 4 2), ∃ covers : P.Covers HasLine (· ∈ [next p]),
        P.Protected (· ∈ [next p]) (add empty p) (add empty (next p)) := by
    let q := Bitboard.index p
    have checked := all_checked q
    simp only [checkOpening, Bool.and_eq_true_iff, Bool.not_eq_true',
      beq_eq_false_iff_ne, cellEq_iff] at checked
    obtain ⟨⟨⟨neq, fixed⟩, involution⟩, cover⟩ := checked
    let P := pairingOfTable width_pos (pairs q) involution
    refine ⟨P, pairingOfTable_covers_blocked width_pos (pairs q) involution _ cover,
      (fun _ hx => .inl (List.mem_singleton.mp hx)), ?_, ?_⟩
    · intro t hp hb
      have h₁ : t = p := hp.resolve_right id
      have h₂ : t = next p := List.mem_singleton.mp hb
      have eq := congrArg (Bitboard.index (n := 4) (d := 2)) (h₂.symm.trans h₁)
      exact neq (by simpa [next, squareCell, q] using eq)
    · intro t ne ht
      have eq : t = p := ht.resolve_right id
      subst t
      exact False.elim (ne (by
        change tableMate width_pos (pairs q) p = p
        simpa [squareCell, q] using fixed))
  refine .fork ?_ (fun p _ => some (next p)) ?_ ?_ ?_
  · rintro ⟨l, _, owned⟩
    exact owned 0
  · intro p _
    obtain ⟨P, covers, position⟩ := ready p
    exact (P.guard covers).safe position
  · intro p _
    change ¬ add empty p (next p) ∧ ¬ empty (next p)
    obtain ⟨P, _, position⟩ := ready p
    exact ⟨fun h => position.2.1 _ h (by simp), id⟩
  · intro p _
    obtain ⟨P, covers, position⟩ := ready p
    exact .leaf (P.guard covers) position

/-- Both players have an ordinary draw on the four-by-four square. -/
public theorem ordinary_four_square_draw : OrdinaryDraw 4 2 :=
  SixCube.book_either_order four_book

end TicTacToe
