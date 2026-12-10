module

public import TicTacToe.Common.Ordinary

/-! Sound rules for tactical certificates in ordinary play. -/

@[expose] public section

namespace TicTacToe.Ordinary

open SixCube (add free)
open Bitboard (bit cell index hasLine lineMasks marks put vacant)

abbrev MaskWin (n d k a b : Nat) : Prop :=
  Wins (@HasLine n d) k (marks a) (marks b)

def missing (target marks : Nat) : Nat := target &&& (target ^^^ marks)

theorem missing_bit (target owned i : Nat) :
    (missing target owned).testBit i = (target.testBit i && !owned.testBit i) := by
  simp only [missing, Nat.testBit_and, Nat.testBit_xor]
  cases target.testBit i <;> cases owned.testBit i <;> rfl

theorem contains_bits {a target : Nat} :
    Bitboard.contains a target = true ↔ ∀ j, target.testBit j = true → a.testBit j = true := by
  rw [Bitboard.contains, beq_iff_eq]
  constructor
  · intro e j ht
    have b := congrArg (fun m : Nat => m.testBit j) e
    simpa [Nat.testBit_and, ht] using b
  · intro h
    apply Nat.eq_of_testBit_eq
    intro j
    cases e : target.testBit j with
    | false => simp [e]
    | true => simp [e, h j e]

private theorem one_missing (p : Fin size) {target a : Nat}
    (before : Bitboard.contains a target ≠ true)
    (after : Bitboard.contains (put a p) target = true) :
    missing target a = bit p := by
  have only (j : Nat) (h : (missing target a).testBit j = true) : j = p.val := by
    obtain ⟨targetBit, noMark⟩ := Bool.and_eq_true_iff.mp (missing_bit target a j ▸ h)
    have marked := contains_bits.mp after j targetBit
    have extra := (Bool.or_eq_true_iff.mp (Nat.testBit_or .. ▸ marked)).resolve_left
      (fun e => by simp [e] at noMark)
    exact (of_decide_eq_true ((Nat.testBit_two_pow : (bit p).testBit j = decide (p.val = j)) ▸ extra)).symm
  have on : (missing target a).testBit p.val = true := by
    cases h : (missing target a).testBit p.val with
    | true => rfl
    | false =>
      exfalso
      apply before
      apply contains_bits.mpr
      intro j targetBit
      cases placed : a.testBit j with
      | true => rfl
      | false =>
        have test : (missing target a).testBit j = true := by simp [missing_bit, targetBit, placed]
        rw [only j test] at test
        simp [h] at test
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases e : j = p.val
  · subst j
    simpa [bit, Nat.testBit_two_pow] using on
  · have off : (missing target a).testBit j = false := by
      cases test : (missing target a).testBit j with
      | false => rfl
      | true => exact False.elim (e (only j test))
    simp [off, bit, Ne.symm e]

def singleMissing (target own : Nat) : Nat :=
  let holes := missing target own
  if holes == 2 ^ holes.log2 then holes else 0

def threats (targets : List Nat) (own : Nat) : Nat :=
  targets.foldr (fun mask rest => singleMissing mask own ||| rest) 0

private theorem bit_of_threats {targets : List Nat} (present : t ∈ targets)
    (h : (singleMissing t a).testBit i = true) : (threats targets a).testBit i = true := by
  induction targets with
  | nil => exact False.elim (List.not_mem_nil present)
  | cons t' ts ih =>
    simp only [threats, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true]
    rcases List.mem_cons.mp present with rfl | tail
    · exact .inl h
    · exact .inr (ih tail)

/-- No legal reply by the opponent completes a line. -/
def noReplyWin (targets : List Nat) (a b : Nat) : Bool :=
  !hasLine targets b && Bitboard.contains (a ||| b) (threats targets b)

private theorem reply_line_forces_threat (p : Fin (n ^ d))
    (alreadySafe : hasLine (lineMasks n d) b = false)
    (loss : @HasLine n d (marks (put b p))) :
    (threats (lineMasks n d) b).testBit p.val = true := by
  have complete := (Bitboard.hasLine_iff ..).mpr loss
  obtain ⟨l, has, after⟩ := List.any_eq_true.mp complete
  have before : Bitboard.contains b l ≠ true := by
    intro h
    have contradiction : hasLine (lineMasks n d) b = true :=
      List.any_eq_true.mpr ⟨l, has, h⟩
    simp [alreadySafe] at contradiction
  have holes := one_missing p before after
  apply bit_of_threats has
  simp [singleMissing, holes, bit, Nat.log2_two_pow, Nat.testBit_two_pow_self]

