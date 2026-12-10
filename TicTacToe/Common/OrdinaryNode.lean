module

public import TicTacToe.Common.OrdinaryAcross

/-! A strategic move followed by forcing sequences or certified child positions. -/

@[expose] public section

namespace TicTacToe.Ordinary

open Bitboard (bit hasLine lineMasks mask put vacant)

def availableMask (size a b : Nat) : Nat := missing (2 ^ size - 1) (a ||| b)

def tacticReplies (plans : List (Nat × Tactic size)) : Nat :=
  plans.foldr (fun rule rest => rule.1 ||| rest) 0

def coversOrdinary (targets : List Nat) (k a b : Nat) (p witness : Fin size) (forced : Bool)
    (plans : List (Nat × Tactic size)) (links : List (Fin size)) : Bool :=
  let after := put a p
  let needed := if forced then bit witness else availableMask size after b
  vacant a b p && noReplyWin targets after b && vacant after b witness &&
    (!forced || hasLine targets (put after witness)) &&
    Bitboard.contains (tacticReplies plans ||| mask links) needed &&
    plans.all (fun (group, tactic) => tactic.check targets group k after b)

def linkProofs (n d k a b : Nat) : List (Fin (n ^ d)) → Prop
  | [] => True
  | q :: rest => MaskWin n d k a (put b q) ∧ linkProofs n d k a b rest

private theorem follow_link {n d k a b : Nat} (links : List (Fin (n ^ d)))
    (proofs : linkProofs n d k a b links) {q : Fin (n ^ d)} (member : q ∈ links) :
    MaskWin n d k a (put b q) := by
  induction links with
  | nil => exact False.elim (List.not_mem_nil member)
  | cons t ts ih =>
    rcases List.mem_cons.mp member with rfl | inRest
    · exact proofs.1
    · exact ih proofs.2 inRest

private theorem find_tactic {plans : List (Nat × Tactic size)}
    (h : (tacticReplies plans).testBit i = true) :
    ∃ (group : Nat) (t : Tactic size), (group, t) ∈ plans ∧ group.testBit i = true := by
  induction plans with
  | nil => simp [tacticReplies] at h
  | cons head tail ih =>
    obtain ⟨m, t⟩ := head
    change (m ||| tacticReplies tail).testBit i = true at h
    rcases Bool.or_eq_true_iff.mp (Nat.testBit_or .. ▸ h) with first | later
    · exact ⟨m, t, List.mem_cons_self, first⟩
    · obtain ⟨group, tactic, belongs, bit⟩ := ih later
      exact ⟨group, tactic, List.mem_cons_of_mem _ belongs, bit⟩

private theorem available_on {size a b : Nat} (r : Fin size)
    (h : vacant a b r = true) : (availableMask size a b).testBit r.val = true := by
  simpa only [availableMask, missing_bit, Nat.testBit_two_pow_sub_one, r.isLt,
    decide_true, Bool.true_and, vacant] using h

theorem play_node (hn : 0 < n) {k a b : Nat} (p witness : Fin (n ^ d)) (forced : Bool)
    (plans : List (Nat × Tactic (n ^ d))) (links : List (Fin (n ^ d)))
    (checked : coversOrdinary (lineMasks n d) k a b p witness forced plans links = true)
    (proofs : linkProofs n d k (put a p) b links) :
    MaskWin n d (k + 1) a b := by
  simp only [coversOrdinary, Bool.and_eq_true_iff] at checked
  obtain ⟨⟨⟨⟨⟨play, harmless⟩, canReply⟩, immediate⟩, coverage⟩, verified⟩ := checked
  have ready (r : Fin (n ^ d))
      (covered : (if forced then bit witness else availableMask (n ^ d) (put a p) b).testBit r.val = true) :
      MaskWin n d k (put a p) (put b r) := by
    have found := contains_bits.mp coverage r.val covered
    rcases Bool.or_eq_true_iff.mp (Nat.testBit_or .. ▸ found) with recorded | linked
    · obtain ⟨group, program, listed, applies⟩ := find_tactic recorded
      exact Tactic.sound hn (List.all_eq_true.mp verified (group, program) listed) r applies
    · obtain ⟨q, onList, eq⟩ := (Bitboard.mask_bit ..).mp linked
      exact follow_link links proofs (Fin.ext eq ▸ onList)
  cases forced with
  | false =>
    exact play_replies hn p play harmless ⟨witness, canReply⟩
      (fun r hr => ready r (available_on r hr))
  | true =>
    have proceed := ready witness (Nat.testBit_two_pow_self)
    cases k with
    | zero => exact False.elim (show False from proceed)
    | succ k =>
      simp only [Bool.not_true, Bool.false_or] at immediate
      exact play_threat_safe hn p witness play canReply
        (fun r => checked_reply_safe r harmless) immediate proceed

end TicTacToe.Ordinary
