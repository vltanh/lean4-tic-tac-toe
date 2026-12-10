module

public import TicTacToe.Common.Bitboard

/-! Winning strategies for ordinary play and an exact finite search. -/

@[expose] public section

namespace TicTacToe.Ordinary

open SixCube (Marks empty add free)
open Bitboard (cell index hasLine lineMasks marks put vacant)

/-- The player with marks `a` moves next and can win within the stated number of turns. -/
def Wins {α : Type u} (line : Marks α → Prop) (k : Nat) : Marks α → Marks α → Prop :=
  Nat.rec (fun _ _ => False)
    (fun _ next a b =>
      ∃ p, free a b p ∧
        (line (add a p) ∨
          ((∃ q, free (add a p) b q) ∧ ∀ q, free (add a p) b q →
            ¬ line (add b q) ∧ next (add a p) (add b q)))) k

/-- Search a list of candidate moves. Each selected move must account for every legal reply. -/
def winSearch {size : Nat} (targets : List Nat) (board : List (Fin size))
    (candidates : Nat → Nat → List (Fin size)) : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | k + 1, a, b => (candidates a b).any fun p =>
    vacant a b p &&
      let moved := put a p
      (hasLine targets moved ||
        let replies := board.filter (vacant moved b)
        !replies.isEmpty && replies.all fun q =>
          let reply := put b q
          !hasLine targets reply && winSearch targets board candidates k moved reply)

theorem winSearch_sound (hn : 0 < n) (k a b : Nat)
    (candidates : Nat → Nat → List (Fin (n ^ d)))
    (h : winSearch (lineMasks n d) (List.finRange (n ^ d)) candidates k a b = true) :
    Wins (@HasLine n d) k (marks a) (marks b) := by
  induction k generalizing a b with
  | zero => simp [winSearch] at h
  | succ k ih =>
    obtain ⟨p, _, hp⟩ := List.any_eq_true.mp h
    obtain ⟨freeP, result⟩ := Bool.and_eq_true_iff.mp hp
    refine ⟨cell hn p, (Bitboard.vacant_iff ..).mp freeP, ?_⟩
    rw [← Bitboard.marks_put hn]
    rcases Bool.or_eq_true_iff.mp result with immediate | future
    · exact .inl ((Bitboard.hasLine_iff ..).mp immediate)
    · obtain ⟨active, replies⟩ := Bool.and_eq_true_iff.mp future
      refine .inr ⟨?_, fun q hq => ?_⟩
      · cases e : (List.finRange (n ^ d)).filter (vacant (put a p) b) with
        | nil => simp [e] at active
        | cons q qs =>
          have member : q ∈ (List.finRange (n ^ d)).filter (vacant (put a p) b) := by
            simp [e]
          exact ⟨cell hn q, (Bitboard.vacant_iff ..).mp (List.mem_filter.mp member).2⟩
      · let reply := index q
        have good : vacant (put a p) b reply = true := (Bitboard.vacant_iff hn ..).mpr (by
          simpa [reply] using hq)
        obtain ⟨safe, follows⟩ := Bool.and_eq_true_iff.mp
          (List.all_eq_true.mp replies reply (List.mem_filter.mpr ⟨List.mem_finRange _, good⟩))
        have noLine : ¬ HasLine (marks (n := n) (d := d) (put b reply)) := by
          intro loss
          simp [(Bitboard.hasLine_iff ..).mpr loss] at safe
        simpa [Wins, Bitboard.marks_put hn, reply] using And.intro noLine (ih _ _ follows)

end TicTacToe.Ordinary