theorem checked_reply_safe (p : Fin (n ^ d))
    (h : noReplyWin (lineMasks n d) a b = true)
    (freeP : vacant a b p = true) :
    ¬ @HasLine n d (marks (put b p)) := by
  intro loss
  obtain ⟨safe, all⟩ := Bool.and_eq_true_iff.mp h
  have safe' : hasLine (lineMasks n d) b = false := by simpa using safe
  have hit := reply_line_forces_threat p safe' loss
  have vacantBit : (a ||| b).testBit p.val = false := by simpa [vacant] using freeP
  have stays := contains_bits.mp all p.val hit
  simp [vacantBit] at stays

theorem play_win (hn : 0 < n) {k a b : Nat} (p : Fin (n ^ d))
    (valid : vacant a b p = true)
    (complete : hasLine (lineMasks n d) (put a p) = true) : MaskWin n d (k + 1) a b := by
  refine ⟨cell hn p, (Bitboard.vacant_iff ..).mp valid, .inl ?_⟩
  rw [← Bitboard.marks_put hn]
  exact (Bitboard.hasLine_iff ..).mp complete

theorem play_replies_safe (hn : 0 < n) {k a b : Nat} (p : Fin (n ^ d))
    (valid : vacant a b p = true)
    (opponent : ∀ q : Fin (n ^ d), vacant (put a p) b q = true →
      ¬ @HasLine n d (marks (put b q)))
    (playable : ∃ q : Fin (n ^ d), vacant (put a p) b q = true)
    (next : ∀ q : Fin (n ^ d), vacant (put a p) b q = true →
      MaskWin n d k (put a p) (put b q)) : MaskWin n d (k + 1) a b := by
  refine ⟨cell hn p, (Bitboard.vacant_iff ..).mp valid, .inr ?_⟩
  rw [← Bitboard.marks_put hn]
  refine ⟨?_, fun q hq => ?_⟩
  · obtain ⟨q, legal⟩ := playable
    exact ⟨cell hn q, (Bitboard.vacant_iff ..).mp legal⟩
  · let s := index q
    have ok : vacant (put a p) b s = true := (Bitboard.vacant_iff hn ..).mpr (by simpa [s] using hq)
    have safe := opponent s ok
    simpa [MaskWin, Wins, Bitboard.marks_put hn, s] using And.intro safe (next s ok)

theorem play_replies (hn : 0 < n) {k a b : Nat} (p : Fin (n ^ d))
    (valid : vacant a b p = true)
    (opponent : noReplyWin (lineMasks n d) (put a p) b = true)
    (playable : ∃ q : Fin (n ^ d), vacant (put a p) b q = true)
    (next : ∀ q : Fin (n ^ d), vacant (put a p) b q = true →
      MaskWin n d k (put a p) (put b q)) : MaskWin n d (k + 1) a b :=
  play_replies_safe hn p valid (fun q => checked_reply_safe q opponent) playable next

theorem vacancy_after {a b : Nat} {p q : Fin size} (hp : vacant a b p = true)
    (ne : p ≠ q) : vacant a (put b q) p = true := by
  have difference : q.val ≠ p.val := fun same => ne (Fin.ext same.symm)
  simpa [vacant, put, bit, Nat.testBit_two_pow, difference] using hp

theorem play_threat_safe (hn : 0 < n) {k a b : Nat} (p q : Fin (n ^ d))
    (valid : vacant a b p = true)
    (qFree : vacant (put a p) b q = true)
    (opponent : ∀ r : Fin (n ^ d), vacant (put a p) b r = true →
      ¬ @HasLine n d (marks (put b r)))
    (complete : hasLine (lineMasks n d) (put (put a p) q) = true)
    (child : MaskWin n d (k + 1) (put a p) (put b q)) :
    MaskWin n d (k + 2) a b := by
  apply play_replies_safe hn p valid opponent ⟨q, qFree⟩
  intro s hs
  by_cases e : s = q
  · subst s
    exact child
  · exact play_win hn q (vacancy_after qFree (Ne.symm e)) complete

theorem play_fork_safe (hn : 0 < n) {k a b : Nat} (p q r : Fin (n ^ d)) (different : q ≠ r)
    (valid : vacant a b p = true)
    (qFree : vacant (put a p) b q = true) (rFree : vacant (put a p) b r = true)
    (opponent : ∀ s : Fin (n ^ d), vacant (put a p) b s = true →
      ¬ @HasLine n d (marks (put b s)))
    (winQ : hasLine (lineMasks n d) (put (put a p) q) = true)
    (winR : hasLine (lineMasks n d) (put (put a p) r) = true) :
    MaskWin n d (k + 2) a b := by
  apply play_threat_safe hn p q valid qFree opponent winQ
  exact play_win hn r (vacancy_after rFree different.symm) winR

end TicTacToe.Ordinary
