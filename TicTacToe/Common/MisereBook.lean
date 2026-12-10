module

public import TicTacToe.Common.Bitboard
public import TicTacToe.Common.Misere

/-! A finite nonloss certificate whose branches refer to later positions. -/

@[expose] public section

namespace TicTacToe.Misere

open Bitboard (cell index hasLine lineMasks marks put vacant)
open SixCube (free legal)

abbrev Nonloss (n d a b : Nat) : Prop :=
  ∀ k, survives (@HasLine n d) k (marks a) (marks b)

abbrev successors (size : Nat) := List (Fin size × Fin size)

def coversReplies (targets : List Nat) (board : List (Fin size))
    (a b : Nat) (options : successors size) : Bool :=
  !hasLine targets a && board.all fun p =>
    !vacant a b p ||
      let moved := put b p
      hasLine targets moved ||
        match options.find? (fun reply => reply.1 == p) with
        | some (_, q) => vacant a moved q
        | none => board.all fun q => !vacant a moved q

def follow (n d a b : Nat) : successors (n ^ d) → Prop
  | [] => True
  | (p, q) :: rest => Nonloss n d (put a q) (put b p) ∧ follow n d a b rest

private theorem follow_at {n d a b : Nat} {options : successors (n ^ d)}
    (continuations : follow n d a b options) {p q : Fin (n ^ d)} (h : (p, q) ∈ options) :
    Nonloss n d (put a q) (put b p) := by
  induction options with
  | nil => exact False.elim (List.not_mem_nil h)
  | cons x rest prior =>
    obtain ⟨i, j⟩ := x
    rcases List.mem_cons.mp h with same | inRest
    · cases same
      exact continuations.1
    · exact prior continuations.2 inRest

private theorem nonloss_full {a b : SixCube.Marks α} {line : SixCube.Marks α → Prop}
    (safe : ¬ line a) (full : ∀ p, ¬ free a b p) : ∀ k, survives line k a b := by
  intro k
  cases k with
  | zero => exact safe
  | succ k => exact ⟨safe, fun p hp => False.elim (full p hp)⟩

theorem play_node (hn : 0 < n) {a b : Nat} (options : successors (n ^ d))
    (complete : coversReplies (lineMasks n d) (List.finRange (n ^ d)) a b options = true)
    (continuations : follow n d a b options) : Nonloss n d a b := by
  obtain ⟨safe, covers⟩ := Bool.and_eq_true_iff.mp complete
  have safeBoard : ¬ HasLine (marks (n := n) (d := d) a) := by
    intro h
    simp [(Bitboard.hasLine_iff ..).mpr h] at safe
  intro k
  cases k with
  | zero => exact safeBoard
  | succ k =>
    refine ⟨safeBoard, fun p hp => ?_⟩
    let i := index p
    have freeP : vacant a b i = true :=
      (Bitboard.vacant_iff hn ..).mpr (by simpa [i] using hp)
    have h := List.all_eq_true.mp covers i (List.mem_finRange i)
    simp only [freeP, Bool.not_true, Bool.false_or] at h
    rw [← show marks (n := n) (d := d) (put b i) = SixCube.add (marks b) p from
      by simpa [i] using Bitboard.marks_put hn b i]
    rcases Bool.or_eq_true_iff.mp h with line | replies
    · exact .inl ((Bitboard.hasLine_iff ..).mp line)
    · right
      cases found : options.find? (fun s => s.1 == i) with
      | none =>
        simp only [found] at replies
        have full (q : Cell n d) : ¬ free (marks a) (marks (put b i)) q := by
          intro hq
          have present := (Bitboard.vacant_iff hn a (put b i) (index q)).mpr (by simpa using hq)
          have missing := List.all_eq_true.mp replies (index q) (List.mem_finRange _)
          simp [present] at missing
        exact ⟨none, fun q hq => full q ⟨hq.2, hq.1⟩, nonloss_full safeBoard full k⟩
      | some r =>
        obtain ⟨j, q⟩ := r
        have same : j = i := beq_iff_eq.mp
          (List.find?_some (p := fun s : Fin (n ^ d) × Fin (n ^ d) => s.1 == i) found)
        subst j
        have next := follow_at continuations (List.mem_of_find?_eq_some found) k
        have allowed := (Bitboard.vacant_iff hn ..).mp (show vacant a (put b i) q = true from by
          simpa only [found] using replies)
        exact ⟨some (cell hn q), ⟨allowed.2, allowed.1⟩,
          by simpa only [survives, Bitboard.marks_put hn, SixCube.record] using next⟩

end TicTacToe.Misere
