module

public import TicTacToe.Common.MisereBook
public import TicTacToe.Common.OrdinarySymmetry

/-! Transport misère nonloss along a symmetry of the line family. -/

namespace TicTacToe

open SixCube (empty add free legal record)
open Bitboard (cell index)

public theorem Ordinary.Symmetry.misere_survives (s : Symmetry n d) (hn : 0 < n) {a b}
    (h : Misere.survives (@HasLine n d) k a b) :
    Misere.survives (@HasLine n d) k (s.toPermutation.push hn a) (s.toPermutation.push hn b) := by
  let P := s.toPermutation
  let f (p : Cell n d) := cell hn (P.forward (index p))
  let g (p : Cell n d) := cell hn (P.backward (index p))
  have gf (x) : g (f x) = x := by simp [f, g, P.back_forward]
  have fg (x) : f (g x) = x := by simp [f, g, P.forward_back]
  have pushed (m) (p) : add (P.push hn m) p = P.push hn (add m (g p)) := by
    funext x
    change (x = p ∨ m (g x)) = (g x = g p ∨ m (g x))
    have eq : g x = g p ↔ x = p := ⟨fun h => by simpa only [fg] using congrArg f h, congrArg g⟩
    rw [eq]
  have line := P.push_hasLine hn s.preserves s.back_preserves
  induction k generalizing a b with
  | zero => exact fun bad => h ((line _).mp bad)
  | succ k ih =>
    refine ⟨fun bad => h.1 ((line _).mp bad), fun p hp => ?_⟩
    change free a b (g p) at hp
    rcases h.2 _ hp with loss | ⟨r, hr, next⟩
    · exact .inl (pushed b p ▸ (line _).mpr loss)
    · rw [pushed b p]
      cases r with
      | none =>
        exact .inr ⟨none, fun _ vacant => hr _ vacant, ih next⟩
      | some q =>
        refine .inr ⟨some (f q), ?_, ?_⟩
        · change free (add b (g p)) a (g (f q))
          rwa [gf]
        · change Misere.survives (@HasLine n d) k (add (P.push hn a) (f q))
            (P.push hn (add b (g p)))
          rw [pushed, gf]
          exact ih next

public theorem Ordinary.Symmetry.misere_opening (s : Symmetry n d) (hn : 0 < n)
    (p : Fin (n ^ d)) (h : Misere.Nonloss n d (Bitboard.put 0 p) 0) :
    Misere.Nonloss n d (Bitboard.put 0 (s.forward p)) 0 := by
  intro k
  have before := h k
  rw [Bitboard.marks_put hn, Bitboard.marks_zero] at before ⊢
  have result := s.misere_survives hn before
  have empty_push : s.toPermutation.push hn empty = empty := rfl
  rw [empty_push] at result
  have add_push : s.toPermutation.push hn (add empty (cell hn p)) =
      add empty (cell hn (s.forward p)) := by
    funext q
    change (cell hn (s.backward (index q)) = cell hn p ∨ False) = (_ ∨ False)
    apply propext
    simp only [or_false]
    constructor
    · intro eq
      have back := congrArg index eq
      simp only [Bitboard.index_cell] at back
      rw [← Bitboard.cell_index hn q, ← s.forward_back (index q), back]
    · rintro rfl
      rw [Bitboard.index_cell, s.back_forward]
  rwa [add_push] at result

end TicTacToe
