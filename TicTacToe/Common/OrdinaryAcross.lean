module

public import TicTacToe.Common.OrdinaryMoves

/-! A forcing sequence can apply to several different opponent marks. -/

@[expose] public section

namespace TicTacToe.Ordinary

open Bitboard (bit hasLine lineMasks marks put vacant)

def clearHigh (m : Nat) : Nat := missing m (2 ^ m.log2)

private def supportedBy (m : Nat) (support : List Nat) : Prop :=
  ∀ i, m.testBit i = true → i ∈ support

private theorem empty_support {m : Nat} (h : supportedBy m []) : m = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  cases e : m.testBit i with
  | false => simp
  | true => exact False.elim (List.not_mem_nil (h i e))

private theorem clearHigh_support {m : Nat} {support : List Nat} (h : supportedBy m support) :
    supportedBy (clearHigh m) (support.erase m.log2) := by
  intro i hi
  rw [clearHigh, missing_bit, Bool.and_eq_true_iff, Nat.testBit_two_pow] at hi
  have ne : i ≠ m.log2 := by
    intro e
    simp [e] at hi
  exact (List.mem_erase_of_ne ne).mpr (h i hi.1)

private theorem cleared {m : Nat} {support : List Nat}
    (h : supportedBy m support) (size : support.length ≤ 1) : clearHigh m = 0 := by
  by_cases h0 : m = 0
  · subst m
    rfl
  · have appears := h _ (Nat.testBit_log2 h0)
    have len := List.length_erase_of_mem appears
    have empty : support.erase m.log2 = [] := List.length_eq_zero_iff.mp (by omega)
    exact empty_support (empty ▸ clearHigh_support h)

private theorem twice_cleared {m : Nat} {support : List Nat}
    (h : supportedBy m support) (size : support.length ≤ 2) :
    clearHigh (clearHigh m) = 0 := by
  by_cases h0 : m = 0
  · subst m
    rfl
  · have appears := h _ (Nat.testBit_log2 h0)
    have len := List.length_erase_of_mem appears
    exact cleared (clearHigh_support h) (by omega)

/-- Safety against a reply after any one of the opponent's marks in `variants`. -/
def noWinAcross (targets : List Nat) (a b variants : Nat) : Bool :=
  (a &&& (b ||| variants) == 0) &&
    targets.all fun l =>
      let holes := missing l b
      let first := clearHigh holes
      (l &&& a != 0) ||
        (first != 0 && ((holes &&& variants == 0) || clearHigh first != 0))

theorem checked_across_safe (q r : Fin (n ^ d))
    (h : noWinAcross (lineMasks n d) a b variants = true)
    (choice : variants.testBit q.val = true)
    (legal : vacant a (put b q) r = true) :
    ¬ @HasLine n d (marks (put (put b q) r)) := by
  intro loss
  obtain ⟨disjoint, test⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨l, member, finished⟩ := List.any_eq_true.mp ((Bitboard.hasLine_iff ..).mpr loss)
  have trueAt (i : Nat) (onLine : l.testBit i = true) :
      (put (put b q) r).testBit i = true := contains_bits.mp finished i onLine
  have clean : l &&& a = 0 := by
    apply Nat.eq_of_testBit_eq
    intro i
    simp only [Nat.testBit_and, Nat.zero_testBit]
    cases li : l.testBit i with
    | false => rfl
    | true =>
      have placed := trueAt i li
      cases own : a.testBit i with
      | false => rfl
      | true =>
        have clash := congrArg (fun m : Nat => m.testBit i) (beq_iff_eq.mp disjoint)
        have notR : r.val ≠ i := by
          intro e
          have empty : a.testBit r.val = false ∧ (put b q).testBit r.val = false := by
            simpa [vacant] using legal
          have notMine := empty.1
          exact Bool.noConfusion (own.symm.trans (e ▸ notMine))
        have atQ : q.val = i → variants.testBit i = true := fun e => e ▸ choice
        simp only [put, bit, Nat.testBit_or, Nat.testBit_two_pow, notR, decide_false,
          Bool.or_false, Bool.or_eq_true, decide_eq_true_eq] at placed
        have absent : b.testBit i = false ∧ variants.testBit i = false := by
          simpa [own] using clash
        exact False.elim (placed.elim (fun hi => Bool.noConfusion (hi.symm.trans absent.1))
          (fun hi => Bool.noConfusion ((atQ hi).symm.trans absent.2)))
  have rule := List.all_eq_true.mp test l member
  simp only [clean, bne_self_eq_false, Bool.false_or, Bool.and_eq_true_iff] at rule
  have support : supportedBy (missing l b) [q.val, r.val] := by
    intro i hbit
    rw [missing_bit, Bool.and_eq_true_iff] at hbit
    have owns := trueAt i hbit.1
    have notOld : b.testBit i = false := by simpa using hbit.2
    simp only [put, bit, Nat.testBit_or, Nat.testBit_two_pow, notOld, Bool.false_or,
      Bool.or_eq_true, decide_eq_true_eq] at owns
    rcases owns with eq | eq
    · simp [eq]
    · simp [eq]
  rcases Bool.or_eq_true_iff.mp rule.2 with avoids | three
  · have smaller : supportedBy (missing l b) [r.val] := by
      intro i hbit
      rcases List.mem_cons.mp (support i hbit) with eq | ok
      · have clash := congrArg (fun m : Nat => m.testBit q.val) (beq_iff_eq.mp avoids)
        simp [choice, eq ▸ hbit] at clash
      · exact ok
    simp [cleared smaller (by simp)] at rule
  · simp [twice_cleared support (by simp)] at three

inductive Tactic (size : Nat) where
  | win (p : Fin size)
  | fork (p q r : Fin size)
  | force (p q : Fin size) (tail : Tactic size)

def Tactic.check (targets : List Nat) (variants : Nat) :
    Tactic size → Nat → Nat → Nat → Bool
  | .win p, k, a, b =>
    k != 0 && vacant a (b ||| variants) p && hasLine targets (put a p)
  | .fork p q r, k, a, b =>
    let after := put a p
    2 ≤ k && vacant a (b ||| variants) p &&
      vacant after (b ||| variants) q && vacant after (b ||| variants) r &&
      q != r && noWinAcross targets after b variants &&
      hasLine targets (put after q) && hasLine targets (put after r)
  | .force p q tail, k, a, b =>
    let after := put a p
    k != 0 && vacant a (b ||| variants) p && vacant after (b ||| variants) q &&
      noWinAcross targets after b variants && hasLine targets (put after q) &&
      tail.check targets variants (k - 1) after (put b q)

private theorem allVacant {a b variants : Nat} {p q : Fin size}
    (h : vacant a (b ||| variants) p = true) (choice : variants.testBit q.val = true) :
    vacant a (put b q) p = true := by
  have safe : a.testBit p.val = false ∧ b.testBit p.val = false ∧
      variants.testBit p.val = false := by
    simpa [vacant] using h
  have differs : q.val ≠ p.val := fun e => Bool.noConfusion ((e ▸ choice).symm.trans safe.2.2)
  simp [vacant, put, bit, differs, safe]

theorem put_comm (m : Nat) (p q : Fin size) : put (put m p) q = put (put m q) p := by
  simp only [put, Nat.or_assoc, Nat.or_comm (bit p) (bit q)]

theorem Tactic.sound {tactic : Tactic (n ^ d)} (hn : 0 < n) {k a b variants : Nat}
    (checked : tactic.check (lineMasks n d) variants k a b = true)
    (q : Fin (n ^ d)) (choice : variants.testBit q.val = true) :
    MaskWin n d k a (put b q) := by
  induction tactic generalizing k a b with
  | win p =>
    simp only [Tactic.check, Bool.and_eq_true_iff] at checked
    cases k with
    | zero => simp at checked
    | succ k => exact play_win hn p (allVacant checked.1.2 choice) checked.2
  | fork p s t =>
    simp only [Tactic.check, Bool.and_eq_true_iff, decide_eq_true_eq] at checked
    obtain ⟨⟨⟨⟨⟨⟨⟨plenty, own⟩, first⟩, second⟩, differs⟩, safe⟩, win₁⟩, win₂⟩ := checked
    cases k with
    | zero => omega
    | succ k =>
      cases k with
      | zero => omega
      | succ k =>
        exact play_fork_safe hn p s t (by simpa using differs) (allVacant own choice)
          (allVacant first choice) (allVacant second choice)
          (fun r => checked_across_safe q r safe choice) win₁ win₂
  | force p r tail ih =>
    simp only [Tactic.check, Bool.and_eq_true_iff] at checked
    obtain ⟨⟨⟨⟨⟨positive, own⟩, opponent⟩, safe⟩, complete⟩, later⟩ := checked
    cases k with
    | zero => simp at positive
    | succ k =>
      cases k with
      | zero =>
        have impossible := ih later
        exact False.elim (show False from impossible)
      | succ k =>
        have follow := ih later
        rw [put_comm b r q] at follow
        exact play_threat_safe hn p r (allVacant own choice) (allVacant opponent choice)
          (fun s => checked_across_safe q s safe choice) complete follow

end TicTacToe.Ordinary
